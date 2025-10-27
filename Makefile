all: programa
programa: src/main.cpp src/bip.cpp
	g++ -o programa src/main.cpp src/bip.cpp

clean:
	rm -f programa

run: programa
	./programa
