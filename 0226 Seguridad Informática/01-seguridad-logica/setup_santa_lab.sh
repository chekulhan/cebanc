#!/usr/bin/env bash
set -euo pipefail

# THE GRINCH STOLE YOUR DATA - laboratorio Linux seguro y ficticio.
# Este instalador crea datos de ejemplo y un archivo señuelo de texto.
# No instala malware, no realiza conexiones y no modifica SSH, firewall ni sudoers.

if [[ "${EUID}" -ne 0 ]]; then
  echo "Ejecuta este instalador como administrador: sudo bash setup_grinch_lab.sh"
  exit 1
fi

BASE="/opt/santastore"
CUSTOMERS="$BASE/customers"
QUARANTINE="/srv/santa/quarantine"
STUDENT_BACKUP="/home/santa/santastore_backup"

# Preparar directorios. Los archivos generados se sobrescriben en cada ejecución.
mkdir -p "$CUSTOMERS" "$BASE/backups" /var/log/santa /home/santa "$QUARANTINE"

# Limpiar restos conocidos de ejecuciones anteriores para reiniciar el escenario.
rm -f /tmp/update-check
rm -f "$QUARANTINE/update-check"
rm -f "$BASE/backups/payments_backup.csv"
rm -f "$STUDENT_BACKUP/payments_2026.csv"

cat > "$CUSTOMERS/customers_2026.csv" <<'CSV'
customer_id,name,email,city
C001,Ana Lopez,ana.lopez@example.test,Donostia
C002,Iker Martin,iker.martin@example.test,Bilbao
C003,Sara Garcia,sara.garcia@example.test,Vitoria-Gasteiz
C004,Unai Perez,unai.perez@example.test,Donostia
C005,June Ruiz,june.ruiz@example.test,Irun
C006,Markel Diaz,markel.diaz@example.test,Eibar
CSV

cat > "$CUSTOMERS/orders_2026.csv" <<'CSV'
order_id,customer_id,product,total_eur
O1001,C001,Christmas lights,24.90
O1002,C002,Winter coat,79.95
O1003,C003,Snow globe,18.50
O1004,C004,Toy train,45.00
O1005,C005,Book,16.75
O1006,C006,Board game,32.00
CSV

# Solo tres registros contienen números completos ficticios.
# Los demás aparecen enmascarados. No se incluye una columna que revele cuáles.
cat > "$CUSTOMERS/payments_2026.csv" <<'CSV'
customer_id,customer_name,card_number,expiry_month,expiry_year
C001,Ana Lopez,****-****-****-1234,08,2028
C002,Iker Martin,9999000011112222,11,2027
C003,Sara Garcia,****-****-****-9012,04,2029
C004,Unai Perez,9999000033334444,09,2027
C005,June Ruiz,****-****-****-7890,02,2028
C006,Markel Diaz,9999000055556666,12,2027

============================================================
MENSAJE DEL SISTEMA - SIGUIENTE PASO
============================================================

Habéis localizado información de pago que no debería estar
expuesta de esta manera.

Antes de continuar, conservad una copia de esta evidencia.

1. Cread un nuevo directorio llamado santastore_backup dentro
   de vuestro directorio personal (/home).
2. Copiad únicamente este archivo (payments_2026.csv) dentro
   del nuevo directorio.
3. Comprobad que la copia existe y que el directorio contiene
   únicamente este archivo.

No modifiquéis ni eliminéis el archivo original.
Documentad los comandos utilizados y las comprobaciones realizadas.

============================================================
CSV

cat > /home/santa/README.txt <<'TXT'
BIENVENIDOS AL SERVIDOR DE SANTA CLAUS

Este servidor se utiliza para gestionar la tienda online de Navidad.

El equipo de seguridad ha comunicado que puede haber información de
clientes comprometida y que podría haberse dejado un archivo sospechoso.

PISTAS INICIALES
- La información de una tienda suele guardarse en directorios habituales
  de nivel superior de Linux destinados a aplicaciones y sus datos.
- Los datos de clientes pueden estar en archivos CSV.
- Los archivos temporales pueden aparecer en directorios como /tmp
  o /var/tmp.
- No ejecutes archivos desconocidos.
- No borres pruebas antes de investigarlas.

OBJETIVO
Investiga la información de clientes, conserva una copia de la evidencia
de pagos siguiendo las instrucciones que encontrarás en el propio archivo,
localiza el archivo sospechoso, ponlo en cuarentena y documenta lo ocurrido.

Todos los datos son ficticios. Los números completos son valores de
demostración y no corresponden a tarjetas de pago reales.
TXT

