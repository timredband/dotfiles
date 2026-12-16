# ~/.bashrc: executed by bash for non-login interactive shells.

case $- in
    *i*) ;;
    *) return ;;
esac

for f in ~/.bashrc.d/*.sh; do
    [ -r "$f" ] && source "$f"
done

if [ -f ~/.bash_aliases ]; then
    source ~/.bash_aliases
fi
