

	export debug=1
if [ -s "./src/modules/connection-status.sh" ]; then
	source "./src/modules/connection-status.sh"
	tmp="./tmp"
elif [ -s "../src/modules/connection-status.sh" ]; then
	source "../src/modules/connection-status.sh"
	tmp="../tmp"
else
	echo "error cannot find: connection-status.sh"
	exit 1
fi
	statefile_disconnect="${tmp}/disconnect.state"
	statefile_setaddr="${tmp}/setaddr.state"
	statefile_setstate="${tmp}/setstate.state"
	mkdir -p "${tmp}"

_print_msg(){ echo -e "\033[0;93m${@}\033[0m"; }
_print_done(){ echo -e "\033[0;92m${@}\033[0m"; }
_print_error(){ echo -e "\033[1;91m${@}\033[0m"; }

_test_setaddr(){
	local x
		p=0
	for x in 1 2 3 4; do
		if [ "${x}" = "1" ]; then
			_print_msg "testing 1"
			export setaddr_error_msg=""
			export setaddr_error_msg2=""
		elif [ "${x}" = "2" ]; then
			_print_msg "testing 2"
			export setaddr_error_msg=" "
			export setaddr_error_msg2="Invalid argument"
		elif [ "${x}" = "3" ]; then
			_print_msg "testing 3"
			export setaddr_error_msg="Permission denied"
			export setaddr_error_msg2=""
		elif [ "${x}" = "4" ]; then
			_print_msg "testing 4"
			export setaddr_error_msg="Permission denied"
			export setaddr_error_msg2="Invalid argument"
		fi
			unset PREV_ADDR; rm "${statefile_setaddr}" 2>/dev/null
			_connection_interface_setaddr "--random" "${iface}" "0" "${statefile_setaddr}" "${statefile_setstate}"
		if [ "${x}" = "1" ]; then
			if ([ -f "${statefile_setaddr}" ] && \
				[ ! -s "${statefile_setaddr}" ] && \
				[ ! -x "${statefile_setaddr}" ]); then
				_print_done "passed-1"
				p=$((p+1))
			else
				_print_error "failed-1"
			fi
		elif [ "${x}" = "2" ]; then
			if ([ -f "${statefile_setaddr}" ] && \
				[ ! -s "${statefile_setaddr}" ] && \
				[ -x "${statefile_setaddr}" ]); then
				_print_done "passed-2"
				p=$((p+1))
			else
				_print_error "failed-2"
			fi
		elif [ "${x}" = "3" ]; then
			if ([ -f "${statefile_setaddr}" ] && \
				[ -s "${statefile_setaddr}" ] && \
				[ ! -x "${statefile_setaddr}" ]); then
				_print_done "passed-3"
				p=$((p+1))
			else
				_print_error "failed-3"
			fi
		elif [ "${x}" = "4" ]; then
			if ([ -f "${statefile_setaddr}" ] && \
				[ -s "${statefile_setaddr}" ] && \
				[ -x "${statefile_setaddr}" ]); then
				_print_done "passed-4"
				p=$((p+1))
			else
				_print_error "failed-4"
			fi
		fi
	done
	_print_msg "tests: 4\npassed: ${p}"

}

_test_disconnect(){

		p=0
		export disconnect_error_msg=""
		rm "${statefile_disconnect}" 2>/dev/null
		_connection_interface_disconnect "${iface}" "0" "${statefile_disconnect}" "${statefile_setstate}"
	if ([ -f "${statefile_disconnect}" ] && \
		[ ! -s "${statefile_disconnect}" ]); then
		_print_done "disconnect test passed: 1"
		p=$((p+1))
	else
		_print_error "disconnect test failed: 1"
	fi

		export disconnect_error_msg="Operation not permitted"
		rm "${statefile_disconnect}" 2>/dev/null
		_connection_interface_disconnect "${iface}" "0" "${statefile_disconnect}" "${statefile_setstate}"
	if ([ -f "${statefile_disconnect}" ] && \
		[ -s "${statefile_disconnect}" ]); then
		_print_done "disconnect test passed: 2"
		p=$((p+1))
	else
		_print_error "disconnect test failed: 2"
	fi

		_print_msg "tests: 2\npassed: ${p}"
}

iface="${iface:-wlan0}"
_test_disconnect
_test_setaddr
