#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# init-claude-project.sh
# Idempotent script to initialize Claude Code tools for a project:
#   - RTK (Rust Token Killer)
#   - CodeGraph
#   - AgentMemory
#   - Superpowers (Claude Code Plugin)
#
# Supported OS: macOS and Linux (Ubuntu/Debian). The OS is detected at startup
# and OS-specific commands (package installers, in-place sed) branch accordingly.
# ==============================================================================

readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly CYAN='\033[0;36m'
readonly BOLD='\033[1m'
readonly DIM='\033[2m'
readonly NC='\033[0m'

DRY_RUN=false
AUTO_YES=false
PROJECT_DIR=""

RTK_STATUS="⏭  skipped"
CODEGRAPH_STATUS="⏭  skipped"
AGENTMEMORY_STATUS="⏭  skipped"
SUPERPOWERS_STATUS="⏭  skipped"

# ==============================================================================
# Utility Functions
# ==============================================================================

log_info()    { echo -e "${BLUE}▸${NC} $*"; }
log_success() { echo -e "${GREEN}✔${NC} $*"; }
log_warn()    { echo -e "${YELLOW}⚠${NC} $*"; }
log_error()   { echo -e "${RED}✖${NC} $*"; }
log_step()    { echo -e "\n${BOLD}${CYAN}━━━ $* ━━━${NC}"; }
log_skip()    { echo -e "${DIM}⏭  $*${NC}"; }

confirm() {
    local prompt="$1"
    if [[ "$AUTO_YES" == true ]]; then
        return 0
    fi
    echo -en "${YELLOW}${prompt} [y/N]: ${NC}"
    read -r answer
    [[ "$answer" =~ ^[Yy]$ ]]
}

run() {
    if [[ "$DRY_RUN" == true ]]; then
        echo -e "${DIM}  [dry-run] $*${NC}"
        return 0
    fi
    "$@"
}

# Run a command under a hard timeout so a blocking/interactive binary can
# never stall the script. Uses GNU `timeout` (Linux) or `gtimeout` (macOS via
# coreutils); if neither exists, runs the command directly as a last resort.
run_with_timeout() {
    local secs="$1"; shift
    if check_command timeout; then
        timeout "$secs" "$@"
    elif check_command gtimeout; then
        gtimeout "$secs" "$@"
    else
        "$@"
    fi
}

check_command() {
    command -v "$1" &>/dev/null
}

# ==============================================================================
# OS Detection
# ==============================================================================

OS="unknown"       # macos | linux | unknown
OS_NAME="unknown"  # human-readable label for the summary/banner

detect_os() {
    case "$(uname -s)" in
        Darwin)
            OS="macos"
            OS_NAME="macOS"
            ;;
        Linux)
            OS="linux"
            if [[ -f /etc/os-release ]]; then
                # shellcheck disable=SC1091
                OS_NAME="$(. /etc/os-release && echo "${PRETTY_NAME:-Linux}")"
            else
                OS_NAME="Linux"
            fi
            ;;
        *)
            OS="unknown"
            OS_NAME="$(uname -s)"
            ;;
    esac
}

detect_os

# In-place sed that works on both BSD sed (macOS) and GNU sed (Linux).
# BSD sed requires an explicit (empty) backup suffix; GNU sed must not get one.
sed_inplace() {
    if [[ "$OS" == "macos" ]]; then
        sed -i '' "$@"
    else
        sed -i "$@"
    fi
}

# ==============================================================================
# Argument Parsing
# ==============================================================================

usage() {
    echo -e "${BOLD}Usage:${NC} $(basename "$0") [OPTIONS] [PROJECT_DIR]"
    echo ""
    echo "Initialize Claude Code tools for a project."
    echo ""
    echo -e "${BOLD}Arguments:${NC}"
    echo "  PROJECT_DIR     Path to the project directory (default: current directory)"
    echo ""
    echo -e "${BOLD}Options:${NC}"
    echo "  --dry-run       Preview actions without executing"
    echo "  --yes, -y       Auto-confirm all prompts"
    echo "  --help, -h      Show this help message"
    echo ""
    echo -e "${BOLD}Tools initialized:${NC}"
    echo "  1. RTK (Rust Token Killer)  - Reduce LLM token consumption"
    echo "  2. CodeGraph                - Code knowledge graph via MCP"
    echo "  3. AgentMemory              - Persistent memory for AI agents"
    echo "  4. Superpowers              - Agentic skills framework (Claude Code plugin)"
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dry-run)  DRY_RUN=true; shift ;;
        --yes|-y)   AUTO_YES=true; shift ;;
        --help|-h)  usage; exit 0 ;;
        -*)         log_error "Unknown option: $1"; usage; exit 1 ;;
        *)          PROJECT_DIR="$1"; shift ;;
    esac
