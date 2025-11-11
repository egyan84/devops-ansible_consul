## Задание 1. Удаленное конфигурирование узла через Ansible

Vagrantfile для создания 3 машин: manager, node01, node02. 

![alt text](images/1.png)

Запускаем и проверем состояние.

![alt text](images/2.png)

Заходим на manager и проверяем подключение к node01 через ssh по приватной сети.

![alt text](images/3.png)

Генерируем ssh-ключ для подключения к node01 из manager (без passphrase).

![alt text](images/4.png)

Копируем ключ на node01

![alt text](images/5.png)

Подключаемся к node01

![alt text](images/6.png)

Так же подключаемся к node02

![alt text](images/7.png)

Копируем на manager docker-compose файл и исходный код микросервисов.

![alt text](images/8.png)

Проверяем результат копирования

![alt text](images/9.png)
  
Устанавливаем Ansible на менеджер

![alt text](images/10.png)

Создаем папку ansible, в которой создаем inventory-файл.

![alt text](images/11.png)

Используем модуль ping для проверки подключения через Ansible.

![alt text](images/12.png)

Плейбук для Ansible, который выполняет apt update, устанавливает docker, docker-compose, копирует compose-файл из manager'а и разворачивает микросервисное приложение.

![alt text](images/13.png)

Запускаем плейбук

![alt text](images/14.png)

Проверяем запущенные контейнеры на node01

![alt text](images/15.png)

Тесты Newman (консольная утилита для запуска коллекции тестов, созданные в Postman) проходят успешно.

![alt text](images/16.png)

Сформируем три роли:
- роль application выполняет развертывание микросервисного приложения при помощи docker-compose;

![alt text](images/17.png)

- apache устанавливает и запускает стандартный apache сервер;

![alt text](images/18.png)


- postgres устанавливает и запускает postgres, создает базу данных с произвольной таблицей и добавляет в нее три произвольные записи.

![alt text](images/19.png)

создает базу данных с произвольной таблицей и добавляет в нее три произвольные записи.

![alt text](images/19-1.png)

Назначим первую роль node01 и вторые две роли node02,

![alt text](images/20.png)

проверим postman-тестами работоспособность микросервисного приложения. 

![alt text](images/21.png)

Удостоверимся в доступности postgres и apache-сервера.

Для Apache веб-страница должна открыться в браузере. 

![alt text](images/22.png)

Что касается PostgreSQL, отобразим содержимое ранее созданной таблицы с данными.

![alt text](images/23.png)

## Задание 2. Service Discovery

Напишем два конфигурационных файла для consul:

- consul_server.hcl:
настроим агент как сервер;
укажем в advertise_addr интерфейс, направленный во внутреннюю сеть Vagrant;

![alt text](images/24.png)

- consul_client.hcl:
настроим агент как клиент;
укажем в advertise_addr интерфейс, направленный во внутреннюю сеть Vagrant.

![alt text](images/25.png)

Обновляем файл site.yml

![alt text](images/26.png)

Запускаем на всех виртуальных машинах команду consul agent -config-dir=/etc/consul.d и в браузере набираем http://localhost:8500

![alt text](images/27.png)

Создадим с помощью Vagrant четыре машины: consul_server, api, manager и db.

Прокинем порт 8082 с api на локальную машину для доступа к пока еще не развернутому api, и порт 8500 с consul_server для доступа к ui consul.

![alt text](images/28.png)

Напишем плейбук для ansible и четыре роли:

- install_consul_server, которая:
работает с consul_server;
копирует consul_server.hcl;
устанавливает consul и необходимые для consul зависимости;
запускает сервис consul;

![alt text](images/29.png)

- install_consul_client, которая:
работает с api и db;
копирует consul_client.hcl;
устанавливает consul, envoy и необходимые для consul зависимости;
запускает сервис consul и consul-envoy;

![alt text](images/29-1.png)

- install_db, которая:
работает с db;
устанавливает postgres и запускает его;
создает базу данных hotels_db;

![alt text](images/29-2.png)

- install_hotels_service, которая:
работает с api;
копирует исходный код сервиса;
устанавливает openjdk-8-jdk;
запускает собранный jar-файл командой java -jar <путь до hotel-service>/hotel-service/target/<имя jar-файла>.jar.

![alt text](images/29-3.png)

Напишем плейбук для запуска ролей

![alt text](images/30.png)

Проверяем работоспособность CRUD-операций над сервисом отелей. 

![alt text](images/31.png)


































