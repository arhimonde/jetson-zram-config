# Optimización de Memoria ZRAM para NVIDIA Jetson Orin Nano

Este repositorio contiene las configuraciones y scripts utilizados para optimizar el rendimiento de la **NVIDIA Jetson Orin Nano (8GB)** mediante el uso de **ZRAM** (swap comprimido en RAM).

## 🚀 ¿Qué es ZRAM?

ZRAM es un módulo del kernel que crea un dispositivo de intercambio (swap) comprimido dentro de la memoria RAM. En lugar de utilizar almacenamiento físico lento (como una tarjeta MicroSD o un NVMe), ZRAM permite:

*   **⚡ Velocidad Superior:** El acceso a la RAM es órdenes de magnitud más rápido que al almacenamiento físico.
*   **💾 Mayor Capacidad Utilizable:** Al comprimir los datos en tiempo real (utilizando algoritmos como `lzo-rle`), 8GB de RAM física pueden actuar como ~12-14GB de memoria lógica.
*   **🛡️ Prolongación de Vida Útil:** Reduce drásticamente las operaciones de escritura en discos NAND (SSD/SD), evitando su degradación prematura.

## 🤖 ¿Por qué es vital para IA y LLMs?

En dispositivos de borde (Edge AI) como la Jetson Orin, el uso de modelos de lenguaje grandes (**LLMs**) como Llama 3 o Vision Transformers consume gran cantidad de memoria. 

Con esta configuración de ZRAM de **~4GB (6 dispositivos de 635MB)**, mi Jetson puede ejecutar modelos que de otro modo causarían un *Out Of Memory (OOM) error* y el cierre del sistema.

## 🛠️ Cómo aplicar esta configuración

1.  Clona este repositorio:
    ```bash
    git clone https://github.com/arhimonde/jetson-zram-config
    cd jetson-zram-config
    ```

2.  Dale permisos de ejecución al script:
    ```bash
    chmod +x install_zram.sh
    ```

3.  Ejecuta el script de configuración:
    ```bash
    ./install_zram.sh
    ```

4.  Verifica que ZRAM esté activo:
    ```bash
    zramctl
    ```

---
**👨‍💻 Desarrollado por [George Gabor (arhimonde)](https://github.com/arhimonde)**
*Ingeniero Informático | Especialista en Sistemas NVIDIA Jetson y Edge AI*
