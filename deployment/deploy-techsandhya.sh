#!/bin/bash
# Deploy the new static techsandhya.com site only.
# Does NOT touch khulega, milega, SellerKhoj, or /var/www/html.
#
# One-time on EC2:
#   cp deployment/deploy-techsandhya.sh ~/deploy-techsandhya.sh
#   chmod +x ~/deploy-techsandhya.sh
# Every update:
#   ~/deploy-techsandhya.sh

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

DOMAIN="techsandhya.com"
REPO_URL="https://github.com/T3chsandhya/techsandhya.git"
BRANCH="main"
PROJECT_DIR="/home/ec2-user/techsandhya"
SITE_SRC="${PROJECT_DIR}/new/site"
NGINX_ROOT="/var/www/techsandhya/site"
NGINX_CONF="/etc/nginx/conf.d/techsandhya.conf"
BACKUP_DIR="/var/www/backups/techsandhya"
MAX_BACKUPS=5
SSL_EMAIL="admin@techsandhya.com"
DEPLOY_USER="$(whoami)"

print_status()  { echo -e "${BLUE}[INFO]${NC}    $1"; }
print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
print_error()   { echo -e "${RED}[ERROR]${NC}   $1"; }
print_step()    { echo -e "\n${CYAN}--- $1 ---${NC}"; }

CURRENT_BACKUP=""
CURRENT_STEP="init"

