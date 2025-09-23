run:
	tinyproxy -d -c tinyproxy.conf

install:
	sudo apt-get update && sudo apt-get build-essential -y
	wget https://github.com/tinyproxy/tinyproxy/releases/download/1.11.2/tinyproxy-1.11.2.tar.gz
	tar -xvzf tinyproxy-1.11.2.tar.gz
	cd tinyproxy-1.11.2 && ./autogen.sh && ./configure && make && !! make install

