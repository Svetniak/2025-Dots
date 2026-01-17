#Extracting archived files
extract () {
     if [ -f $1 ] ; then
         case $1 in
             *.tar.bz2)   tar xjf $1     ;;
             *.tar.gz)    tar xzf $1     ;;
             *.bz2)       bunzip2 $1     ;;
             *.rar)       unrar x $1     ;;
             *.gz)        gunzip $1      ;;
             *.tar)       tar xf $1      ;;
             *.tbz2)      tar xjf $1     ;;
             *.tgz)       tar xzf $1     ;;
             *.zip)       unzip $1       ;;
             *.Z)         uncompress $1  ;;
             *.7z)        7z x $1    ;;
             *)           echo "'$1' cannot be extracted via extract()" ;;
         esac
     else
         echo "'$1' is not a valid file"
     fi
}

#Sourcing fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

function mkt(){
	mkdir {nmap,content,exploits,scripts}
}

# Extract nmap information
extractPorts(){
	ports="$(cat $1 | grep -oP '\d{1,5}/open' | awk '{print $1}' FS='/' | xargs | tr ' ' ',')"
	ip_address="$(cat $1 | grep -oP '\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}' | sort -u | head -n 1)"
	echo -e "\n[*] Extracting information...\n" > extractPorts.tmp
	echo -e "\t[*] IP Address: $ip_address"  >> extractPorts.tmp
	echo -e "\t[*] Open ports: $ports\n"  >> extractPorts.tmp
	echo $ports | tr -d '\n' | xclip -sel clip
	echo -e "[*] Ports copied to clipboard\n"  >> extractPorts.tmp
	cat extractPorts.tmp; rm extractPorts.tmp
}

# Set 'man' colors
man() {
    env \
    LESS_TERMCAP_mb=$'\e[01;31m' \
    LESS_TERMCAP_md=$'\e[01;31m' \
    LESS_TERMCAP_me=$'\e[0m' \
    LESS_TERMCAP_se=$'\e[0m' \
    LESS_TERMCAP_so=$'\e[01;44;33m' \
    LESS_TERMCAP_ue=$'\e[0m' \
    LESS_TERMCAP_us=$'\e[01;32m' \
    man "$@"
}

# fzf improvement
function fzfl(){

	if [ "$1" = "h" ]; then
	  fzf -m --reverse --preview-window down:20 --preview '[[ $(file --mime {}) =~ binary ]] &&
    echo {} is a binary file ||
	  (bat --style=numbers --color=always {} ||
	  highlight -O ansi -l {} ||
	  coderay {} ||
	  rougify {} ||
	  cat {}) 2> /dev/null | head -500'

	else
    fzf -m --preview '[[ $(file --mime {}) =~ binary ]] &&
	  echo {} is a binary file ||
	  (bat --style=numbers --color=always {} ||
	  highlight -O ansi -l {} ||
	  coderay {} ||
	  rougify {} ||
	  cat {}) 2> /dev/null | head -500'
	fi
}

#Universal system update
sysupdate (){
  if command -v dnf &>/dev/null; then
    sudo dnf upgrade -y
  elif command -v apt &>/dev/null; then
    sudo apt update && sudo apt upgrade -y
  elif command -v pacman &>/dev/null; then
    sudo pacman -Syyu --noconfirm
  else
    echo "Unknown package manager"
  fi
}

#Universal app installer
appinstall (){
  echo -n "Application to install: "
  read app

  for manager in dnf apt pacman; do
    if command -v $manager &> /dev/null; then
      case $manager in
        dnf) sudo dnf install "$app" -y ;;
        apt) sudo apt install "$app" -y ;;
        pacman) sudo pacman -S "$app" --noconfirm ;;
      esac
      return
    fi
  done
  echo "No supported package manager found."
}

#Deleting files completely
function rmk(){
	scrub -p dod $1
	shred -zun 10 -v $1
}

#Show ip address
showip (){
  ip -4 a show scope global | grep inet | awk '{print $2}' | cut -d/ -f1
}

#System info
sysinfo (){
  echo "Host: $HOST"
  echo "Kernel: $(uname -r)"
  echo "Memory: $(free -h | awk '/Mem:/ { print $3 "/" $2 }')"
  echo "Uptime: $(uptime -p)"
  echo "installed packages: $(pacman -Q | wc -l)"
}

svc (){
  if [ $# -lt 2 ]; then
    echo "Usage: svc [start|stop|restart|status] <service>"
    return 1
  fi
  sudo systemctl "$1" "$2"
}