done

if [[ -z "$PROJECT_DIR" ]]; then
    PROJECT_DIR="$(pwd)"
fi

PROJECT_DIR="$(cd "$PROJECT_DIR" 2>/dev/null && pwd)" || {
    log_error "Directory does not exist: $PROJECT_DIR"
    exit 1
}

# ==============================================================================
# Banner
# ==============================================================================

echo -e "${BOLD}${CYAN}"
echo "  ╔══════════════════════════════════════════════╗"
echo "  ║     Claude Code Project Initializer          ║"
echo "  ║     RTK · CodeGraph · AgentMemory · Superpowers  ║"
echo "  ╚══════════════════════════════════════════════╝"
echo -e "${NC}"
echo -e "${BOLD}Project:${NC} ${PROJECT_DIR}"
echo -e "${BOLD}OS:${NC}      ${OS_NAME}"
[[ "$DRY_RUN" == true ]] && echo -e "${YELLOW}Mode: DRY RUN (no changes will be made)${NC}"
[[ "$OS" == "unknown" ]] && log_warn "Unrecognized OS — package installs may not work; npm-based tools should still run."
echo ""

# ==============================================================================
# Step 0: Project Validation
# ==============================================================================

log_step "Step 0: Project Validation"

if [[ ! -d "$PROJECT_DIR" ]]; then
    log_error "Project directory does not exist: $PROJECT_DIR"
    exit 1
fi
log_success "Project directory exists"

if [[ -d "$PROJECT_DIR/.git" ]]; then
    log_success "Git repository detected"
else
    log_warn "Not a git repository (recommended but not required)"
fi

# ==============================================================================
# Step 1: RTK (Rust Token Killer)
# ==============================================================================

log_step "Step 1: RTK (Rust Token Killer)"

install_rtk() {
    case "$OS" in
        macos)
            if check_command brew; then
                log_info "Installing RTK via Homebrew..."
                run brew install rtk
            else
                log_error "Homebrew not found — install it from https://brew.sh, then re-run."
            fi
            ;;
        linux)
            if check_command brew; then
                log_info "Installing RTK via Homebrew (Linuxbrew)..."
                run brew install rtk
            elif check_command cargo; then
                log_info "Installing RTK via Cargo..."
                run cargo install rtk
            else
                log_error "No RTK installer available (need Homebrew or Cargo)."
                log_info "Install Homebrew (https://brew.sh) or Rust via rustup (https://rustup.rs), then re-run."
            fi
            ;;
        *)
            log_error "Unsupported OS for automatic RTK install — install RTK manually."
            ;;
    esac
}

init_rtk_project() {
    log_info "Initializing RTK for project..."
    run rtk init -g
}

if ! check_command rtk; then
    log_warn "RTK is not installed"
    if confirm "Install RTK?"; then
        install_rtk
        if check_command rtk; then
            log_success "RTK installed successfully"
        else
            log_error "RTK installation failed"
            RTK_STATUS="✖ install failed"
        fi
    else
        log_skip "RTK installation skipped"
        RTK_STATUS="⏭  not installed"
    fi
fi

