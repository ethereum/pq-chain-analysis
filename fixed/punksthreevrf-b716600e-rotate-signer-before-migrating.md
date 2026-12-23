---
id: punksthreevrf-b716600e-rotate-signer-before-migrating
format: 2
title: 'PunksThreeVRF: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Mints are sold out. If the owner's Safe adds supply, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  name: PunksThreeVRF
  code: verified
  code_url: https://etherscan.io/address/0xb716600ed99b4710152582a124c697a7fe78adbf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79a20cf7331f37432e078d923074e42512e3585a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 78
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  file: contracts/PunksThreeVRF.sol
  line: 221
  has: if (hash.toEthSignedMessageHash().recover(_signature) != signer) {
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  file: contracts/PunksThreeVRF.sol
  line: 109
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf27276ef311886b6433865db600fa7e3d4d86b13'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  file: contracts/PunksThreeVRF.sol
  lines:
  - 208
  - 209
  has: 'if(_amount + amountSold > maxSale) { revert soldOut();'
  says: mint, the signed entry, reverts when the amount exceeds what is left of maxSale
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  fn: maxSale()(uint256)
  is: 18000
  says: At the block maxSale is 18000
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-sold
  call: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  fn: amountSold()(uint256)
  is: 18000
  says: At the block 18000 are sold, so the guard fails for any positive amount
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  file: contracts/PunksThreeVRF.sol
  line: 86
  has: 'function fillRemainingTokens(uint8 _prizeId, uint256 _amount) public onlyOwner {'
  says: The owner can add supply with fillRemainingTokens, which raises maxSale (line 96)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xb716600ed99b4710152582a124c697a7fe78adbf'
  fn: owner()(address)
  is: '0x79a20cf7331f37432e078d923074e42512e3585a'
  says: The owner, who can reopen it, is 0x79a2…585a
  for:
  - what
  - evidence-2
  - notes
- id: owner-safe
  bytecode: '0x79a20cf7331f37432e078d923074e42512e3585a'
  has: 'a619486e'
  says: 'The owner''s code is a Safe proxy: it answers masterCopy()'
  for:
  - what
  - evidence-2
  - notes
- id: owner-safe-nonce
  call: '0x79a20cf7331f37432e078d923074e42512e3585a'
  fn: nonce()(uint256)
  is: 75
  says: The Safe has executed 75 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint reverts at lines 208-209 since amountSold = maxSale = 18000; onlyOwner fillRemainingTokens raises maxSale (line 96); line 221 compares the recovery with stored signer"
  claims: "a0b3644ee777267187bfca2fb1bae191fb6321f4713b1c29d9a819a681df72d8"
related: []
---

## What happens

PunksThreeVRF checks the signer's ECDSA signature for mints, but mints are sold out. The owner, a Safe, can add supply; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xb716600ed99b4710152582a124c697a7fe78adbf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and fillRemainingTokens](https://etherscan.io/address/0xb716600ed99b4710152582a124c697a7fe78adbf#code) change the signer and add supply to the sold-out signed mint, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0xf272…6b13](https://etherscan.io/address/0xf27276ef311886b6433865db600fa7e3d4d86b13), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/PunksThreeVRF.sol, line 201) recovers a signer on line 221 and tests it on line 221 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/PunksThreeVRF.sol, line 109) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: amountSold() equals maxSale() (18000), so mint, the signed entry, reverts at lines 208-209 for any positive amount; a zero amount passes but mints nothing. The owner, a Safe proxy that has executed 75 transactions, can add supply with fillRemainingTokens (line 86, onlyOwner), which raises maxSale; the path is not closed for good. It last recovered a signature on record on 2022-07-21, recovering 0xf272…6b13; 78 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
