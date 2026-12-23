---
id: mysterynft-92ec3bc5-rotate-signer-before-migrating
format: 2
title: 'MysteryNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92ec3bc583145bdf299db38eefcc08f9432d8064'
  name: MysteryNFT
  code: verified
  code_url: https://etherscan.io/address/0x92ec3bc583145bdf299db38eefcc08f9432d8064#code
  copies: 1
  upgradeable: 'no'
  admin: '0x372f53ef4f602b22a7a6eeac10bbd8f538832f42'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92ec3bc583145bdf299db38eefcc08f9432d8064'
  file: contracts/MysteryNFT.sol
  line: 174
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92ec3bc583145bdf299db38eefcc08f9432d8064'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x92ec3bc583145bdf299db38eefcc08f9432d8064'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x92ec3bc583145bdf299db38eefcc08f9432d8064'
  file: contracts/MysteryNFT.sol
  line: 175
  has: require(signer == signerAddress, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x92ec3bc583145bdf299db38eefcc08f9432d8064'
  file: contracts/MysteryNFT.sol
  line: 69
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x92ec3bc583145bdf299db38eefcc08f9432d8064'
  fn: signerAddress()(address)
  is: '0x514adb8bb8e529904a1e30c9a3c5f44b826fd040'
  says: The signer it keeps in storage is 0x514adb8bb8e529904a1e30c9a3c5f44b826fd040 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x514adb8bb8e529904a1e30c9a3c5f44b826fd040'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkSignature (MysteryNFT.sol:174-175) needs the stored signer and has no 1271 path; signer 0x514a\u2026 has no code; owner (live EOA) can rotate via updateSignerAddress, signerLocked false"
  claims: "e93f293082902b5d2454d36a3d32fafc8adb8b985ae5877a080e763e5765f93f"
related: []
---

## What happens

MysteryNFT checks an ECDSA signature in checkSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignerAddress changes the signer.

## Evidence

- [checkSignature](https://etherscan.io/address/0x92ec3bc583145bdf299db38eefcc08f9432d8064#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress](https://etherscan.io/address/0x92ec3bc583145bdf299db38eefcc08f9432d8064#code) changes the signer; only the owner can call it.
- The signer at the block is [0x514a…d040](https://etherscan.io/address/0x514adb8bb8e529904a1e30c9a3c5f44b826fd040), an account without code.

## Reviewer notes

### Mechanism

checkSignature (contracts/MysteryNFT.sol, line 172) recovers a signer on line 174 and tests it on line 175 against the signer it keeps in storage (signerAddress() returns 0x514adb8bb8e529904a1e30c9a3c5f44b826fd040). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/MysteryNFT.sol, line 69) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
