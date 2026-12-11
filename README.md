# 4а. S3 та доступ до файлу

Файл `message.txt` розміщується в приватному бакеті. AWS CLI формує тимчасове посилання для читання.

Перед запуском потрібні AWS CLI v2, Terraform та авторизований AWS-профіль. Виберіть профіль через `AWS_PROFILE`. Регіон за замовчуванням — `us-east-1`.

```sh
terraform init
terraform apply
```

```sh
region=$(terraform output -raw region)
aws s3 ls "s3://$(terraform output -raw bucket)/" --region "$region"
url=$(aws s3 presign "$(terraform output -raw object_uri)" --region "$region" --expires-in 900)
curl -fsS "$url"
```

Зробіть знімок результату `aws s3 ls` і читання файлу через URL. Підписане посилання діє до 15 хвилин і може завершитися раніше, якщо спливає AWS-сесія.

## Видалення ресурсів

Після демонстрації виконайте `terraform destroy` у цьому каталозі. Виконуйте команду лише для стану цього навчального проєкту.

## Підтвердження роботи

- [Перелік файлів S3 і успішне читання через підписане посилання](evidence/s3-cli.png)
