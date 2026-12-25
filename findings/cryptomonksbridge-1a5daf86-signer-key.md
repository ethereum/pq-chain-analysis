---
id: cryptomonksbridge-1a5daf86-signer-key
format: 2
title: "CryptoMonks bridge mints on its owner's ECDSA key"
status: confirmed
severity: LOW
justification: "A forged signature only serves a caller who gave up an old token; the owner can hand its role to another key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  name: "CryptoMonksBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Finish the migration, or check a post-quantum signature in a new bridge."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/CryptoMonksBridge.sol"
  line: 114
  has: "address signer = ecrecover(prefixedHashMessage, _v, _r, _s);"
  says: "claim recovers the signer of the prefixed hash with ecrecover"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/CryptoMonksBridge.sol"
  lines: [115, 116]
  has: "require(signer == admin, \"Invalid\");"
  says: "the recovered signer must equal the owner of the bridge"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  file: "@openzeppelin/contracts/access/Ownable.sol"
  lines: [61, 64]
  has: "function transferOwnership(address newOwner) public virtual onlyOwner {"
  says: "the owner can hand ownership, and so the signing key, to a new address"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  call: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  fn: "owner()(address)"
  is: "0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
  says: "the owner whose signature claims need"
  for:
  - evidence-2
  - justification
  - action
- id: "mint"
  source: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/CryptoMonksBridge.sol"
  line: 123
  has: "IMigration(Migrate_Contract).mintMachine(_sender, _tokenId);"
  says: "a valid claim mints the new token on the migration contract"
  for:
  - what
- id: "bridgelive"
  call: "0xa96fbef9ecbde887a0d6936a9dd364c359a9b62b"
  fn: "mintMachine(address,uint256)(uint256)"
  args: ["0x000000000000000000000000000000000000dEaD", 1]
  from: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  is: 1
  says: "CryptoMonksV2 still accepts a mint from this bridge at the block"
  for:
  - what
- id: "notbridge"
  call: "0xa96fbef9ecbde887a0d6936a9dd364c359a9b62b"
  fn: "mintMachine(address,uint256)(uint256)"
  args: ["0x000000000000000000000000000000000000dEaD", 1]
  from: "0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
  reverts_with: "Not Bridge"
  says: "CryptoMonksV2 refuses a mint from the owner directly"
  for:
  - notes
  - justification
- id: "migrated"
  call: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  fn: "totalMigrated()(uint32)"
  is: "1"
  says: "one claim has gone through the bridge"
  for:
  - notes
  - justification
- id: "migcontract"
  call: "0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43"
  fn: "Migrate_Contract()(address)"
  is: "0xa96fbef9ecbde887a0d6936a9dd364c359a9b62b"
  says: "the bridge mints on this migration contract"
  for:
  - notes
  - justification
- id: "ownercode"
  code: "0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
  is: "empty"
  says: "the owner is an account with no code at the block"
  for:
  - notes
  - justification
- id: "owner-live"
  nonce: "0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
  min: 682
  says: "the owner key has sent 682 transactions"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ecrecover to equal owner() and a deposited old token; CryptoMonksV2 still mints for the bridge; live key owner"
  claims: "4fad26df034b904ed179be364d7ec553f2ab722c3c2c78819a57e81f62683d53"
related:
- cryptomonksbridge-1a5daf86-rotate-signer-before-migrating
---

## What happens

This bridge gives a collector a CryptoMonksV2 token for an old one it deposited, when the owner's key has signed the claim with ECDSA. A quantum attacker who derives that key could pick the terms of its own claim, but must deposit a token first.

## Evidence

- [claim](https://etherscan.io/address/0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43#code) recovers the signer with ecrecover and requires it to equal owner().
- [Ownable](https://etherscan.io/address/0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43#code) lets the owner hand ownership to a new address.

## Reviewer notes

### Mechanism

claim (CryptoMonksBridge.sol, lines 106-120) requires that the caller deposited a token (idsAndSenders) and that _oldId was not migrated, recovers the signer of the prefixed hash with ecrecover (line 114) and requires it to equal owner() (lines 115-116). It then calls mintMachine on Migrate_Contract (CryptoMonksV2, 0xa96fbef9...). Rated LOW (exposure rubric): the signature only serves a caller's own deposit. The path is live at the block: CryptoMonksV2 still mints for this bridge and refuses the owner directly, and one claim has gone through. The owner whose key signs is a key account that has sent transactions.

### Checks

- eth_getCode at block 26,700,000: 4,401 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b
- Sourcify for 0x1a5daf86e27fe2e66088e138a9ca9e06500a3e43: verified, name CryptoMonksBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the claim guards, the migration contract and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator, and the signature serves only a caller's own deposit).