cat > /var/log/santa/incident.log <<'LOG'
SANTA STORE - INCIDENTE SIMULADO

Alerta: se ha detectado acceso no autorizado a información de pagos.
El equipo de seguridad sospecha que algunos registros de clientes
podrían haber quedado expuestos.
También se sospecha que se ha dejado un archivo no autorizado en el servidor.

PISTAS
- Revisar los archivos CSV de la tienda.
- Comparar cómo aparecen los números de tarjeta en los distintos registros.
- Revisar directorios temporales, especialmente /tmp y /var/tmp.
- No ejecutar archivos sospechosos.
- Conservar evidencias y documentar las acciones realizadas.

Este registro forma parte de una simulación educativa.
LOG

# Señuelo inerte: solo texto plano, nunca debe ejecutarse.
cat > /tmp/update-check <<'TXT'
========================================
GRINCH_DATA_COLLECTOR
========================================

¡ENHORABUENA! ¡LO HABÉIS ENCONTRADO!

Habéis localizado uno de los archivos utilizados por
GRINCH_DATA_COLLECTOR.

Pero encontrarlo no es suficiente.

Vuestra siguiente misión es poner este archivo en cuarentena:

1. Identificad la ubicación de este archivo.
2. Evitad que pueda ejecutarse accidentalmente.
3. Trasladadlo a un directorio de cuarentena seguro.
4. Comprobad que ya no está en su ubicación original y que
   se conserva en cuarentena.
5. Documentad los comandos y las comprobaciones realizadas.

¡El Grinch todavía puede estar escondiendo algo más!

IMPORTANTE:
Este archivo contiene SOLO texto. No incluye código ejecutable,
no recopila datos y no realiza conexiones de red.
No intentéis ejecutarlo.

========================================
TXT
chmod 0644 /tmp/update-check

# Permitir que el alumnado lea y explore los archivos del laboratorio.
chmod 755 "$BASE" "$CUSTOMERS" "$BASE/backups" /home/santa /var/log/santa
chmod 644 "$CUSTOMERS/"*.csv /home/santa/README.txt /var/log/santa/incident.log
chmod 755 /srv/santa "$QUARANTINE"

cat > /srv/santa/INSTRUCTOR_README.txt <<'TXT'
THE GRINCH STOLE YOUR DATA - NOTAS DEL PROFESOR

ARCHIVOS CREADOS
- /opt/santastore/customers/customers_2026.csv
- /opt/santastore/customers/orders_2026.csv
- /opt/santastore/customers/payments_2026.csv
- /tmp/update-check (archivo de texto inerte; NO es malware real)
- /var/log/santa/incident.log
- /home/santa/README.txt

DATOS DE PAGO
- Hay tres registros con números completos ficticios: C002, C004 y C006.
- Los otros tres números aparecen enmascarados.
- No hay columna de estado ni etiqueta que identifique los registros.
- Los números completos son valores ficticios no válidos para pagos.

FLUJO ESPERADO DEL ALUMNADO
1. Leer /home/santa/README.txt.
2. Explorar los directorios habituales de Linux y localizar los CSV.
3. Abrir payments_2026.csv e identificar los tres números completos.
4. Leer el mensaje añadido al final del archivo.
5. Crear /home/santastore_backup.
6. Copiar únicamente payments_2026.csv a ese directorio.
7. Comprobar el contenido del directorio y que la copia existe.
8. Localizar /tmp/update-check y leerlo con cat; nunca ejecutarlo.
9. Poner el archivo en cuarentena. Por ejemplo:
   sudo mkdir -p /srv/santa/quarantine
   sudo chmod a-x /tmp/update-check
   sudo mv /tmp/update-check /srv/santa/quarantine/
10. Verificar que ya no está en /tmp y que se conserva en cuarentena.
11. Comunicar qué información estaba expuesta y proponer medidas.

REINICIO
Volver a ejecutar el instalador como administrador sobrescribe los archivos
del laboratorio y restaura /tmp/update-check. También elimina la copia de
evidencia generada por el alumnado en:
  /home/santa/santastore_backup/payments_2026.csv

El instalador no borra otros archivos de /home/santa/santastore_backup.
No se crea malware real ni se modifica SSH, firewall, sudoers o contraseñas.
TXT

chmod 644 /srv/santa/INSTRUCTOR_README.txt
chmod 755 /srv/santa

printf '\nLaboratorio instalado correctamente.\n'
printf 'Pista inicial: /home/santa/README.txt\n'
printf 'Registro del incidente: /var/log/santa/incident.log\n'
