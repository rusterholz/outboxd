# Development

Working on outboxd itself. (Docs for *using* outboxd will live alongside this file as the gem grows.)

## Setup

```bash
bin/setup   # bundle install + appraisal gemfile installs
```

Ruby 3.3.9 for development (`.tool-versions` / `.ruby-version`); the gem supports Ruby >= 3.2.

## Testing

```bash
bundle exec rspec                # current-lockfile run
bundle exec appraisal rspec      # full ActiveRecord matrix (6.1 through 8.1)
```

The Appraisals file generates one gemfile per supported ActiveRecord minor. The oldest appraised leg and the gemspec's `activerecord` floor must move together.

## Linting

```bash
bundle exec rubocop
```

Run it (and fix offenses) after any change to Ruby files. `rubocop -a` is safe to apply blind; review before using `-A`.

## Lockfile platforms

After touching `Gemfile`, `Appraisals`, or the gemspec:

```bash
bundle exec rake gemfile:platforms
```

This re-locks every gemfile with the ruby, darwin, and linux platform variants (they can silently drop during bundle operations). Re-run RuboCop afterward — regenerated appraisal gemfiles may need their magic comments restored.

## CI

GitHub Actions (`.github/workflows/ci.yml`): a lint job (RuboCop) plus a test matrix of Ruby 3.2/3.3/3.4, each running the full Appraisal suite. A `final-results` gate job summarizes for branch protection.

## Release

1. Bump `lib/outboxd/version.rb` and update `CHANGELOG.md`.
2. Run `bundle exec rake gemfile:platforms`, full RuboCop, and the full Appraisal suite.
3. Build with `bundle exec rake build` (outputs to `pkg/`, which is gitignored — do not use raw `gem build`), and inspect the packaged file list.
4. `gem push pkg/outboxd-X.Y.Z.gem`; tag the release (`git tag vX.Y.Z && git push --tags`).
