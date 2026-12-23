---
id: tbone-a146f336-rotate-signer-before-migrating
format: 2
title: 'TBone: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Phase one is used up and phase two is off. If the owner opens phase two, a signer with real code breaks claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa146f336294e696623c3243c09b6869403f106f1'
  name: TBone
  code: verified
  code_url: https://etherscan.io/address/0xa146f336294e696623c3243c09b6869403f106f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa146f336294e696623c3243c09b6869403f106f1'
  file: contracts/TBone.sol
  line: 121
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa146f336294e696623c3243c09b6869403f106f1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa146f336294e696623c3243c09b6869403f106f1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa146f336294e696623c3243c09b6869403f106f1'
  file: contracts/TBone.sol
  line: 116
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xa146f336294e696623c3243c09b6869403f106f1'
  file: 'contracts/TBone.sol'
  line: 56
  has: 'require(phaseTwoOpen, "Phase 2 not active");'
  says: 'claimTbonePhaseTwo, a signed entry, reverts in isSecured unless phase two is open'
  for:
  - what
  - justification
  - notes
- id: guard-condition-2
  source: '0xa146f336294e696623c3243c09b6869403f106f1'
  file: 'contracts/TBone.sol'
  line: 85
  has: 'require(totalSupply() + claim_amount <= _phaseOneSupply, "Amount exceeds the phase supply");'
  says: 'claimTbonePhaseOne, the other signed entry, reverts once the supply is above the phase-one supply'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xa146f336294e696623c3243c09b6869403f106f1'
  fn: 'phaseTwoOpen()(bool)'
  is: false
  says: 'At the block phase two is off'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-2
  call: '0xa146f336294e696623c3243c09b6869403f106f1'
  fn: 'totalSupply()(uint256)'
  is: 21039825000000000000000000
  says: 'At the block the supply is 21,039,825 TBONE'
  for:
  - what
  - justification
  - notes
- id: guard-state-3
  call: '0xa146f336294e696623c3243c09b6869403f106f1'
  fn: '_phaseOneSupply()(uint256)'
  is: 18111105000000000000000000
  says: 'The phase-one supply is 18,111,105 TBONE, below the supply, so every phase-one claim reverts'
  for:
  - what
  - justification
  - notes
- id: phase-one-fixed
  source: '0xa146f336294e696623c3243c09b6869403f106f1'
  file: 'contracts/TBone.sol'
  line: 16
  has: 'uint256 public _phaseOneSupply = 18111105 * 1e18;'
  says: 'The phase-one supply is set at its declaration'
  for:
  - notes
- id: no-burn
  selector: '0xa146f336294e696623c3243c09b6869403f106f1'
  fn: 'burn(uint256)'
  absent: true
  says: 'The token has no burn function that could lower the supply'
  for:
  - notes
- id: guard-setter
  source: '0xa146f336294e696623c3243c09b6869403f106f1'
  file: 'contracts/TBone.sol'
  line: 65
  has: 'function togglePhaseTwo() external onlyOwner {'
  says: 'The owner can open phase two with togglePhaseTwo'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xa146f336294e696623c3243c09b6869403f106f1'
  fn: 'owner()(address)'
  is: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
  says: 'The owner, who can open phase two, is this account'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
  is: empty
  says: 'The owner is an account without code'
  for:
  - notes
- id: owner-nonce
  nonce: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
  min: 540
  says: 'The owner has sent transactions'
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAuthorized (TBone.sol:121) checks ECDSA.recover against the stored signer, with no 1271 selector; onlyOwner setSigner (line 116) can replace it, and the owner is a live EOA."
  claims: "ec88cec9e9f9fa6e37ec4ef74a0c30845604b229ad2240598a2ad721c63c5f23"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAuthorized (TBone.sol:121) compares ECDSA.recover with the stored signer; phaseTwoOpen is false and togglePhaseTwo (onlyOwner, live EOA owner) reopens it; supply above fixed phase-one cap"
  claims: "0ca70c4e5e968f2f2747018a6d7253cc97bb9968197d50dc516aff87ba2609cb"
related: []
---

## What happens

TBone checks the signer's ECDSA signature for TBONE claims, but phase one is used up and phase two is off. The owner can open phase two; then a signer that takes real code breaks its claims. EIP-7702 delegations still work. setSigner changes the signer.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xa146f336294e696623c3243c09b6869403f106f1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and togglePhaseTwo](https://etherscan.io/address/0xa146f336294e696623c3243c09b6869403f106f1#code) change the signer and open phase two of the claims, which is off; only the owner can call them.

## Reviewer notes

### Mechanism

isAuthorized (contracts/TBone.sol, line 120) recovers a signer on line 121 and tests it on line 121 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/TBone.sol, line 116) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phaseTwoOpen() is false, so claimTbonePhaseTwo reverts in isSecured (line 56); claimTbonePhaseOne reverts at line 85, because the supply (21,039,825 TBONE) is above _phaseOneSupply (18,111,105), which is set only at line 16, and the token has no burn. The owner, an account without code that has sent transactions, can open phase two with togglePhaseTwo (line 65); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
