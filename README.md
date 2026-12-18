# Практическая работа №13: образ Packer + Ansible, Flask за Nginx

**Платформа:** Yandex Cloud
**ОС образа:** Ubuntu 22.04 LTS
**ID созданного образа:** `fd8o1v5o90701u88o3c5`

## 1. Сборка образа

```bash
cd packer/
packer init .
packer validate -var-file="secret.pkrvars.hcl" .
packer build -var-file="secret.pkrvars.hcl" .
```

ID готового образа берётся из вывода `packer build` или командой
`yc compute image list`. Он указан в `ansible/create-vm.yml` в переменной `image_id`.

## 2. Создание ВМ и запуск приложения

```bash
cd ansible/
ansible-playbook create-vm.yml
```

Playbook создаёт ВМ из образа (если её ещё нет), ждёт SSH, включает автозапуск
и запускает `flask-app` и `nginx`, затем проверяет страницу по HTTP.

## 3. Проверки

## Подтверждение

- вывод `packer build` (образ создан)

<p align="center">
  <img src="scrinshot/1.png" width="700" alt="Описание картинки">
</p>

- первый запуск `ansible-playbook create-vm.yml`

<p align="center">
  <img src="scrinshot/2.png" width="700" alt="Описание картинки">
</p>

- вывод "Hello from Packer image!"

<p align="center">
  <img src="scrinshot/3.png" width="700" alt="Описание картинки">
</p>

- перезагрузка ВМ: подключилась к вм по ssh, сделала reboot, в облаке перезагрузки не видно было, веб-страница на секунд 10 пропала и появилась снова:

<p align="center">
  <img src="scrinshot/4.png" width="700" alt="Описание картинки">
</p>

- повторный запуск `ansible-playbook create-vm.yml`

<p align="center">
  <img src="scrinshot/5.png" width="700" alt="Описание картинки">
</p>
