# How to use this function


# Introduction:

The aim of this function is to improve readability of the pipeline when
sending email with mutiple attachments

# Example of improving adding mutiple attachments

## How to add mutiple attachments currently

``` r
email <- compose_email( body = "Hello, Please see all attachments.")

email |> 
    add_attachment(file.path('example1.png')) |> 
    add_attachment(file.path('example2.csv')) |> 
    add_attachment(file.path('example3.pdf')) |> 
    #   more add_ttachment() ... 
    smtp_send(
    to = "jane_doe@example.com",
    from = "joe_public@example.net",
    subject = "Testing the `smtp_send()` function",
    credentials = creds_file("email_creds")
  )
```

## How to add mutiple attachments using `add_attachments()`

``` r
email <- compose_email( body = "Hello, Please see all attachments.")

attachments <- list(
    file.path('example1.png'), 
    file.path('example2.csv'),
    file.path('example3.pdf')
  )

email |> 
    add_attachments(attachments) |> 
    smtp_send(
    to = "jane_doe@example.com",
    from = "joe_public@example.net",
    subject = "Testing the `smtp_send()` function",
    credentials = creds_file("email_creds")
  )
```
