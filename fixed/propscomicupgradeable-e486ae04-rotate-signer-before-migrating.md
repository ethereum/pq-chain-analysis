---
id: propscomicupgradeable-e486ae04-rotate-signer-before-migrating
format: 2
title: PropsComic fuse vouchers wait on a verifier an admin can set
status: confirmed
severity: INFORMATIONAL
justification: No verifier is set, so every fuse is refused; an admin can set one, and that key must rotate before
  it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe486ae04548abd2e514a750eceef09dc5096dc53'
  name: PropsComicUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xc86d45d130cd16d08664941ce4166f3d716a3d05#code
  proxy_of: '0xc86d45d130cd16d08664941ce4166f3d716a3d05'
  copies: 1
  admin: '0x5c144e0518c5bfa5e4851ada7d4c7334e850e0f0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set the verifier with setSignatureVerifier, and replace it before that key's account takes real code.
evidence_level: source
checks:
- id: code-here
  code: '0xe486ae04548abd2e514a750eceef09dc5096dc53'
  is: contract
  bytes: 45
  says: the address runs a 45-byte minimal proxy that delegate-calls the implementation 0xc86d45d1
  for:
  - notes
- id: verifier
  call: '0xe486ae04548abd2e514a750eceef09dc5096dc53'
  fn: signatureVerifier()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signature verifier is set at the block
  for:
  - justification
  - what
- id: owner
  call: '0xe486ae04548abd2e514a750eceef09dc5096dc53'
  fn: owner()(address)
  is: '0x5c144e0518C5bFA5E4851adA7d4c7334E850E0f0'
  says: the owner that can set the verifier is a live account
  for:
  - evidence-2
- id: recover
  source: '0xc86d45d130cd16d08664941ce4166f3d716a3d05'
  file: contracts/modules/PropsComicUpgradeable.sol
  line: 279
  has: ECDSAUpgradeable.recover(
  says: the voucher signer is recovered with the ECDSA library
  for:
  - evidence-1
  - what
- id: compare
  source: '0xc86d45d130cd16d08664941ce4166f3d716a3d05'
  file: contracts/modules/PropsComicUpgradeable.sol
  line: 288
  has: ) == signatureVerifier,
  says: the recovered address must equal the stored verifier
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc86d45d130cd16d08664941ce4166f3d716a3d05'
  file: contracts/modules/PropsComicUpgradeable.sol
  line: 413
  has: function setSignatureVerifier(address _address)
  says: a contract admin sets the verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  source: '0xc86d45d130cd16d08664941ce4166f3d716a3d05'
  file: contracts/modules/PropsComicUpgradeable.sol
  line: 415
  has: minRole(CONTRACT_ADMIN_ROLE)
  says: the setter is open to a contract admin role
  for:
  - action
  - what
- id: supply
  call: '0xe486ae04548abd2e514a750eceef09dc5096dc53'
  fn: totalSupply()(uint256)
  is: '1894'
  says: the proxy has minted 1,894 tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e486ae04, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The PropsComic clone 0xe486ae04 runs 0xc86d45d1''s code: fuse (PropsComicUpgradeable.sol lines
    273-305) recovers the voucher signer with ECDSAUpgradeable.recover (line 279) and requires it to equal the stored
    signatureVerifier (line 288), which setSignatureVerifier (lines 413-418, minRole(CONTRACT_ADMIN_ROLE)) sets.
    PQ-17, INFORMATIONAL: no verifier is set at the block, so every fuse is refused until one is set; a verifier
    set later that takes real code must be replaced before it migrates. The refuter agreed on the mechanism, the
    unset verifier and the live owner (0x5c144e…e0f0).'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fuse recovers with ECDSA and requires the stored verifier (PropsComicUpgradeable.sol:279,288), which setSignatureVerifier sets; the verifier is unset at the block, as the card states."
  claims: "aa7d3b0a8cd9271114769c4006ead917be6f50f4bc1f7c7508adfe859edcb048"
related: []
---

## What happens

PropsComic checks a fuse voucher against a stored verifier an admin can set. The voucher signer is recovered with ECDSA and must equal that stored address. No verifier is set at the block, so every fuse is refused; a verifier set later that takes real code must be replaced before it migrates.

## Evidence

- [fuse](https://etherscan.io/address/0xe486ae04548abd2e514a750eceef09dc5096dc53#code) recovers the voucher signer and requires it to equal the stored verifier.
- [setSignatureVerifier](https://etherscan.io/address/0xe486ae04548abd2e514a750eceef09dc5096dc53#code) sets the verifier for a contract admin; the owner at the block is a live account.

## Reviewer notes

### Mechanism

fuse (contracts/modules/PropsComicUpgradeable.sol lines 273-305) recovers the signer from the caller and token ids with ECDSAUpgradeable.recover (line 279) and requires it to equal signatureVerifier (line 288); the library reverts when the signature does not recover. signatureVerifier is stored at line 70 and set by setSignatureVerifier (lines 413-418, minRole(CONTRACT_ADMIN_ROLE)). The verifier is the zero address at this proxy at the block, and the owner is 0x5c144e0518C5bFA5E4851adA7d4c7334E850E0f0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ECDSAUpgradeable.recover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the recovered address is compared with the stored verifier and the verifier account is never asked.
- Ruled out: A verifier no function replaces: setSignatureVerifier sets it for a CONTRACT_ADMIN_ROLE holder.
- Ruled out: A path closed for good: the verifier is unset at the block, and an admin can set one, so the notice stands with that state stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
