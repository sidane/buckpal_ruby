# BuckPal Ruby (Hexagonal Architecture)

This repository is a small ports-and-adapters (hexagonal) Ruby application centered around moving funds between accounts via a CLI adapter. The core domain consists of an `Account` aggregate, immutable `Activity` value objects, and a `SendMoneyService` that orchestrates withdrawals and deposits through a persistence adapter.

## RSpec Test Setup

RSpec is the only development dependency and is declared in the `Gemfile`:

```ruby
source "https://rubygems.org"

gem "rspec", "~> 3.13"
```

### 1. Install dependencies

```bash
bundle install
```

> This generates a `Gemfile.lock` the first time you run it. Commit that file to keep teams on the same versions.

### 2. Run the test suite

```bash
bundle exec rspec
```

RSpec is configured via:

- `.rspec` – ensures the `spec_helper` is required automatically and enables the documentation formatter.
- `spec/spec_helper.rb` – loads Bundler, adjusts `$LOAD_PATH` so specs can `require` application files without long relative paths, and is the place to add shared helpers or configuration.

### 3. Adding specs

1. Create files under the `spec/` tree mirroring the app namespace, e.g. `spec/application/domain/model/account_spec.rb`.
2. Require `spec_helper` at the top of each spec file.
3. Mirror adapters/ports/services with PORO test doubles or helper classes. A minimal in-memory repository (see `spec/application/domain/service/send_money_service_spec.rb`) is often enough to isolate domain logic.
4. Keep any shared builders or custom matchers under `spec/support/**/*.rb`; they are automatically required by `spec_helper`.

### 4. CLI quick test

To exercise the CLI outside of RSpec you can run (after `bundle exec irb` or a small runner) :

```ruby
SendMoneyCommand.call(source_account_id: 1, target_account_id: 2, amount: 100)
```

This uses the in-memory `AccountPersistenceAdapter` to adjust balances.

## Project structure (abridged)

```
adapter/
  in/cli/send_money_command.rb
  out/persistence/account_persistence_adapter.rb
application/
  domain/
    model/account.rb, activity.rb
    service/send_money_service.rb
  port/in/send_money_data.rb
spec/
  spec_helper.rb
  application/domain/service/send_money_service_spec.rb
```

Feel free to expand this test setup with factories, additional helpers, and CI steps as the domain grows.