if check_command rtk; then
    RTK_VERSION=$(rtk --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' || echo "unknown")
    log_info "RTK version: ${RTK_VERSION}"

    if [[ -f "$PROJECT_DIR/RTK.md" ]]; then
        log_skip "RTK already initialized for this project (RTK.md exists)"
        RTK_STATUS="✔ already initialized"
    else
        if confirm "Initialize RTK for this project?"; then
            (
                cd "$PROJECT_DIR"
                init_rtk_project
            )
            if [[ -f "$PROJECT_DIR/RTK.md" ]] || [[ "$DRY_RUN" == true ]]; then
                log_success "RTK initialized for project"
                RTK_STATUS="✔ initialized"
            else
                log_warn "RTK init ran but RTK.md not found — may need manual setup"
                RTK_STATUS="⚠ partial init"
            fi
        else
            log_skip "RTK project init skipped"
            RTK_STATUS="⏭  skipped"
        fi
    fi
fi

# ==============================================================================
# Step 2: CodeGraph
# ==============================================================================

log_step "Step 2: CodeGraph"

install_codegraph() {
    log_info "Installing CodeGraph via npm..."
    run npm install -g @colbymchenry/codegraph
}

init_codegraph_project() {
    log_info "Initializing CodeGraph for project (this may take a while)..."
    run codegraph init -i
}

if ! check_command codegraph; then
    log_warn "CodeGraph is not installed"
    if confirm "Install CodeGraph via npm?"; then
        install_codegraph
        if check_command codegraph; then
            log_success "CodeGraph installed successfully"
        else
            log_error "CodeGraph installation failed"
            CODEGRAPH_STATUS="✖ install failed"
        fi
    else
        log_skip "CodeGraph installation skipped"
        CODEGRAPH_STATUS="⏭  not installed"
    fi
fi

if check_command codegraph; then
    CG_VERSION=$(codegraph --version 2>/dev/null || echo "unknown")
    log_info "CodeGraph version: ${CG_VERSION}"

    if [[ -d "$PROJECT_DIR/.codegraph" ]]; then
        log_skip "CodeGraph already initialized for this project (.codegraph/ exists)"
        CODEGRAPH_STATUS="✔ already initialized"
    else
        if confirm "Initialize CodeGraph for this project?"; then
            (
                cd "$PROJECT_DIR"
                init_codegraph_project
            )
            if [[ -d "$PROJECT_DIR/.codegraph" ]] || [[ "$DRY_RUN" == true ]]; then
                log_success "CodeGraph initialized for project"
                CODEGRAPH_STATUS="✔ initialized"
            else
                log_warn "CodeGraph init ran but .codegraph/ not found"
                CODEGRAPH_STATUS="⚠ partial init"
            fi
        else
            log_skip "CodeGraph project init skipped"
            CODEGRAPH_STATUS="⏭  skipped"
        fi
    fi
fi

# ==============================================================================
# Step 3: AgentMemory
# ==============================================================================

log_step "Step 3: AgentMemory"

# Hard cap (seconds) for any blocking agentmemory CLI call so a hung or
# interactive binary can never stall the script.
readonly AM_TIMEOUT=30
# REST API port AgentMemory serves on (used for health + reuse detection).
readonly AM_PORT=3111

# Execute an agentmemory subcommand with dry-run support + a hard timeout.
# Never propagates a non-zero exit (would trip `set -e`); logs and continues.
run_agentmemory() {
    if [[ "$DRY_RUN" == true ]]; then
        echo -e "${DIM}  [dry-run] agentmemory $*${NC}"
        return 0
    fi
    if ! run_with_timeout "$AM_TIMEOUT" agentmemory "$@"; then
        log_warn "agentmemory $* did not complete within ${AM_TIMEOUT}s (skipped)"
    fi
    return 0
}

# Read the installed AgentMemory version from its npm package metadata.
# NOTE: `agentmemory --version` boots the full server instead of printing a
# version, so we never call it here — we read package.json directly.
agentmemory_installed_version() {
    local root pkg
    root="$(run_with_timeout 10 npm root -g 2>/dev/null)" || true
    pkg="${root}/@agentmemory/agentmemory/package.json"
    if [[ -n "$root" && -f "$pkg" ]]; then
        grep -m1 '"version"' "$pkg" 2>/dev/null \
            | sed -E 's/.*"version"[[:space:]]*:[[:space:]]*"([^"]+)".*/\1/' \
            || echo "unknown"
    else
        echo "unknown"
    fi
}

install_agentmemory() {
    log_info "Installing AgentMemory via npm..."
    run npm install -g @agentmemory/agentmemory
}

agentmemory_is_running() {
    curl -sf --max-time 3 "http://localhost:${AM_PORT}/agentmemory/health" &>/dev/null 2>&1
}

# True if something already holds the AgentMemory port, even when the health
# endpoint isn't answering — lets us reuse an existing instance instead of
# starting a second, conflicting server on the same port.
agentmemory_port_in_use() {
    if check_command ss; then
        ss -ltn 2>/dev/null | grep -q ":${AM_PORT} "
    elif check_command lsof; then
        lsof -iTCP:"${AM_PORT}" -sTCP:LISTEN &>/dev/null
    else
        return 1
    fi
}

init_agentmemory_config() {
    log_info "Initializing AgentMemory config..."
    run_agentmemory init

    local env_file="$HOME/.agentmemory/.env"
    if [[ -f "$env_file" ]]; then
        log_info "Configuring Anthropic as default LLM provider..."
        if [[ "$DRY_RUN" == false ]]; then
            sed_inplace 's/^LLM_PROVIDER=.*/LLM_PROVIDER=anthropic/' "$env_file" 2>/dev/null || true
            sed_inplace 's/^EMBEDDING_PROVIDER=.*/EMBEDDING_PROVIDER=anthropic/' "$env_file" 2>/dev/null || true
        fi

        local current_key=""
        if [[ "$DRY_RUN" == false ]]; then
            current_key=$(grep -E '^ANTHROPIC_API_KEY=' "$env_file" | cut -d= -f2- | tr -d '"' | tr -d "'" || true)
        fi

        if [[ -z "$current_key" || "$current_key" == "your-anthropic-api-key" || "$current_key" == "" ]]; then
            if [[ "$AUTO_YES" == true ]]; then
                log_warn "ANTHROPIC_API_KEY not set — add it manually to ~/.agentmemory/.env (auto mode: skipping prompt)"
            else
                echo -en "${YELLOW}Enter your ANTHROPIC_API_KEY (or press Enter to skip): ${NC}"
                read -r api_key
                if [[ -n "$api_key" ]]; then
                    if [[ "$DRY_RUN" == false ]]; then
                        sed_inplace "s|^ANTHROPIC_API_KEY=.*|ANTHROPIC_API_KEY=${api_key}|" "$env_file" 2>/dev/null || true
                    fi
                    log_success "ANTHROPIC_API_KEY configured"
                else
                    log_warn "ANTHROPIC_API_KEY not set — you'll need to add it manually to ~/.agentmemory/.env"
                fi
            fi
        else
            log_success "ANTHROPIC_API_KEY already configured"
        fi
    fi
}

connect_agentmemory_claude() {
    log_info "Connecting AgentMemory to Claude Code..."
    run_agentmemory connect claude-code
}

start_agentmemory() {
    log_info "Starting AgentMemory server in background..."
    if [[ "$DRY_RUN" == true ]]; then
        echo -e "${DIM}  [dry-run] agentmemory (background)${NC}"
        return 0
    fi
    nohup agentmemory &>/dev/null &
    sleep 3
    if agentmemory_is_running; then
        log_success "AgentMemory started on port 3111"
    else
        log_warn "AgentMemory may not have started properly — check with: agentmemory status"
    fi
}

if ! check_command agentmemory; then
    log_warn "AgentMemory is not installed"
    if confirm "Install AgentMemory via npm?"; then
        install_agentmemory
        if check_command agentmemory; then
            log_success "AgentMemory installed successfully"
        else
            log_error "AgentMemory installation failed"
            AGENTMEMORY_STATUS="✖ install failed"
        fi
    else
        log_skip "AgentMemory installation skipped"
        AGENTMEMORY_STATUS="⏭  not installed"
    fi
else
    log_success "Using existing global AgentMemory install ($(command -v agentmemory))"
fi

if check_command agentmemory; then
    AM_VERSION="$(agentmemory_installed_version)"
    log_info "AgentMemory version: ${AM_VERSION}"

    if [[ ! -f "$HOME/.agentmemory/.env" ]]; then
        log_info "AgentMemory config not found"
        if confirm "Initialize AgentMemory config (creates ~/.agentmemory/.env)?"; then
            init_agentmemory_config
            log_success "AgentMemory config initialized"
        else
            log_skip "AgentMemory config init skipped"
        fi
    else
        log_success "AgentMemory config exists (~/.agentmemory/.env)"
    fi

    if agentmemory_is_running; then
        log_success "AgentMemory already running on port ${AM_PORT} — reusing the shared instance (no restart)"
        AGENTMEMORY_STATUS="✔ running (shared)"
    elif agentmemory_port_in_use; then
        log_success "Port ${AM_PORT} already in use — assuming a shared AgentMemory instance; not starting a second one"
        AGENTMEMORY_STATUS="✔ running (shared)"
    else
        log_warn "AgentMemory is NOT running"
        if confirm "Start AgentMemory server?"; then
            start_agentmemory
            if agentmemory_is_running || [[ "$DRY_RUN" == true ]]; then
                AGENTMEMORY_STATUS="✔ started"
            else
                AGENTMEMORY_STATUS="⚠ start failed"
            fi
        else
            log_skip "AgentMemory start skipped"
            AGENTMEMORY_STATUS="⏭  not running"
        fi
    fi

    if confirm "Connect AgentMemory to Claude Code (MCP wiring)?"; then
        connect_agentmemory_claude
        log_success "AgentMemory connected to Claude Code"
    else
        log_skip "AgentMemory Claude Code connection skipped"
    fi
fi

# ==============================================================================
# Step 4: Superpowers (Claude Code Plugin)
# ==============================================================================

log_step "Step 4: Superpowers (Claude Code Plugin)"

detect_superpowers() {
    local claude_dir="$HOME/.claude"
    local marketplace_dir="$claude_dir/plugins/marketplaces/claude-plugins-official"

    if [[ -d "$marketplace_dir/plugins/superpowers" ]]; then
        return 0
    fi
    if [[ -d "$marketplace_dir/external_plugins/superpowers" ]]; then
        return 0
    fi

    if [[ -f "$claude_dir/../.claude.json" ]] || [[ -f "$HOME/.claude.json" ]]; then
        local claude_json="$HOME/.claude.json"
        if [[ -f "$claude_json" ]]; then
            if grep -q '"superpowers"' "$claude_json" 2>/dev/null; then
                return 0
            fi
        fi
    fi

    local project_claude="$PROJECT_DIR/.claude"
    if [[ -d "$project_claude" ]]; then
        if grep -rq "superpowers" "$project_claude/" 2>/dev/null; then
            return 0
        fi
    fi

    if [[ -f "$PROJECT_DIR/CLAUDE.md" ]]; then
        if grep -qi "superpowers" "$PROJECT_DIR/CLAUDE.md" 2>/dev/null; then
            return 0
        fi
    fi

    return 1
}

if detect_superpowers; then
    log_success "Superpowers plugin appears to be installed"
    SUPERPOWERS_STATUS="✔ already installed"
else
    log_warn "Superpowers plugin not detected"
    echo ""
    echo -e "${BOLD}Superpowers is a Claude Code plugin and must be installed from within Claude Code.${NC}"
    echo ""
    echo -e "${CYAN}To install, open Claude Code and run:${NC}"
    echo -e "  ${BOLD}/plugin install superpowers@claude-plugins-official${NC}"
    echo ""
    echo -e "${DIM}Or add the marketplace first:${NC}"
    echo -e "  ${DIM}/plugin marketplace add obra/superpowers-marketplace${NC}"
    echo -e "  ${DIM}/plugin install superpowers@superpowers-marketplace${NC}"
    echo ""

    if confirm "Mark Superpowers as 'to install manually'? (will be noted in summary)"; then
        SUPERPOWERS_STATUS="📋 install manually (see instructions above)"
    else
        SUPERPOWERS_STATUS="⏭  skipped"
    fi
fi

# ==============================================================================
# Summary
# ==============================================================================

echo ""
echo -e "${BOLD}${CYAN}"
echo "  ╔══════════════════════════════════════════════╗"
echo "  ║              Summary                         ║"
echo "  ╚══════════════════════════════════════════════╝"
echo -e "${NC}"
echo -e "  ${BOLD}Project:${NC} ${PROJECT_DIR}"
echo ""
printf "  ${BOLD}%-20s${NC} %s\n" "RTK:"          "$RTK_STATUS"
printf "  ${BOLD}%-20s${NC} %s\n" "CodeGraph:"     "$CODEGRAPH_STATUS"
printf "  ${BOLD}%-20s${NC} %s\n" "AgentMemory:"   "$AGENTMEMORY_STATUS"
printf "  ${BOLD}%-20s${NC} %s\n" "Superpowers:"   "$SUPERPOWERS_STATUS"
echo ""

if [[ "$DRY_RUN" == true ]]; then
    echo -e "${YELLOW}This was a dry run. No changes were made.${NC}"
    echo -e "${DIM}Run without --dry-run to apply changes.${NC}"
fi

echo -e "${GREEN}${BOLD}Done!${NC}"