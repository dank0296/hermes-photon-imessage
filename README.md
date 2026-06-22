# Hermes Photon iMessage Bridge

Connect [Hermes Agent](https://github.com/nousresearch/hermes-agent) to iMessage — no Mac, no BlueBubbles, no jailbreak required.

Uses [Photon Spectrum](https://photon.codes) cloud relay to bridge iMessages directly to your Hermes instance. Text your Hermes agent from your iPhone and get AI responses back in seconds.

## How it works

```
iPhone → Photon Cloud Relay → Spectrum SDK → Fusor WebSocket → hermes chat → Reply back via iMessage
```

## Quick Start

### Prerequisites
- [Photon account](https://dashboard.photon.dev) with an iMessage-linked phone number
- Node.js 18+ and npm
- [Hermes Agent](https://github.com/nousresearch/hermes-agent) installed and on PATH

### One-command setup

```bash
bash <(curl -s https://raw.githubusercontent.com/dank0296/hermes-photon-imessage/main/setup.sh)
```

### Manual setup

```bash
# 1. Scaffold with official Spectrum CLI
npx create-spectrum-project@latest photon-imessage-bridge \
  --providers imessage --pm npm -y --no-git

cd photon-imessage-bridge
npm install dotenv

# 2. Add your Photon credentials
cat > .env <<EOF
PROJECT_ID=your-project-id
PROJECT_SECRET=$PROJECT_SECRET

# 3. Replace src/index.ts with the bridge code
curl -o src/index.ts https://raw.githubusercontent.com/dank0296/hermes-photon-imessage/main/src/bridge.ts

# 4. Start
npm start
```

Send an iMessage to your linked number. Hermes replies within seconds.

## Separate phone numbers for multiple machines

Want one bridge on your VPS and another on your laptop? Create **separate Photon projects** with different phone numbers — Photon's shared token mode limits one concurrent connection per project.

## Troubleshooting

**Bridge starts then immediately stops** — Your phone number isn't linked in the Photon dashboard. Go to [dashboard.photon.dev](https://dashboard.photon.dev) → your project → iMessage → link your iPhone number.

**Bridge hangs with no output** — Check your `.env` credentials. Test with:
```bash
node -e "require('dotenv').config(); import('@spectrum-ts/core').then(c => c.cloud.issueImessageTokens(process.env.PROJECT_ID, process.env.PROJECT_SECRET).then(t => console.log('OK:', t.type)).catch(e => console.error('FAIL:', e.message)))"
```

**RESOURCE_EXHAUSTED / concurrency limit** — You have two bridges running on the same project. Create a new project for the second machine.

## Files

- `setup.sh` — One-command automated setup
- `src/bridge.ts` — The bridge code (Hermes integration)

## Support

If this was helpful, optional support is appreciated:

- Bitcoin (BTC): `bc1q3v2a2l7pgc764fk2wfdcmyddxsepm95z47fgkt`
- Ethereum (ETH): `0xEe8Cf82fBf92DF477792e7b065F73DcD1D2F9Ca5`
- Solana (SOL): `FgK8FktQfTTf32sdiizq9xaSZebSDXzLCHDTZ7Ej63J6`

## License

MIT — use it, share it, build on it.