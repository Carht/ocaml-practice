# Generador de disco virtual

Genera un disco vitual de 10 megabytes en el directorio donde es ejecutado el binario

# Instalación Debian 12 GNU/Linux

```bash
apt install libguestfs-ocaml libguestfs-ocaml-dev libguestfs-tools
```

# Compilación y ejecución

```bash
dune build
cd _build/default
./disk.exe
``

Se generará en "." un disco virtual de 10Mb
