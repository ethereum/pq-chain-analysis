---
id: avastarremix-344c145d-rotate-signer-before-migrating
format: 2
title: 'AvastarRemix: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signature check is switched off. If the owner switches it on, a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  name: AvastarRemix
  code: verified
  code_url: https://etherscan.io/address/0x344c145de1e00b3c8adc0dc3d56a9e0c82218815#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb1c9bd09e205312973b01d45d18d103434f83a8c'
value:
  usd: 374
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Rotate the signer with setSecret before switching the check on with setWhitelisted, and before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  file: contracts/Avastar.sol
  line: 179
  has: signer = ecrecover(hash, v, r, s);
  says: verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  file: contracts/Avastar.sol
  line: 181
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: flag-off
  call: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  fn: whitelisted()(bool)
  is: 'false'
  says: the whitelisted flag is false at the block, so mints skip any signature
  for:
  - evidence-1
  - evidence-3
  - justification
  - notes
  - what
- id: flag-check
  source: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  file: contracts/Avastar.sol
  lines: [132, 148]
  has: if (!whitelisted) {
  says: both signature paths return true while the flag is off
  for:
  - evidence-1
  - notes
  - what
- id: flag-setter
  source: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  file: contracts/Avastar.sol
  line: 221
  has: function setWhitelisted(bool _whitelisted) external onlyOwner {
  says: only the owner can switch the signature check on
  for:
  - action
  - evidence-2
  - notes
- id: setter
  source: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  file: contracts/Avastar.sol
  line: 217
  has: function setSecret
  says: setSecret changes the signer
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  fn: secret()(address)
  is: '0xcf8d9a3ac1d8c22a7a26cea1d5fa24de8661fc66'
  says: the signer it keeps in storage is 0xcf8d9a3ac1d8c22a7a26cea1d5fa24de8661fc66 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xcf8d9a3ac1d8c22a7a26cea1d5fa24de8661fc66'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: open-on
  call: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  fn: open()(bool)
  is: 'true'
  says: minting itself is open at the block
  for:
  - evidence-3
  - notes
- id: owner-role
  call: '0x344c145de1e00b3c8adc0dc3d56a9e0c82218815'
  fn: owner()(address)
  is: '0xb1c9bd09e205312973b01d45d18d103434f83a8c'
  says: the owner is 0xb1c9bd09e205312973b01d45d18d103434f83a8c at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xb1c9bd09e205312973b01d45d18d103434f83a8c'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - notes
- id: owner-nonce
  nonce: '0xb1c9bd09e205312973b01d45d18d103434f83a8c'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: the whitelisted flag is false so both signature paths return true, and only the owner can switch the check on and rotate the signer."
  claims: "9329883bf223482da01da6be69d9a234aa7e442e92bcaf8bd4c1f0ebcb18db24"
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: the whitelisted flag is off so mints skip signatures today, the owner can switch the check on, and the signer and owner accounts hold no code at the block."
  claims: "324c3c2e3a03352aee0151e30907a1d57633a6d6650a172f4cfd9d4c69a75674"
related: []
---

## What happens

Minting is open and runs no signature check: the whitelisted flag is false, so both signature paths return true. The owner can switch the check on with setWhitelisted; then mints need the stored signer's ECDSA signature, which fails if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [verifyWhitelisting](https://etherscan.io/address/0x344c145de1e00b3c8adc0dc3d56a9e0c82218815#code) returns true without any signature while the whitelisted flag is off, and [verifyHashSignature](https://etherscan.io/address/0x344c145de1e00b3c8adc0dc3d56a9e0c82218815#code) recovers with ECDSA against the stored signer when it is on.
- [setWhitelisted](https://etherscan.io/address/0x344c145de1e00b3c8adc0dc3d56a9e0c82218815#code) switches the check on and [setSecret](https://etherscan.io/address/0x344c145de1e00b3c8adc0dc3d56a9e0c82218815#code) replaces the signer; only the owner can call them.
- The flag is off and minting is open at the block; the owner is [0xb1c9…3a8c](https://etherscan.io/address/0xb1c9bd09e205312973b01d45d18d103434f83a8c), an account without code.

## Reviewer notes

### Mechanism

verifyHashSignature (contracts/Avastar.sol, line 147) recovers a signer on line 179 and tests it on line 181 against the signer it keeps in storage (secret() returns 0xcf8d9a3ac1d8c22a7a26cea1d5fa24de8661fc66). Neither isValidSignature selector is in the code, so that account is never asked. setSecret (line 217) writes it. mint (line 57) calls verifyWhitelisting (line 62), which returns true at line 133 while whitelisted is false, as does verifyHashSignature at line 149; the flag is false at the block, so no mint reads a signature. setWhitelisted (line 221) switches the check on; then every mint needs the signer's signature. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant behind the whitelisted flag: it is false at the block, so verifyWhitelisting and verifyHashSignature return true before any recovery (lines 132 and 148). The owner, an account without code that has sent transactions, can switch the check on with setWhitelisted (line 221, onlyOwner) and rotate the signer with setSecret (line 217). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the switched-off check and the owner's way to switch it on; migration notice and rating stand.
