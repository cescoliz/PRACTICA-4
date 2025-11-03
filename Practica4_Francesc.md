---
title: |

  PRACTICA 4
---

Francesc Simó Olmo

2 ASIX


**Tasques a fer**

**Instal·lació de PhpMyAdmin**

• Instal·la phpMyAdmin juntament amb les extensions PHP necessàries
(php-mbstring, php-zip, php-gd, php-json, php-curl).

![](img/media/image1.png)


• Configura phpMyAdmin perquè funcione amb nginx.

![](img/media/image2.png)



**Permetre l'Accés per Contrasenya del root de MySQL**

• Canvia elmètode d'autenticació de l'usuari root de MySQL d'auth_socket
a caching_sha2_password o mysql_native_password.

![](img/media/image3.png)

• Verifica els mètodes d'autenticació utilitzats per cadascun dels
usuaris.

![](img/media/image4.png)

**Configuració de l'Accés per Contrasenya per a un Usuari Dedicat de
MySQL**

• Crea un nou usuari de MySQL amb una contrasenya segura.

![](img/media/image5.png)

• Dona-li al usuari els privilegis apropiats per gestionar les bases de
dades a través de phpMyAdmin.

![](img/media/image6.png)

**Assegura la Instància de phpMyAdmin**

• Crea un fitxer .htpasswd per emmagatzemar les credencials d'usuari i
contrasenya.

![](img/media/image7.png)

• Modifica la configuració del lloc per aplicar l'accés per usuari i
contrassenya.

![](img/media/image8.png)

• Reinicieu nginx per aplicar els canvis.
