# Strudel Soundbanks

Custom sample packs for [Strudel](https://strudel.cc), the browser-based live coding environment.

## Structure

```
samples/
  kick/
    kick1.wav
    kick2.wav
  snare/
    snare1.wav
  ...
strudel.json
```

Each subdirectory becomes a sound name in Strudel. Files within are indexed alphabetically (0, 1, 2...).

## Setup

### 1. Normalize file/folder names

Sample folders and files need URL-friendly names (no spaces, special characters).

```bash
chmod +x scripts/normalize-names.sh
./scripts/normalize-names.sh "Praizewa Tomo Drumkit"
```

This will:
- Remove `++ ` prefixes from folder names
- Replace spaces with underscores
- Convert to lowercase
- Remove special characters

### 2. Generate strudel.json

Uses the official `@strudel/sampler` package:

```bash
chmod +x scripts/generate-strudel-json.sh
./scripts/generate-strudel-json.sh samples
```

Or run directly:

```bash
cd samples
npx @strudel/sampler
```

## Usage in Strudel

### GitHub Pages (recommended)

1. Push this repo to GitHub
2. Enable GitHub Pages in repo settings
3. Load in Strudel:

```javascript
samples('github:YOUR_USERNAME/StrudelSoundbanks/samples')
```

### Direct URL

If hosting elsewhere:

```javascript
samples('https://your-domain.com/path/to/samples/')
```

### Local development

Run the sampler's built-in server:

```bash
cd samples
npx @strudel/sampler
```

Then in Strudel:

```javascript
samples('http://localhost:5432/')
```

## Playing samples

```javascript
// Load the samples
samples('github:YOUR_USERNAME/StrudelSoundbanks/samples')

// Play a sound
s("kick snare kick snare")

// Select variants with :n
s("kick:0 kick:1 kick:2")

// Or use n()
s("snare*4").n("0 1 2 3")
```

## Sample categories

After normalization, the Praizewa Tomo Drumkit contains:

- `bass` - Bass sounds
- `chants` - Vocal chants
- `clap` - Clap sounds
- `cymbals` - Cymbal sounds
- `fx` - Sound effects
- `kicks` - Kick drums
- `loops` - Loops
- `perc` - Percussion
- `presets` - Presets
- `snare` - Snare drums

## License

Samples may have their own licensing. Check with the original creator.
