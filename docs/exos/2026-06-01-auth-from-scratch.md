---
created: 2026-06-01
session: Lundi 1er juin 2026 — slot soir (sem 23, Phase 1)
concept: Authentication from scratch (has_secure_password)
sources:
  - Odin Project chap. 22 (lu ce matin)
  - Note Obsidian : sessions-cookies-authentication.md
estimated_time: 30-45 min
---

# Exo — Auth from scratch avec `has_secure_password`

## En une phrase

Coder le pattern d'auth Rails sans Devise, dans le sandbox, pour comprendre **ce que Devise fait à ta place** dans Nine to Fine.

## Pré-requis

Tu dois être positionné dans **`~/code/sandbox/rails/`** (PAS `~/code/sandbox/`).

```bash
cd ~/code/sandbox/rails
pwd                    # doit afficher /Users/chriscroc/code/sandbox/rails
ls Gemfile             # doit afficher : Gemfile (le fichier existe)
```

---

## Checklist (à cocher au fur et à mesure)

- [ ] **Étape 1** — Activer la gem `bcrypt`
- [ ] **Étape 2** — Créer le modèle `AuthExoUser` (migration + model)
- [ ] **Étape 3** — Ajouter les routes
- [ ] **Étape 4** — Créer le controller `AuthExoSessionsController`
- [ ] **Étape 5** — Créer la vue de login
- [ ] **Étape 6** — Ajouter `current_user` + `require_login` dans `ApplicationController`
- [ ] **Étape 7** — Créer une page protégée pour tester
- [ ] **Étape 8** — Tester le flow complet
- [ ] **Étape 9** — Commit + push

---

## Étape 1 — Activer la gem `bcrypt`

**Pourquoi** : `has_secure_password` a besoin de `bcrypt` pour hasher les mots de passe. La gem est dans le Gemfile mais commentée par défaut.

**Action** :
1. Ouvre `Gemfile`.
2. Trouve la ligne ~23 : `# gem "bcrypt", "~> 3.1.7"`.
3. **Décommente** cette ligne (enlève le `#`).
4. Lance :
   ```bash
   bundle install
   ```
5. Vérifie que `bcrypt` est bien installé :
   ```bash
   bundle list | grep bcrypt
   ```

---

## Étape 2 — Modèle `AuthExoUser`

**Pourquoi** : on crée un **nouveau** modèle `AuthExoUser` (avec préfixe `auth_exo_`) pour ne pas toucher au `User` existant du sandbox qui sert à d'autres exos.

**Action** :

```bash
bin/rails g model AuthExoUser email:string password_digest:string
```

Cette commande crée :
- `app/models/auth_exo_user.rb`
- `db/migrate/YYYYMMDDHHMMSS_create_auth_exo_users.rb`
- `test/models/auth_exo_user_test.rb`

**Ouvre la migration** créée et **modifie-la** pour que `email` et `password_digest` ne puissent pas être NULL, et que `email` soit unique :

```ruby
class CreateAuthExoUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :auth_exo_users do |t|
      t.string :email, null: false
      t.string :password_digest, null: false

      t.timestamps
    end

    add_index :auth_exo_users, :email, unique: true
  end
end
```

Puis migre :
```bash
bin/rails db:migrate
```

**Ouvre `app/models/auth_exo_user.rb`** et complète :

```ruby
class AuthExoUser < ApplicationRecord
  has_secure_password

  validates :email,
            presence: true,
            uniqueness: { case_sensitive: false },
            format: { with: URI::MailTo::EMAIL_REGEXP }
end
```

**Vérifie en console** :
```bash
bin/rails console
```
```ruby
u = AuthExoUser.create!(email: "test@test.com", password: "azerty123", password_confirmation: "azerty123")
u.authenticate("azerty123")    # doit retourner le user
u.authenticate("wrong")        # doit retourner false
exit
```

---

## Étape 3 — Routes

**Pourquoi** : on a besoin d'URLs pour le formulaire de login, la soumission, et le logout. On préfixe avec `/auth_exo/` pour isoler.

**Action** : ouvre `config/routes.rb` et ajoute (dans le bloc `Rails.application.routes.draw do`) :

```ruby
get  "/auth_exo/login",  to: "auth_exo_sessions#new",    as: :auth_exo_login
post "/auth_exo/login",  to: "auth_exo_sessions#create"
delete "/auth_exo/logout", to: "auth_exo_sessions#destroy", as: :auth_exo_logout

get  "/auth_exo/secret", to: "auth_exo_pages#secret",     as: :auth_exo_secret
```

Vérifie avec :
```bash
bin/rails routes -g auth_exo
```

Tu dois voir 4 routes : `auth_exo_login_path`, `auth_exo_logout_path`, `auth_exo_secret_path`.

---

## Étape 4 — Controller `AuthExoSessionsController`

**Action** : crée le fichier `app/controllers/auth_exo_sessions_controller.rb` avec ce contenu (à compléter aux 3 endroits indiqués `# À TOI` ) :

```ruby
class AuthExoSessionsController < ApplicationController
  skip_before_action :require_login, only: %i[new create]

  def new
    # Rien à faire ici, juste afficher la vue
  end

  def create
    user = AuthExoUser.find_by(email: params[:email]&.downcase)

    if user && user.authenticate(params[:password])
      session[:auth_exo_user_id] = user.id
      redirect_to auth_exo_secret_path, notice: "Logged in successfully"
    else
      flash.now[:alert] = "Invalid email or password"
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    session[:auth_exo_user_id] = nil
    redirect_to auth_exo_login_path, status: :see_other, notice: "Logged out"
  end
end
```

