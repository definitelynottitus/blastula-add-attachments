# R Blastula Add Mutiple Attachments


## Introduction:

The aim of this function is to improve readability and modularity of
building data pipelines when sending email with mutiple attachments

## How to use/install

Download or copy the add_attachments.R script to your project directory
and run:

``` r
source(here::here('add_attachments.R'))
```

Will submit a pull request to the main package soon to improve this part
of the process

## Add mutiple attachments currently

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

## Add mutiple attachments using `add_attachments()`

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

## Practical Use Case

This improvement is especially useful when integrating adding email
attachments into a R function form as seen below without any for loop
involved

``` r
send_report <- function(report, ..., has_attachment = F) {
  
  attachments <- rlang::list2(...)

  compose_email( body = "Hello, Please see all attachments.") |> 
    {if (has_attachment) . |> add_attachments(attachments) else .} |> 
    smtp_send(
    to = "jane_doe@example.com",
    from = "joe_public@example.net",
    subject = "Testing the `smtp_send()` function",
    credentials = creds_file("email_creds")
  )

}
```
