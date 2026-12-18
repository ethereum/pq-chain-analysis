---
id: deepfryer-a831260d-rotate-signer-before-migrating
format: 2
title: 'DeepFryer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa831260db87db1f737b1201c35f544c07e525237'
  name: DeepFryer
  code: verified
  code_url: https://etherscan.io/address/0xa831260db87db1f737b1201c35f544c07e525237#code
  copies: 1
  upgradeable: 'no'
  admin: '0x066d71a1f7e1a96da69d6113e7e3c546bb7e44fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setDataSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa831260db87db1f737b1201c35f544c07e525237'
  file: contracts/DeepFryer.sol
  line: 79
  has: require(userhash.toEthSignedMessageHash().recover(killSignatures[i]) == dataSigner, "Invalid Signature");
  says: stakeZombies recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa831260db87db1f737b1201c35f544c07e525237'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa831260db87db1f737b1201c35f544c07e525237'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa831260db87db1f737b1201c35f544c07e525237'
  file: contracts/DeepFryer.sol
  line: 242
  has: function setDataSigner
  says: setDataSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa831260db87db1f737b1201c35f544c07e525237'
  fn: dataSigner()(address)
  is: '0x7a513630e4826ad0356a5a9031923444f5c0212d'
  says: The signer it keeps in storage is 0x7a513630e4826ad0356a5a9031923444f5c0212d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7a513630e4826ad0356a5a9031923444f5c0212d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 79 checks the ECDSA-recovered address against the stored dataSigner, and no 1271 selector is in the code. The owner-only setDataSigner (line 242) can replace the signer, which has no code."
  claims: "0f05580ffe97c276ace31235faf296d338d9768e1ddf15fdfc88674ffe7b352d"
related: []
---

## What happens

DeepFryer accepts a call to stakeZombies only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setDataSigner changes the signer.

## Evidence

- [stakeZombies](https://etherscan.io/address/0xa831260db87db1f737b1201c35f544c07e525237#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setDataSigner](https://etherscan.io/address/0xa831260db87db1f737b1201c35f544c07e525237#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7a51…212d](https://etherscan.io/address/0x7a513630e4826ad0356a5a9031923444f5c0212d), an account without code.

## Reviewer notes

### Mechanism

stakeZombies (contracts/DeepFryer.sol, line 73) recovers a signer on line 79 and tests it on line 79 against the signer it keeps in storage (dataSigner() returns 0x7a513630e4826ad0356a5a9031923444f5c0212d). Neither isValidSignature selector is in the code, so that account is never asked. setDataSigner (contracts/DeepFryer.sol, line 242) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
