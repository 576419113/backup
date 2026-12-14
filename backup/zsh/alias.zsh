# 常见命令
alias ls='ls --color=auto'
alias tree="tree -C"
alias grep='grep --color=auto'
alias python='python3'
alias mkdir='mkdir -p -v'
# C/C++ 调试安全编译
alias gg++='g++ -std=c++20 -g -Og -fstack-protector-all -fstack-check -D_GLIBCXX_DEBUG -D_GLIBCXX_DEBUG_PEDANTIC -D_GLIBCXX_ASSERTIONS -fsanitize=address,undefined,leak -fsanitize-address-use-after-scope -fsanitize=float-divide-by-zero -fsanitize=float-cast-overflow -fno-omit-frame-pointer -fno-optimize-sibling-calls'
alias ggcc='gcc -g -Og -fstack-protector-all -fstack-check -D_GLIBCXX_DEBUG -D_GLIBCXX_DEBUG_PEDANTIC -D_GLIBCXX_ASSERTIONS -fsanitize=address,undefined,leak -fsanitize-address-use-after-scope -fsanitize=float-divide-by-zero -fsanitize=float-cast-overflow -fno-omit-frame-pointer -fno-optimize-sibling-calls'
# nvim编辑器
alias vim='nvim'
alias nano='nvim'
alias vi='nvim'
# 快速编辑 HyprArch 文件
alias vihyprarch='nvim ~/Documents/HyprArch.md'
# alist 数据目录
alias alist='cd ~/.local/share/alist; alist'
# 启动 llama.cpp
alias llama='~/Projects/llama.cpp/build/bin/llama'
# 启用/停止clash代理环境变量
alias clash_proxy_on='export http_proxy=http://127.0.0.1:7897; export https_proxy=https://127.0.0.1:7897'
alias clash_proxy_off='unset http_proxy; unset https_proxy'

# cd config/data
cdc() {
    cd "$HOME/.config/$1"
}
cdd() {
    cd "$HOME/.local/share/$1"
}

# LAMP 服务
lamp() {
    if [[ $# -ne 1 ]]; then
        echo "Usage: lamp start|stop|restart"
        return 1
    fi
    case $1 in
        start|stop|restart) ;;
        *)
            echo "Usage: lamp start|stop|restart"
            return 1
            ;;
    esac
    echo "sudo systemctl $1 httpd php-fpm mariadb"
    sudo systemctl "$1" httpd php-fpm mariadb
}

# 关闭 WayDroid
waydroid-kill()
{
    echo 'waydroid session stop; sudo systemctl stop waydroid-container'
    waydroid session stop; sudo systemctl stop waydroid-container
}

# FFmpeg 快速工具
ffmpeg-tool()
{
    _ffmpeg-tool_usage()
    {
        echo "Usage: ffmpeg-tool <option> <file>"
        echo "<option>  spectrum      -- Generate audio spectrum"
        echo "<file>    The file path"
    }
    if [[ $# -ne 2 ]]; then
        _ffmpeg-tool_usage
        return 1
    fi
    case $1 in
        spectrum)
            echo "ffmpeg -i $2 -filter_complex showspectrumpic=s=2560x1440:color=rainbow:legend=1 -frames:v 1 $2.png"
            ffmpeg -i "$2" -filter_complex showspectrumpic=s=2560x1440:color=rainbow:legend=1 -frames:v 1 "$2.png"
            ;;
        *)
            _ffmpeg-tool_usage
            return 1
            ;;
    esac
}

# Docker 拉取长链接并快速改名
dokcer-long-pull()
{
    if [[ $# -ne 2 ]]; then
        echo "Usage: docker-long-pull <url> <tag>"
        return 1
    fi
    local line_count
    line_count=$(docker image ls "$1" | wc -l)
    if [[ $line_count -eq 2 ]]; then
        echo "The image $1 has existed! "
        return 1
    fi
    echo "docker pull $1"
    docker pull "$1"
    echo "docker tag $1 $2"
    docker tag "$1" "$2"
    echo "docker rmi $1"
    docker rmi "$1"
}

# 将 /home/beiming/Projects/Beiming C++ Library/clang-format/beiming.yaml 连接到当前目录
gen_clang-format()
{
    echo 'ln -s "/home/beiming/Projects/Beiming C++ Library/clang-format/beiming.yaml" -f .clang-format'
    ln -s "/home/beiming/Projects/Beiming C++ Library/clang-format/beiming.yaml" -f .clang-format
}

# 将目录转化为禁用写时复制的目录，确保安全性不删除原始文件夹
btrfs+C()
{
    if [[ $# -ne 1 ]]; then
        echo "Usage: btrfs+C <directory>"
        return 1
    fi
    if [[ ! -d "$1" ]]; then
        echo "Error: no such directory $1"
        return 1
    fi
    echo "mv $1 $1.old"
    mv "$1" "$1.old"
    echo "mkdir $1"
    mkdir "$1"
    echo "sudo chattr +C $1"
    sudo chattr +C "$1"
    echo "cp -a --reflink=never $1.old/. $1"
    cp -a --reflink=never "$1.old/." "$1"
}
