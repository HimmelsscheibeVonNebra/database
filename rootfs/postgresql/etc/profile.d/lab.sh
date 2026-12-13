export TERM=xterm-256color
export LANG=C.UTF-8
# Korea Standard Time without reading tzdata (POSIX TZ string); the server uses Asia/Seoul
export TZ=KST-9
export EDITOR=nano
# PostgreSQL 18: the programs (psql, pg_ctl, initdb ...) and the database cluster
export PATH=/usr/libexec/postgresql18:$PATH
export PGDATA=$HOME/pgdata
# "psql" alone opens the madang database
export PGDATABASE=madang
# The serial terminal on the web page is 100x30 (js/lab.js).
case "$(tty)" in /dev/ttyS*) stty rows 30 cols 100 ;; esac

alias ll='ls -l'
if [ "$(id -u)" = 0 ]; then
	PS1='postgresql-lab:\w# '
else
	PS1='student@postgresql-lab:\w\$ '
	# The bootstrap image used to bake the cluster has no template yet.
	if [ -f /usr/local/share/pgdata.tar.gz ] && ! pg_ctl status >/dev/null 2>&1; then
		printf '  Starting PostgreSQL ...\n'
		pg start >/dev/null || printf '  PostgreSQL did not start: pg log\n'
	fi
fi
export PS1
cd "$HOME"
# lab.dir=<dir> on the kernel command line: the page's start directory
dir=$(sed -n 's/.*lab\.dir=\([^ ]*\).*/\1/p' /proc/cmdline)
[ -n "$dir" ] && [ -d "$HOME/$dir" ] && cd "$HOME/$dir"
unset dir
# js/lab.js waits for "Lab -- " to know the shell is up.
printf '\n  PostgreSQL Lab -- PostgreSQL %s   %s\n\n' "$(postgres -V | cut -d' ' -f3)" "$(pwd)"
