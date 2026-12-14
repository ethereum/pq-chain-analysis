---
id: ondoportfolio-8872c35c-rotate-signer-before-migrating
format: 2
title: Swaps stop if Ondo's coin-list signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Every swap carries a signature that must recover to the stored coin-list address; the owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8872c35c53005f5e9bc6515bfadf8834f81414d3'
  name: OndoPortfolio
  code: verified
  code_url: https://etherscan.io/address/0x8872c35c53005f5e9bc6515bfadf8834f81414d3#code
  copies: 1
  admin: '0xd0f2390b9ccd0a9f6160e4ab584a4fb51f76bf13'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the coin-list signer with setCoinListAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8872c35c53005f5e9bc6515bfadf8834f81414d3'
  file: src/ondo/OndoBase.sol
  line: 187
  has: require(ECDSA.recoverCalldata(digest, sig) == coinList, Unauthorized());
  says: the recovered address must equal the stored coin-list address
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x8872c35c53005f5e9bc6515bfadf8834f81414d3'
  file: src/ondo/OndoBase.sol
  lines:
  - 74
  - 92
  has: function swap(
  says: swap is the entry point that passes the coin-list signature to verify
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8872c35c53005f5e9bc6515bfadf8834f81414d3'
  file: src/ondo/OndoBase.sol
  lines:
  - 138
  - 142
  has: function setCoinListAddress(address addr) external onlyOwner returns (bool) {
  says: the owner replaces the coin-list address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: coinlist-now
  call: '0x8872c35c53005f5e9bc6515bfadf8834f81414d3'
  fn: coinList()(address)
  is: '0x07dda92f3e581073c17bd310880c2e36bb7f5372'
  says: the coin-list address set at the block
  for:
  - evidence-2
- id: owner
  call: '0x8872c35c53005f5e9bc6515bfadf8834f81414d3'
  fn: owner()(address)
  is: '0xd0f2390b9ccd0a9f6160e4ab584a4fb51f76bf13'
  says: the owner that can rotate the coin-list key
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8872c35c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OndoPortfolio verifies every swap with a coin-list signature: verify requires ECDSA.recoverCalldata(digest,
    sig) == coinList, and setCoinListAddress replaces that key under onlyOwner. PQ-17 migration notice, severity
    moved from the study''s LOW to INFORMATIONAL. The refuter agreed: the coin-list address is a code-less account
    at the block, the owner is live, the swap path is open (a real swap succeeded) and no ERC-1271 path exists.
    No corrections.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires the swap signature to recover to the stored coinList and setCoinListAddress rotates it under a live owner; the coin-list account has no code at the block"
  claims: "3f2aa806aba3f3f80a83696e7f04f636d6c90c7be3e1a16828a8a695890566a4"
related: []
---

## What happens

OndoPortfolio verifies every swap request against a coin-list signature: it recovers the signer with ECDSA and requires the stored coinList address. If that key's account takes real code the recovery returns nothing and swaps are refused until the owner sets a new coin-list address.

## Evidence

- [swap](https://etherscan.io/address/0x8872c35c53005f5e9bc6515bfadf8834f81414d3#code) verifies each request with a signature that must recover to the stored coin-list address.
- [setCoinListAddress](https://etherscan.io/address/0x8872c35c53005f5e9bc6515bfadf8834f81414d3#code) lets the owner replace the key; at the block the coin-list address is 0x07dd…5372.

## Reviewer notes

### Mechanism

swap (OndoBase.sol line 74) calls verify with a VerifyRequest built from the quote and the caller (lines 85-110 and 110-135 for the two sides). verify (line 169) hashes the request and requires ECDSA.recoverCalldata(digest, sig) == coinList (line 187). coinList is a public storage address (line 28) set in the constructor (line 44) and replaced by setCoinListAddress under onlyOwner (lines 138-142).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify compares ECDSA.recoverCalldata's answer with the stored address and asks no signature check on that address.
- Ruled out: no way to rotate: setCoinListAddress (lines 138-142) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: swap has no pause on this check, and the contract is active.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the coin-list address is a plain account at the block, so nothing breaks before a migration.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
