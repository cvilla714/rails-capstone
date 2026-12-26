![](https://img.shields.io/badge/Microverse-blueviolet)

# Rails Capstone Project

> This project was about creating a Sports Article App, where the users will have the choice to select from
> several categories and get articles that are making references to the respective categories. The user can
> create their articles as well and add categories to add value to the app.
> It features on the main page the article with the most likes
> And each card displays the most recent article and the corresponding picture.

![screenshot](./app_screenshot.png)
![screenshot](./docs/erd.png)

Additional description about the project and its features.

## Built With

- Ruby
- Ruby on Rails
- Boostrap
- PostgreSQL

## Live Demo

[Live Demo Link](https://cosmel-sports-articles.vercel.app)

## Getting Started

To get a local copy up and running follow these simple example steps.

- First thing is to clone the repo by clicking on the green button that says "code" on the top right corner
- and in your command line please run this commands
- ` git clone git@github.com:cvilla714/rails-capstone.git`
- then run `cd rails-capstone/`
- this will get you in the directory where the app is.
- Please follow the setup and install sections to get the app working

### Prerequisites

- Ruby 3.3 or newer
- PostgreSQL

### Setup

- Run `bin/setup`. It installs the gems, prepares the database and adds example articles

### Usage

- Run `bin/rails server` and open `http://localhost:3000/` in your browser
- You can log in with `luffy@example.com` and `local-only-password`, or register

### Run tests

- Run `bundle exec rspec --format documentation`

### Deployment

- The `Dockerfile` runs the app on Vercel or any other container host
- Set `SECRET_KEY_BASE` to a long random text and `DATABASE_URL` to a PostgreSQL database
- When the server starts, it creates or updates the tables and adds the example articles to an empty database

## Authors

👤 **Cosmel Villalobos**

- Github: [@cvilla714](https://github.com/cvilla714)
- Twitter: [@kckeyti](https://twitter.com/kckeyti)
- LinkedIn: [Cosmel Villalobos](https://www.linkedin.com/in/cosvilla/)

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

Feel free to check the [issues page](https://github.com/cvilla714/rails-capstone/pulls).

## Show your support

Give a ⭐️ if you like this project!

## Acknowledgments

- Nelson Sakwa on Behance
- Bootstrap
- Font Awesome

## 📝 License

This project is [MIT](https://github.com/cvilla714/rails-capstone/blob/development/LICENSE) licensed.
