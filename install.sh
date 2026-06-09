#!/bin/bash

# 地地道道河南话 - 安装脚本
# 支持 OpenClaw, Claude Code, OpenCode, Cursor, Windsurf 等 AI coding 工具

set -e

REPO_URL="https://github.com/Likenttt/didaohenanhua-skill.git"
SKILL_NAME="didaodidao-henan-hua"
SKILL_DESC="地地道道河南话 - 河南方言与本地化表达助手"

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# 检查命令是否存在
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# 获取临时目录
get_temp_dir() {
    if [ -d "/tmp" ]; then
        echo "/tmp/didaodidao-henan-hua-$$"
    else
        echo "$HOME/.cache/didaodidao-henan-hua"
    fi
}

# 克隆仓库
clone_repo() {
    local temp_dir=$(get_temp_dir)
    
    if [ -d "$temp_dir" ]; then
        rm -rf "$temp_dir"
    fi
    
    print_info "正在下载词库..."
    git clone --depth 1 "$REPO_URL" "$temp_dir" 2>/dev/null || {
        print_error "下载失败，请检查网络连接"
        exit 1
    }
    
    echo "$temp_dir"
}

# 安装到 Claude Code
install_claude_code() {
    local source_dir="$1"
    local target_dir="$HOME/.claude/skills/$SKILL_NAME"
    
    print_info "安装到 Claude Code..."
    
    if [ ! -d "$HOME/.claude" ]; then
        mkdir -p "$HOME/.claude"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 Claude Code: $target_dir"
}

# 安装到 OpenCode
install_opencode() {
    local source_dir="$1"
    local target_dir="$HOME/.opencode/skills/$SKILL_NAME"
    
    print_info "安装到 OpenCode..."
    
    if [ ! -d "$HOME/.opencode" ]; then
        mkdir -p "$HOME/.opencode"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 OpenCode: $target_dir"
}

# 安装到 Cursor
install_cursor() {
    local source_dir="$1"
    local target_dir="$HOME/.cursor/skills/$SKILL_NAME"
    
    print_info "安装到 Cursor..."
    
    if [ ! -d "$HOME/.cursor" ]; then
        mkdir -p "$HOME/.cursor"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 Cursor: $target_dir"
}

# 安装到 Windsurf
install_windsurf() {
    local source_dir="$1"
    local target_dir="$HOME/.windsurf/skills/$SKILL_NAME"
    
    print_info "安装到 Windsurf..."
    
    if [ ! -d "$HOME/.windsurf" ]; then
        mkdir -p "$HOME/.windsurf"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 Windsurf: $target_dir"
}

# 安装到 Aider
install_aider() {
    local source_dir="$1"
    local target_dir="$HOME/.aider/skills/$SKILL_NAME"
    
    print_info "安装到 Aider..."
    
    if [ ! -d "$HOME/.aider" ]; then
        mkdir -p "$HOME/.aider"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 Aider: $target_dir"
}

# 安装到 Cline
install_cline() {
    local source_dir="$1"
    local target_dir="$HOME/.cline/skills/$SKILL_NAME"
    
    print_info "安装到 Cline..."
    
    if [ ! -d "$HOME/.cline" ]; then
        mkdir -p "$HOME/.cline"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 Cline: $target_dir"
}

# 安装到 Continue
install_continue() {
    local source_dir="$1"
    local target_dir="$HOME/.continue/skills/$SKILL_NAME"
    
    print_info "安装到 Continue..."
    
    if [ ! -d "$HOME/.continue" ]; then
        mkdir -p "$HOME/.continue"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 Continue: $target_dir"
}

# 安装到 Codeium
install_codeium() {
    local source_dir="$1"
    local target_dir="$HOME/.codeium/skills/$SKILL_NAME"
    
    print_info "安装到 Codeium..."
    
    if [ ! -d "$HOME/.codeium" ]; then
        mkdir -p "$HOME/.codeium"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 Codeium: $target_dir"
}