---

## Étape 5 — Vue de login

**Action** : crée le dossier `app/views/auth_exo_sessions/` et un fichier `new.html.erb` dedans :

```bash
mkdir -p app/views/auth_exo_sessions
```

Puis crée `app/views/auth_exo_sessions/new.html.erb` :

```erb
<h1>Log in</h1>

<% if flash[:alert] %>
  <p style="color: red;"><%= flash[:alert] %></p>
<% end %>

<%= form_with url: auth_exo_login_path, method: :post, local: false do |f| %>
  <div>
    <%= f.label :email %>
    <%= f.email_field :email, required: true %>
  </div>

  <div>
    <%= f.label :password %>
    <%= f.password_field :password, required: true %>
  </div>

  <%= f.submit "Log in" %>
<% end %>
```

**Note** : pas de polish Tailwind volontairement. On est sur la logique, pas le visuel.

---

## Étape 6 — `current_user` + `require_login` dans `ApplicationController`

**Action** : ouvre `app/controllers/application_controller.rb`. Tu dois avoir quelque chose comme :

```ruby
class ApplicationController < ActionController::Base
  # ... contenu existant ...
end
```

Ajoute à l'intérieur :

```ruby
class ApplicationController < ActionController::Base
  before_action :require_login

  helper_method :current_user

  private

  def current_user
    @current_user ||= AuthExoUser.find_by(id: session[:auth_exo_user_id])
  end

  def require_login
    redirect_to auth_exo_login_path, alert: "Please log in" unless current_user
  end
end
```

⚠️ **Attention** : si l'`ApplicationController` du sandbox a déjà du contenu (méthodes existantes, autres `before_action`), tu **ajoutes** ces lignes sans virer ce qui est là. Le `before_action :require_login` sera **global** = toutes les pages du sandbox vont demander un login. C'est acceptable parce que sandbox = isolé, mais sache-le.

---

## Étape 7 — Page protégée pour tester

**Action** : crée le controller `app/controllers/auth_exo_pages_controller.rb` :

```ruby
class AuthExoPagesController < ApplicationController
  def secret
  end
end
```

Et la vue `app/views/auth_exo_pages/secret.html.erb` :

```erb
<h1>Secret page</h1>
<p>Welcome, <%= current_user.email %>!</p>

<%= button_to "Log out", auth_exo_logout_path, method: :delete %>
```

---

## Étape 8 — Tester le flow complet

Lance le serveur :
```bash
bin/dev
```

Puis dans ton navigateur :

1. Va sur `http://localhost:3000/auth_exo/secret`
   → Tu dois être **redirigé vers `/auth_exo/login`** avec un flash "Please log in".

2. Sur la page de login, tape un mauvais email/password (ex : `wrong@test.com` / `wrong`)
   → Tu dois rester sur la page de login avec flash rouge "Invalid email or password".

3. Tape les bons identifiants : `test@test.com` / `azerty123` (ceux créés en console étape 2)
   → Tu dois être redirigé vers `/auth_exo/secret` et voir "Welcome, test@test.com!".

4. Clique sur "Log out"
   → Tu dois être redirigé vers `/auth_exo/login` avec flash "Logged out".

5. Re-tape `http://localhost:3000/auth_exo/secret` directement
   → Tu dois être **à nouveau** redirigé vers `/auth_exo/login` (session vidée).

Si les 5 étapes passent → exo réussi.

---

## Étape 9 — Commit + push

```bash
git add -A
git status                    # vérifier les fichiers ajoutés
git commit -m "exo(auth-from-scratch): bootstrap has_secure_password session flow"
git push
```

---

## Concepts à graver (à lire après l'exo terminé)

Ce que tu viens de coder = ce que **Devise abstrait** dans Nine to Fine via le module `database_authenticatable`. Voici les points clés :

1. **Un mot de passe est *hashé*, pas chiffré**. `password_digest` = sortie bcrypt one-way, jamais réversible. La méthode `.authenticate(plain)` re-hashe `plain` avec le **salt** stocké dans le digest, et compare en temps constant.

2. **`has_secure_password` ajoute 2 attributs virtuels** : `password` et `password_confirmation`. Ils n'existent que **en mémoire** (pas en DB). Seul `password_digest` est persisté.

3. **`session[:auth_exo_user_id] = user.id`** part au navigateur déjà **chiffré et signé** (cookie store Rails 5.2+ utilise `cookies.encrypted` par défaut). Donc personne ne peut lire ni modifier la valeur côté client.

4. **`User.find_by(id: ...)` vs `User.find(...)`** dans `current_user` : `find_by` renvoie `nil` si pas trouvé, `find` lève `ActiveRecord::RecordNotFound`. Tu veux `find_by` pour gérer le cas où le user a été supprimé en DB mais que la session a encore son ID (sinon crash 404 sur toute page).

5. **`status: :see_other` (303) sur destroy** : Turbo voit ce statut, fait un **GET** sur la redirect target au lieu de réémettre un DELETE. Sans ça, le logout boucle ou plante.

6. **`status: :unprocessable_content` (422) sur render après échec form** : Turbo voit ce statut, remplace le DOM avec la vue rendue. Sans ça, Turbo refuse de re-render le form après un POST 200.

7. **`skip_before_action :require_login`** sur `new` et `create` : sinon **boucle infinie** (tu ne peux pas afficher la page de login car... il faut être loggé pour y accéder).

---

## Quand tu as fini

Reviens dans la session Claude app. Je te poserai **2 questions courtes** strictement issues de ce que tu as codé (pas un quiz scolaire — questions style entretien). Puis je rédige la note Obsidian de cet exo.
