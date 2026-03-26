# README

# 📸 Pexels Collection Viewer (Rails)

A simple **Rails application** that lets you view photos from a **Pexels collection** by entering a collection ID. Built as part of **The Odin Project** curriculum.

This project demonstrates how to:

- Consume external APIs in Rails
- Use **Rails credentials** for API keys
- Render dynamic content without a database
- Organize code with **service objects**

---

## 🔹 Features

- Enter a **Pexels collection ID** on the home page
- Fetch photos from the Pexels API
- Display images along with the photographer name
- Uses a **StaticPagesController** — no database required
- Clean separation of API logic via a **PexelsService**

---

## 🛠️ Technologies

- Ruby 3.x
- Rails 7.x
- HTTParty gem (for API requests)
- Rails credentials for API key security

---

## ⚡ Installation

1. Clone the repository:

```bash
git clone https://github.com/fredymarb/odin-pexels-api.git
cd odin-pexels-api
```

2. Install Dependencies

```bash
bundle install
```

3. Create new Rails credentials (or use your own api key)

```bash
EDITOR="code --wait" rails credentials:edit
```

Add your pexels api key

```yaml
<YAML>
pexels:
  api_key: YOUR_API_KEY_HERE
```

4. Start the server

```bash
rails server
```

5. Open the app in your browser

```
http://127.0.0.1:3000/
```

## 📌 Usage

1. On the home page, enter a Pexels collection ID in the form.
2. Click Load Collection.
3. The page refreshes and displays all photos from the collection.
4. Each photo shows:
   - Image (medium size)
   - Photographer name

## ⚡ Routes

| Route   | Controller#Action   |
| ------- | ------------------- |
| `/`     | `static_pages#home` |
| `/home` | `static_pages#home` |

## 🔹 Learnings

- Rails as an API consumer: fetch and display external data
- Service objects: keep controller logic thin
- Secure credentials: store API keys safely
- Dynamic views: render JSON data from an API

## 🔹 Notes

No database is required for this project — all content comes from the Pexels API.

## 🔹 License

This project is for educational purposes as part of [The Odin Project](https://www.theodinproject.com/lessons/ruby-on-rails-pexels-api)
