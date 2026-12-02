function jailcode --wraps='firejail --net=none code' --wraps='firejail --net=none code & disown' --description 'alias jailcode=firejail --net=none code & disown'
    firejail --net=none code & disown $argv
end
