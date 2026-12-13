---
id: nuggieslive-4130a63f-rotate-signer-before-migrating
format: 2
title: Signed mints stop if the stored signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4130a63f446795c5ff233d849ead05e537d4c118'
  name: NuggiesLive
  code: verified
  code_url: https://etherscan.io/address/0x4130a63f446795c5ff233d849ead05e537d4c118#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0a7dbfa001e7f710c01924f5fc56cacf5ce9a28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSystemAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4130a63f446795c5ff233d849ead05e537d4c118'
  file: contracts/NuggiesLive.sol
  line: 61
  has: return signedHash.recover(signature) == systemAddress;
  says: the signature is recovered with ECDSA and compared with the stored address
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x4130a63f446795c5ff233d849ead05e537d4c118'
  file: contracts/NuggiesLive.sol
  line: 47
  has: require(isValidSignature(msgHash, signature), "Invalid signature");
  says: mint requires the signature to be valid
  for:
  - evidence-1
  - what
- id: guards
  source: '0x4130a63f446795c5ff233d849ead05e537d4c118'
  file: contracts/NuggiesLive.sol
  lines:
  - 43
  - 45
  has: require(systemAddress != address(0)
  says: mint also requires an amount under 11, a set signer and an unclaimed id
  for:
  - notes
- id: setter
  source: '0x4130a63f446795c5ff233d849ead05e537d4c118'
  file: contracts/NuggiesLive.sol
  line: 34
  has: function setSystemAddress(address _systemAddress) public onlyOwner
  says: the owner can replace the stored signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x4130a63f446795c5ff233d849ead05e537d4c118'
  fn: owner()(address)
  is: '0xb0a7dbfa001e7f710c01924f5fc56cacf5ce9a28'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x4130a63f446795c5ff233d849ead05e537d4c118'
  slot: '0x5'
  is: '0x000000000000000000000000d5b0e34b65912098d95bc97b436a8be5a4dd8d9e'
  says: the stored signer address
  for:
  - what
- id: signer-code
  code: '0xd5b0e34b65912098d95bc97b436a8be5a4dd8d9e'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xd5b0e34b65912098d95bc97b436a8be5a4dd8d9e'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4130a63f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant state are stated from checks; refuter agreed,
    no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (NuggiesLive.sol:47,61) needs ECDSA recover == systemAddress (slot 5, no code, nonce 0); setSystemAddress onlyOwner (:34) replaces it; no pause, no other mint path."
  claims: "c1dd2ebee49d657b9edbb2c8be3f8044b0ac1edf39b3e0ccf407056e43cf0724"
related: []
---

## What happens

Minting needs a signature that recovers to one stored address. That address has no code and has sent no transaction. If it moves to real code, minting stops. The owner can replace it.

## Evidence

- [mint](https://etherscan.io/address/0x4130a63f446795c5ff233d849ead05e537d4c118#code) requires the signature to recover to the stored address.

## Reviewer notes

### Mechanism

mint requires a non-zero stored signer (guards) and a signature that recovers to it (mint, ecdsa); the stored address is read by signer; the owner-only setter replaces it (setter, owner); the signer has no code and no transactions (signer-code, signer-nonce).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the compare at ecdsa recovers with ECDSA only and has no other branch.
- Ruled out: a pause or sale flag on mint: the guards check shows only the amount limit, the signer being set and a per-caller claimed flag.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
