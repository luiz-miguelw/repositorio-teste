all: programa

programa: src/candidato.o src/empresa.o recrutador.o main.o
	g++ -o programa src/candidato.o src/empresa.o recrutador.o main.o

src/candidato.o: src/candidato.cpp includes/candidato.h
	g++ -Iincludes -c src/candidato.cpp -o src/candidato.o

src/empresa.o: src/empresa.cpp includes/empresa.h
	g++ -Iincludes -c src/empresa.cpp -o src/empresa.o

src/recrutador.o: src/recrutador.cpp includes/candidato.h includes/empresa.h
	g++ -Iincludes -c src/recrutador.cpp -o src/recrutador.o

main.o: main.cpp includes/candidato.h includes/empresa.h includes/recrutador.h
	g++ -Iincludes -c main.cpp -o main.o

run: programa
	./programa

teste: teste.o src/candidato.o src/empresa.o src/recrutador.o
	g++ -o teste teste.o src/candidato.o src/empresa.o src/recrutador.o
	./teste

teste.o: teste.cpp includes/candidato.h includes/empresa.h includes/recrutador.h
	g++ -Iincludes -c teste.cpp -o teste.o

clean:
	rm -f *.o src/*.o programa teste