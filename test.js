# Ejemplo conceptual de descarga de archivos
funcion descargar_archivo(archivo):
    print("Iniciando descarga de " + archivo)
    esperar(5 segundos) # Simula tiempo de red
    print("Descarga finalizada: " + archivo)

# Ejecución Secuencial (Tarda 10 segundos)
descargar_archivo("foto.jpg")
descargar_archivo("video.mp4")

# Ejecución con Multithreading (Tarda aprox. 5 segundos)
hilo1 = nuevo Hilo(descargar_archivo, "foto.jpg")
hilo2 = nuevo Hilo(descargar_archivo, "video.mp4")
hilo1.iniciar()
hilo2.iniciar()