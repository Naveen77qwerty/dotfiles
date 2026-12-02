function update --wraps='sudo cachyos-rate-mirrors && sudo pacman -Syu' --wraps='sudo cachyos-rate-mirrors && sudo pacman -Syu && paru -Syu' --description 'alias update=sudo cachyos-rate-mirrors && sudo pacman -Syu && paru -Syu'
    sudo cachyos-rate-mirrors && sudo pacman -Syu && paru -Syu $argv
end
