---
id: gem721mintv2-e33f3eca-rotate-signer-before-migrating
format: 2
title: Mint signer key must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe33f3eca30e821e458e25828deaad133003a471a'
  name: GEM721MintV2
  code: verified
  code_url: https://etherscan.io/address/0xe33f3eca30e821e458e25828deaad133003a471a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77b35947d508012589a91ca4c9d168824376cc7d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with updateSettings before the backend's signing account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe33f3eca30e821e458e25828deaad133003a471a'
  file: src/GEM721MintV2.sol
  line: 118
  has: if (s.signer != ECDSA.recover(digest, pd.signature)) revert InvalidSignature();
  says: each mint's signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: backend
  source: '0xe33f3eca30e821e458e25828deaad133003a471a'
  file: src/GEM721MintV2.sol
  line: 46
  has: The signature from the backend to validate
  says: the signature comes from the team's backend
  for:
  - action
  - what
- id: setter
  source: '0xe33f3eca30e821e458e25828deaad133003a471a'
  file: src/GEM721MintV2.sol
  lines:
  - 175
  - 177
  has: function updateSettings(Settings calldata newSettings) external onlyOwner {
  says: the owner replaces the whole settings, signer and supply included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0xe33f3eca30e821e458e25828deaad133003a471a'
  slot: '0x5'
  is: '0x00000000000000000000000021ca42511e2e828ee10b9ed331641318b88d3f93'
  says: the stored signer
  for:
  - what
- id: signercode
  code: '0x21ca42511e2e828ee10b9ed331641318b88d3f93'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0xe33f3eca30e821e458e25828deaad133003a471a'
  fn: owner()(address)
  is: '0x77b35947d508012589a91ca4c9d168824376cc7d'
  says: the owner that can call updateSettings
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x77b35947d508012589a91ca4c9d168824376cc7d'
  is: 1602
  says: the owner is a live account that has sent 1,602 transactions
  for:
  - evidence-2
  - justification
- id: minted
  call: '0xe33f3eca30e821e458e25828deaad133003a471a'
  fn: mintedSupply()(uint256)
  is: '500'
  says: 500 tokens minted
  for:
  - what
- id: supply
  storage: '0xe33f3eca30e821e458e25828deaad133003a471a'
  slot: '0xc'
  is: '0x00000000000000000000000000000000000000000000000000000000000001f4'
  says: the supply setting is 500, so the sale is sold out
  for:
  - what
- id: paused
  call: '0xe33f3eca30e821e458e25828deaad133003a471a'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e33f3eca, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gem721MintV2: each purchase needs an ECDSA signature recovered to one stored backend key, no
    ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if that key''s account
    takes real code, and the owner (live, nonce 1,602) can replace it with updateSettings. Sold out at the block
    (500 of 500) and not paused; the owner can raise the supply, so it is dormant, not closed. Project left empty.
    The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires ECDSA.recover to equal settings.signer (GEM721MintV2.sol:118, slot 5 read); onlyOwner updateSettings (175-177) replaces it; sold out 500/500 and unpaused as read"
  claims: "59b6106a59f4e36dfbffeca40a240418c4b9f104d715162c709771335503ae09"
related: []
---

## What happens

Each mint needs an ECDSA signature from one stored backend key. The sale is sold out (500 of 500) and not paused; the owner can raise the supply or replace the key. If that key's account takes real code, mints fail until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [purchase](https://etherscan.io/address/0xe33f3eca30e821e458e25828deaad133003a471a#code) compares the recovered signer with the stored key and reverts on a mismatch.
- [updateSettings](https://etherscan.io/address/0xe33f3eca30e821e458e25828deaad133003a471a#code) lets the owner, an account with 1,602 transactions, replace the signer and the supply.

## Reviewer notes

### Mechanism

purchase (GEM721MintV2.sol, lines 87-130) checks pause, supply, per-recipient allowance and price, then for each item hashes MintData(recipient, uri, nonce) with EIP-712 and requires ECDSA.recover(digest, signature) to equal settings.signer (line 118), else reverts InvalidSignature. The signer is settings.signer at storage slot 5 (0x21ca42511e2e828ee10b9ed331641318b88d3f93, no code, nonce 0); the source calls it the backend's key (line 46). updateSettings (lines 175-177, onlyOwner) replaces the whole Settings struct, signer and supply included. The owner 0x77b35947d508012589a91ca4c9d168824376cc7d is an account without code and 1,602 transactions. At the block mintedSupply is 500 and supply (slot 12) is 500, so the sale is sold out; the owner can reopen it by raising supply. paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: purchase uses ECDSA.recover only (line 118); no isValidSignature anywhere in the verified source.
- Ruled out: unused implementation: the address is not a proxy and holds its own initialized state (signer at slot 5, owner set, 500 minted).
- Ruled out: path closed for good: the sale is sold out, but the owner is a live account and updateSettings can raise the supply, so the signed path can reopen.
- Ruled out: a rechecked signature: a buyer's signature is used once at purchase, when payment is made in the same call; an unused one costs the buyer nothing, so this is a notice.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA.recover through the ecrecover builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