# 安装到 OpenClaw (龙虾)
install_openclaw() {
    local source_dir="$1"
    local target_dir="$HOME/.openclaw/workspace/skills/$SKILL_NAME"
    
    print_info "安装到 OpenClaw (🦞 龙虾)..."
    
    if [ ! -d "$HOME/.openclaw/workspace/skills" ]; then
        mkdir -p "$HOME/.openclaw/workspace/skills"
    fi
    
    if [ -d "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    cp -r "$source_dir" "$target_dir"
    print_success "已安装到 OpenClaw: $target_dir"
    print_info "提示: 在 OpenClaw 中使用 'openclaw agent --message \"把这段话改成河南口吻\"' 调用"
}

# 安装到自定义目录
install_custom() {
    local source_dir="$1"
    local custom_dir="$2"
    
    if [ -z "$custom_dir" ]; then
        read -p "请输入安装目录: " custom_dir
    fi
    
    if [ -z "$custom_dir" ]; then
        print_error "未指定目录"
        exit 1
    fi
    
    # 展开 ~ 为 HOME 目录
    custom_dir="${custom_dir/#\~/$HOME}"
    
    print_info "安装到自定义目录: $custom_dir"
    
    mkdir -p "$custom_dir"
    
    if [ -d "$custom_dir/$SKILL_NAME" ]; then
        rm -rf "$custom_dir/$SKILL_NAME"
    fi
    
    cp -r "$source_dir" "$custom_dir/$SKILL_NAME"
    print_success "已安装到: $custom_dir/$SKILL_NAME"
}

# 显示帮助
show_help() {
    echo "地地道道河南话 - 安装脚本"
    echo ""
    echo "用法:"
    echo "  npx didaodidao-henan-hua [选项]"
    echo "  ./install.sh [选项]"
    echo ""
    echo "选项:"
    echo "  --all           安装到所有检测到的工具"
    echo "  --openclaw      安装到 OpenClaw (龙虾 🦞)"
    echo "  --claude        安装到 Claude Code"
    echo "  --opencode      安装到 OpenCode"
    echo "  --cursor        安装到 Cursor"
    echo "  --windsurf      安装到 Windsurf"
    echo "  --aider         安装到 Aider"
    echo "  --cline         安装到 Cline"
    echo "  --continue      安装到 Continue"
    echo "  --codeium       安装到 Codeium"
    echo "  --dir <path>    安装到自定义目录"
    echo "  --list          列出所有支持的工具"
    echo "  --help          显示此帮助信息"
    echo ""
    echo "示例:"
    echo "  npx didaodidao-henan-hua --openclaw"
    echo "  npx didaodidao-henan-hua --claude"
    echo "  npx didaodidao-henan-hua --all"
    echo "  npx didaodidao-henan-hua --dir ~/.my-tools"
    echo ""
    echo "支持的 AI 编程工具:"
    echo "  - OpenClaw (龙虾) - 个人 AI 助手"
    echo "  - Claude Code (Anthropic)"
    echo "  - OpenCode"
    echo "  - Cursor"
    echo "  - Windsurf"
    echo "  - Aider"
    echo "  - Cline"
    echo "  - Continue"
    echo "  - Codeium"
    echo "  - 以及其他支持 skills 的工具"
}

# 列出支持的工具
list_tools() {
    echo "支持的 AI 编程工具:"
    echo ""
    echo "  1. OpenClaw     - 个人 AI 助手 (龙虾 🦞)"
    echo "  2. Claude Code  - Anthropic 官方 CLI 工具"
    echo "  3. OpenCode     - 开源 AI 编程助手"
    echo "  4. Cursor       - AI 代码编辑器"
    echo "  5. Windsurf     - Codeium AI 编辑器"
    echo "  6. Aider        - AI 结对编程工具"
    echo "  7. Cline        - VS Code AI 助手"
    echo "  8. Continue     - VS Code/JetBrains AI 助手"
    echo "  9. Codeium      - AI 代码补全工具"
    echo ""
    echo "使用 --all 安装到所有工具，或使用 --<工具名> 安装到指定工具。"
}

# 主函数
main() {
    local install_all=false
    local install_openclaw=false
    local install_claude=false
    local install_opencode=false
    local install_cursor=false
    local install_windsurf=false
    local install_aider=false
    local install_cline=false
    local install_continue=false
    local install_codeium=false
    local custom_dir=""
    
    # 解析参数
    while [[ $# -gt 0 ]]; do
        case $1 in
            --all)
                install_all=true
                shift
                ;;
            --openclaw)
                install_openclaw=true
                shift
                ;;
            --claude)
                install_claude=true
                shift
                ;;
            --opencode)
                install_opencode=true
                shift
                ;;
            --cursor)
                install_cursor=true
                shift
                ;;
            --windsurf)
                install_windsurf=true
                shift
                ;;
            --aider)
                install_aider=true
                shift
                ;;
            --cline)
                install_cline=true
                shift
                ;;
            --continue)
                install_continue=true
                shift
                ;;
            --codeium)
                install_codeium=true
                shift
                ;;
            --dir)
                custom_dir="$2"
                shift 2
                ;;
            --list)
                list_tools
                exit 0
                ;;
            --help|-h)
                show_help
                exit 0
                ;;
            *)
                print_error "未知选项: $1"
                show_help
                exit 1
                ;;
        esac
    done
    
    # 如果没有指定任何选项，显示交互式菜单
    if ! $install_all && ! $install_openclaw && ! $install_claude && ! $install_opencode && ! $install_cursor && ! $install_windsurf && ! $install_aider && ! $install_cline && ! $install_continue && ! $install_codeium && [ -z "$custom_dir" ]; then
        echo "🌾 地地道道河南话 - 安装向导"
        echo ""
        echo "请选择要安装到的 AI 编程工具:"
        echo ""
        echo "  1) OpenClaw (龙虾 🦞)"
        echo "  2) Claude Code"
        echo "  3) OpenCode"
        echo "  4) Cursor"
        echo "  5) Windsurf"
        echo "  6) Aider"
        echo "  7) Cline"
        echo "  8) Continue"
        echo "  9) Codeium"
        echo "  10) 自定义目录"
        echo "  0) 全部安装"
        echo ""
        read -p "请输入选项 [0-10]: " choice
        
        case $choice in
            1) install_openclaw=true ;;
            2) install_claude=true ;;
            3) install_opencode=true ;;
            4) install_cursor=true ;;
            5) install_windsurf=true ;;
            6) install_aider=true ;;
            7) install_cline=true ;;
            8) install_continue=true ;;
            9) install_codeium=true ;;
            10) 
                read -p "请输入安装目录: " custom_dir
                ;;
            0) install_all=true ;;
            *) 
                print_error "无效选项"
                exit 1
                ;;
        esac
    fi
    
    echo ""
    echo "🌾 地地道道河南话 - 安装中..."
    echo ""
    
    # 克隆仓库
    local temp_dir=$(clone_repo)
    
    # 安装到指定工具
    if $install_all; then
        install_openclaw "$temp_dir"
        install_claude_code "$temp_dir"
        install_opencode "$temp_dir"
        install_cursor "$temp_dir"
        install_windsurf "$temp_dir"
        install_aider "$temp_dir"
        install_cline "$temp_dir"
        install_continue "$temp_dir"
        install_codeium "$temp_dir"
    else
        if $install_openclaw; then
            install_openclaw "$temp_dir"
        fi
        if $install_claude; then
            install_claude_code "$temp_dir"
        fi
        if $install_opencode; then
            install_opencode "$temp_dir"
        fi
        if $install_cursor; then
            install_cursor "$temp_dir"
        fi
        if $install_windsurf; then
            install_windsurf "$temp_dir"
        fi
        if $install_aider; then
            install_aider "$temp_dir"
        fi
        if $install_cline; then
            install_cline "$temp_dir"
        fi
        if $install_continue; then
            install_continue "$temp_dir"
        fi
        if $install_codeium; then
            install_codeium "$temp_dir"
        fi
        if [ -n "$custom_dir" ]; then
            install_custom "$temp_dir" "$custom_dir"
        fi
    fi
    
    # 清理临时文件
    rm -rf "$temp_dir"
    
    echo ""
    print_success "安装完成！"
    echo ""
    echo "📖 使用方法："
    echo "  在你的 AI 编程工具中，使用以下提示词调用："
    echo ""
    echo "  - 把这段话改成河南口吻"
    echo "  - 用河南话解释一下这个方言词"
    echo "  - 写一个河南风格的短视频文案"
    echo ""
    echo "📚 更多信息："
    echo "  - GitHub: https://github.com/Likenttt/didaohenanhua-skill"
    echo "  - 词库包含 149 个精选河南方言词汇"
    echo ""
    echo "中！开始使用吧 🌾"
}

# 运行主函数
main "$@"