rollback() {
    echo ""
    print_error "DEPLOYMENT FAILED at step: $CURRENT_STEP"
    if [ -n "$CURRENT_BACKUP" ] && [ -d "$CURRENT_BACKUP" ] && [ "$(ls -A "$CURRENT_BACKUP" 2>/dev/null)" ]; then
        print_status "Rolling back techsandhya site files..."
        sudo mkdir -p "$NGINX_ROOT"
        sudo rm -rf "${NGINX_ROOT:?}"/*
        sudo cp -r "$CURRENT_BACKUP"/* "$NGINX_ROOT/" 2>/dev/null || true
        sudo chown -R nginx:nginx /var/www/techsandhya 2>/dev/null || true
        sudo nginx -t 2>/dev/null && sudo systemctl reload nginx 2>/dev/null
        print_warning "Rolled back to previous techsandhya deployment"
    else
        print_error "No techsandhya backup available for rollback!"
    fi
    exit 1
}

trap rollback ERR

preflight_checks() {
    CURRENT_STEP="preflight_checks"
    print_step "STEP 1: Pre-flight Checks"

    local missing=()
    for cmd in git nginx curl rsync; do
        if ! command -v "$cmd" >/dev/null 2>&1; then
            missing+=("$cmd")
        fi
    done
    if [ ${#missing[@]} -gt 0 ]; then
        print_status "Installing missing tools: ${missing[*]}..."
        sudo dnf install -y nginx git curl rsync
    fi
    print_success "Required tools OK"

    sudo systemctl enable nginx 2>/dev/null || true
    if ! sudo systemctl is-active --quiet nginx; then
        sudo systemctl start nginx
    fi
    print_success "Nginx is running"

    local free_space
    free_space=$(df / --output=avail -BM | tail -1 | tr -d ' M')
    if [ "$free_space" -lt 200 ]; then
        print_error "Low disk space: ${free_space}MB"
        exit 1
    fi
    print_success "Disk space: ${free_space}MB free"
    print_status "Other sites (/var/www/html, khulega, milega, SellerKhoj) will not be changed"
}

backup_deployment() {
    CURRENT_STEP="backup"
    print_step "STEP 2: Backup (techsandhya only)"

    CURRENT_BACKUP="$BACKUP_DIR/$(date +%Y%m%d_%H%M%S)"
    sudo mkdir -p "$CURRENT_BACKUP"

    if [ -d "$NGINX_ROOT" ] && [ "$(ls -A "$NGINX_ROOT" 2>/dev/null)" ]; then
        sudo cp -r "$NGINX_ROOT"/* "$CURRENT_BACKUP/"
        print_success "Backup: $CURRENT_BACKUP"
    else
        print_warning "No previous techsandhya/site to backup"
    fi

    local backup_count
    backup_count=$(ls -d "$BACKUP_DIR"/*/ 2>/dev/null | wc -l || echo "0")
    if [ "$backup_count" -gt "$MAX_BACKUPS" ]; then
        ls -dt "$BACKUP_DIR"/*/ | tail -n +$((MAX_BACKUPS + 1)) | sudo xargs rm -rf
        print_status "Old backups trimmed (kept $MAX_BACKUPS)"
    fi
}

get_code() {
    CURRENT_STEP="get_code"
    print_step "STEP 3: Get Code"

    if [ ! -d "$PROJECT_DIR/.git" ]; then
        print_status "Cloning $REPO_URL ..."
        sudo mkdir -p "$(dirname "$PROJECT_DIR")"
        if [ -d "$PROJECT_DIR" ] && [ ! -d "$PROJECT_DIR/.git" ]; then
            print_warning "Removing non-git folder at $PROJECT_DIR"
            sudo rm -rf "$PROJECT_DIR"
        fi
        git clone -b "$BRANCH" "$REPO_URL" "$PROJECT_DIR"
        print_success "Repository cloned"
    else
        print_status "Pulling latest code..."
        cd "$PROJECT_DIR"
        local old_commit
        old_commit=$(git rev-parse --short HEAD 2>/dev/null || echo "none")
        git fetch origin "$BRANCH"
        git reset --hard "origin/$BRANCH"
        git clean -fd
        local new_commit
        new_commit=$(git rev-parse --short HEAD)
        if [ "$old_commit" = "$new_commit" ]; then
            print_warning "No new changes (commit: $new_commit)"
        else
            print_success "Updated: $old_commit -> $new_commit"
        fi
    fi

    sudo chown -R "$DEPLOY_USER:$DEPLOY_USER" "$PROJECT_DIR"
    print_success "Ownership set to $DEPLOY_USER"
    print_success "Commit: $(cd "$PROJECT_DIR" && git log -1 --pretty=format:'%h - %s (%an, %ar)')"

    if [ ! -f "$SITE_SRC/index.html" ]; then
        print_error "Missing $SITE_SRC/index.html — is the new/site folder in the repo?"
        return 1
    fi
    print_success "Static site source found: $SITE_SRC"
}

deploy_files() {
    CURRENT_STEP="deploy"
    print_step "STEP 4: Deploy Files (techsandhya only)"

    sudo mkdir -p "$NGINX_ROOT"

    local temp_root="${NGINX_ROOT}_new"
    sudo rm -rf "$temp_root"
    sudo mkdir -p "$temp_root"
    sudo rsync -a --delete "$SITE_SRC"/ "$temp_root"/
    sudo chown -R nginx:nginx "$temp_root"
    sudo chmod -R 755 "$temp_root"

    sudo rm -rf "${NGINX_ROOT}_old"
    if [ -d "$NGINX_ROOT" ]; then
        sudo mv "$NGINX_ROOT" "${NGINX_ROOT}_old"
    fi
    sudo mv "$temp_root" "$NGINX_ROOT"
    sudo rm -rf "${NGINX_ROOT}_old"

    # Keep parent owned correctly; do not touch sibling sites under /var/www
    sudo chown -R nginx:nginx /var/www/techsandhya

    if [ ! -f "$NGINX_ROOT/index.html" ]; then
        print_error "Deploy failed — index.html missing in $NGINX_ROOT"
        return 1
    fi
    print_success "Files deployed to $NGINX_ROOT"
}

write_nginx_config() {
    CURRENT_STEP="nginx_config"
    print_step "STEP 5: Configure Nginx (techsandhya.com only)"

    local cert="/etc/letsencrypt/live/$DOMAIN/fullchain.pem"
    local key="/etc/letsencrypt/live/$DOMAIN/privkey.pem"
    local has_ssl=0
    if [ -f "$cert" ] && [ -f "$key" ]; then
        has_ssl=1
        print_status "Existing SSL cert found for $DOMAIN"
    else
        print_warning "No SSL cert found yet — writing HTTP config (certbot can add HTTPS later)"
    fi

    # Only overwrite techsandhya.conf — never khulega.conf or others
    local ssl_extras=""
    if [ -f /etc/letsencrypt/options-ssl-nginx.conf ]; then
        ssl_extras="${ssl_extras}
    include /etc/letsencrypt/options-ssl-nginx.conf;"
    fi
    if [ -f /etc/letsencrypt/ssl-dhparams.pem ]; then
        ssl_extras="${ssl_extras}
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem;"
    fi

    if [ "$has_ssl" -eq 1 ]; then
        sudo tee "$NGINX_CONF" > /dev/null <<NGINXCONF
# Managed by deploy-techsandhya.sh — techsandhya.com only
server {
    listen 80;
    server_name techsandhya.com www.techsandhya.com;
    return 301 https://\$host\$request_uri;
}

server {
    listen 443 ssl http2;
    server_name techsandhya.com www.techsandhya.com;

    ssl_certificate     /etc/letsencrypt/live/techsandhya.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/techsandhya.com/privkey.pem;${ssl_extras}

    root /var/www/techsandhya/site;
    index index.html;

    location = /ecommerce-solutions    { return 301 /seller-enablement/; }
    location = /it-solutions           { return 301 /technology/; }
    location = /iso-consulting         { return 301 /; }
    location = /feet-on-street-agents  { return 301 /; }
    location = /banking-correspondents { return 301 /; }
    location = /contact-us             { return 301 /contact/; }

    location / {
        try_files \$uri \$uri/ =404;
    }
    error_page 404 /404.html;

    location ~* \.html\$ {
        add_header Cache-Control "no-cache" always;
        add_header X-Content-Type-Options "nosniff" always;
        add_header Referrer-Policy "strict-origin-when-cross-origin" always;
        add_header X-Frame-Options "SAMEORIGIN" always;
    }

    location ~* \.(?:css|js|png|jpe?g|svg|webp|ico)\$ {
        expires 7d;
        add_header X-Content-Type-Options "nosniff" always;
    }

    gzip on;
    gzip_types text/css application/javascript text/javascript image/svg+xml application/xml text/plain;
}
NGINXCONF
    else
        sudo tee "$NGINX_CONF" > /dev/null <<'NGINXCONF'
# Managed by deploy-techsandhya.sh — techsandhya.com only
server {
    listen 80;
    server_name techsandhya.com www.techsandhya.com;

    root /var/www/techsandhya/site;
    index index.html;

    location = /ecommerce-solutions    { return 301 /seller-enablement/; }
    location = /it-solutions           { return 301 /technology/; }
    location = /iso-consulting         { return 301 /; }
    location = /feet-on-street-agents  { return 301 /; }
    location = /banking-correspondents { return 301 /; }
    location = /contact-us             { return 301 /contact/; }

    location / {
        try_files $uri $uri/ =404;
    }
    error_page 404 /404.html;

    location ~* \.html$ {
        add_header Cache-Control "no-cache" always;
        add_header X-Content-Type-Options "nosniff" always;
        add_header Referrer-Policy "strict-origin-when-cross-origin" always;
        add_header X-Frame-Options "SAMEORIGIN" always;
    }

    location ~* \.(?:css|js|png|jpe?g|svg|webp|ico)$ {
        expires 7d;
        add_header X-Content-Type-Options "nosniff" always;
    }

    gzip on;
    gzip_types text/css application/javascript text/javascript image/svg+xml application/xml text/plain;
}
NGINXCONF
    fi

    if ! sudo nginx -t 2>&1; then
        print_error "Nginx config is INVALID!"
        return 1
    fi
    print_success "Nginx config written: $NGINX_CONF"
}

reload_nginx() {
    CURRENT_STEP="nginx_reload"
    print_step "STEP 6: Reload Nginx"

    if ! sudo nginx -t 2>&1; then
        print_error "Nginx config test FAILED!"
        return 1
    fi
    sudo systemctl reload nginx
    print_success "Nginx reloaded"
}

handle_ssl() {
    CURRENT_STEP="ssl"
    print_step "STEP 7: SSL Certificate"

    local cert="/etc/letsencrypt/live/$DOMAIN/fullchain.pem"
    if [ -f "$cert" ]; then
        if command -v certbot >/dev/null 2>&1; then
            sudo certbot renew --nginx --quiet --non-interactive 2>/dev/null || true
        fi
        print_success "SSL already present for $DOMAIN"
        return 0
    fi

    if ! command -v certbot >/dev/null 2>&1; then
        print_status "Installing certbot..."
        sudo dnf install -y certbot python3-certbot-nginx 2>/dev/null || {
            print_warning "Could not install certbot. Site is on HTTP only."
            return 0
        }
    fi

    print_status "Obtaining SSL certificate..."
    sudo certbot --nginx \
        -d "$DOMAIN" \
        -d "www.$DOMAIN" \
        --non-interactive \
        --agree-tos \
        --email "$SSL_EMAIL" \
        --redirect \
        2>&1 || {
            print_warning "SSL failed — site live on HTTP. Run later:"
            print_warning "  sudo certbot --nginx -d $DOMAIN -d www.$DOMAIN"
            return 0
        }
    print_success "SSL configured"
}

health_check() {
    CURRENT_STEP="health_check"
    print_step "STEP 8: Health Checks"

    sleep 2

    local code
    code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 -H "Host: $DOMAIN" "http://127.0.0.1/" 2>/dev/null || echo "000")
    if [ "$code" = "200" ] || [ "$code" = "301" ] || [ "$code" = "302" ]; then
        print_success "Local $DOMAIN: HTTP $code"
    else
        print_warning "Local $DOMAIN: HTTP $code"
    fi

    for path in "/" "/seller-enablement/" "/technology/" "/about/" "/contact/"; do
        code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 -H "Host: $DOMAIN" "http://127.0.0.1$path" 2>/dev/null || echo "000")
        if [ "$code" = "200" ] || [ "$code" = "301" ]; then
            print_success "  $path -> HTTP $code"
        else
            print_warning "  $path -> HTTP $code"
        fi
    done

    code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "https://$DOMAIN/" 2>/dev/null || echo "000")
    if [ "$code" = "200" ]; then
        print_success "HTTPS https://$DOMAIN/ OK"
    elif [ "$code" = "000" ]; then
        print_warning "HTTPS not reachable yet (DNS/SSL pending is OK)"
    else
        print_warning "HTTPS: HTTP $code"
    fi
}

show_status() {
    echo ""
    echo -e "${GREEN}==========================================${NC}"
    echo -e "${GREEN}    TECHSANDHYA DEPLOYMENT COMPLETE${NC}"
    echo -e "${GREEN}==========================================${NC}"
    echo ""
    echo "  Website:  https://$DOMAIN"
    echo "  Root:     $NGINX_ROOT"
    echo "  Source:   $PROJECT_DIR"
    echo "  Commit:   $(cd "$PROJECT_DIR" && git rev-parse --short HEAD)"
    echo "  Time:     $(date '+%Y-%m-%d %H:%M:%S')"
    echo ""
    echo "  Khulega deploy stays:     ~/deploy.sh"
    echo "  TechSandhya next deploy:  ~/deploy-techsandhya.sh"
    echo ""
}

main() {
    echo ""
    echo -e "${BLUE}==========================================${NC}"
    echo -e "${BLUE}    DEPLOYING $DOMAIN (static new/site)${NC}"
    echo -e "${BLUE}==========================================${NC}"
    echo ""

    preflight_checks
    backup_deployment
    get_code
    deploy_files
    write_nginx_config
    reload_nginx
    handle_ssl
    health_check
    show_status
}

main
