all:
	make -C lib
	make -C apps/backend
	make -C apps/balancer
	make -C apps/loadgen

clean:
	make -C apps/backend clean
	make -C apps/balancer clean
	make -C apps/loadgen clean
	make -C lib clean

test: all
	sh tests/test_loadgen_version.sh
	sh tests/test_loadgen_help.sh

.PHONY: all clean test
	
