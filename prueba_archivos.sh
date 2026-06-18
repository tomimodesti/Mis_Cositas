#!/bin/bash
#Prueba para generar archivos y leerlos
generar_artifact() {
    echo "Creando archivo" 
    echo "Execute order 66" > resultado.txt
    exit 0
}

procesar_artifact() {
    if [ -f resultado.txt ]; then 
        echo "Leyendo el archivo"
        cat resultado.txt
        exit 0
    else 
        exit 1
    fi
}

# bash ./prueba_archivos.sh generar 
# bash ./prueba_archivos.sh procesar 

case "$1" in
    generar)
        generar_artifact
        ;;
    procesar)
        procesar_artifact
        ;;
    *)
        echo "Uso: $0 {generar|procesar}" >&2
        exit 2
        ;;
esac