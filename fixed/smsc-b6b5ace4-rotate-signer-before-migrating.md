---
id: smsc-b6b5ace4-rotate-signer-before-migrating
format: 2
title: Whitelisted mints stop if the SMSC signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A whitelisted mint needs the stored signer's ECDSA signature; the owner can replace that key before
  it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876'
  name: SMSC
  code: verified
  code_url: https://etherscan.io/address/0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01849b5fbef29d3ba70e1a68a40faaa11540d18a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876'
  file: SMSC.sol
  line: 891
  has: return hash.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876'
  file: SMSC.sol
  lines:
  - 895
  - 896
  has: require(getRecoverAddress(signature) == signer, "Not Whitelisted");
  says: the whitelisted mint requires the recovery to equal the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876'
  file: SMSC.sol
  lines:
  - 878
  - 880
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-set
  source: '0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876'
  file: SMSC.sol
  line: 876
  has: address signer;
  says: the signer is one address kept in storage
  for:
  - justification
- id: owner
  call: '0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876'
  fn: owner()(address)
  is: '0x01849b5fbef29d3ba70e1a68a40faaa11540d18a'
  says: the owner that can rotate the signer
  for:
  - action
- id: presale-closed
  call: '0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876'
  fn: presaleOpen()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: start-presale
  source: '0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876'
  file: SMSC.sol
  lines:
  - 1062
  - 1064
  has: function startPresale() external onlyOwner {
  says: the owner can reopen the presale
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6b5ace4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the whitelisted mint is dormant, not live; presaleOpen() is false at block 26,438,999
    and mintPresale reverts ''Presale is not open'' (SMSC.sol:1112) for everyone today, and a live owner can reopen
    it with startPresale (SMSC.sol:1062-1064), so the card must say the path is dormant and that a new signer alone
    does not restore mints. (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SMSC''s whitelisted mint requires getRecoverAddress(signature) == signer, a storage key that
    setSigner replaces under onlyOwner. PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL.
    Correction from the refuter: presaleOpen() is false at the block, so the path is dormant and the owner must
    also call startPresale; the card now says so and carries checks for the closed presale and the reopening function.
    The signer is a delegated account (EIP-7702), which EIP-8151 still recovers.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the whitelisted mint requires the recovered signer to equal the stored key, which setSigner replaces under a live owner; the card states the presale is closed"
  claims: "04f0b9a0712bc9623bed45bec3ada8e72a6a138ba59fe580727ee3113b098812"
related: []
---

## What happens

SMSC's whitelisted mint recovers the signature with ECDSA and requires the result to equal the stored signer. If that key takes real code the recovery returns nothing; the presale is closed at the block and the owner must reopen it and set a new signer.

## Evidence

- [SMSC.sol](https://etherscan.io/address/0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876#code) recovers the whitelist signature and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xb6b5ace4d80e65aa69e06dd2f99fe76c2177d876#code) lets the owner replace the key at any time.

## Reviewer notes

### Mechanism

SMSC.sol line 895-896 requires getRecoverAddress(signature) == signer, and getRecoverAddress (line 891) returns hash.recover(signature) from the contract's ECDSA library. signer is a storage address (line 876) replaced by setSigner under onlyOwner (lines 878-880).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check compares ECDSA recovery with the stored address and asks no signature check on it.
- Ruled out: no way to rotate: setSigner (lines 878-880) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the presale is closed at the block (presaleOpen false) and mintPresale reverts, but startPresale lets the owner reopen it, so the path is dormant.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signer is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
