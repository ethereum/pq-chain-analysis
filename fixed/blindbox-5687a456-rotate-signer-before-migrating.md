---
id: blindbox-5687a456-rotate-signer-before-migrating
format: 2
title: 'BlindBox: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The contract is paused. If the owner unpauses it, a signer with real code breaks signed box openings.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  name: BlindBox
  code: verified
  code_url: https://etherscan.io/address/0x5687a456c55b863b6f695ba326278cf5faeab11a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe2e9e56dbb973b458027036f96580df5cf81f691'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  file: contracts/gen/BlindBox.sol
  line: 104
  has: address signer = ecrecover(hashedMessage, v, r, s);
  says: openBlindBox recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  file: contracts/gen/BlindBox.sol
  line: 105
  has: require(signer == verifier, "not verified");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  file: contracts/gen/BlindBox.sol
  line: 55
  has: function changeVerifier
  says: changeVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  fn: verifier()(address)
  is: '0xbd4edd908f2e812be8227d5c42f262703abd7448'
  says: The signer it keeps in storage is 0xbd4edd908f2e812be8227d5c42f262703abd7448 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbd4edd908f2e812be8227d5c42f262703abd7448'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  file: '@openzeppelin/contracts/security/Pausable.sol'
  line: 52
  has: 'require(!paused(), "Pausable: paused");'
  says: openBlindBox, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  fn: 'paused()(bool)'
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  file: 'contracts/gen/BlindBox.sol'
  lines:
  - 63
  - 64
  has: 'function unpause() public onlyOwner {'
  says: The owner can unpause it with unpause
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  fn: 'owner()(address)'
  is: '0xe2e9e56dbb973b458027036f96580df5cf81f691'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: open-paused
  source: '0x5687a456c55b863b6f695ba326278cf5faeab11a'
  file: 'contracts/gen/BlindBox.sol'
  line: 96
  has: ') external payable whenNotPaused {'
  says: openBlindBox, the signed entry, runs only when the contract is not paused
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: openBlindBox checks ecrecover (line 104) against the stored verifier (line 105), and there is no 1271 path. changeVerifier (line 55) lets the owner replace it. verifier 0xbd4e\u20267448 has no code."
  claims: "e49ea210897e36592bc4dfe14d627ed3baf2eff58d0922e93c72cce98302006e"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!paused(), \"Pausable: paused\");') that fails at the block ( fn: 'paused()(bool)'  is: true ); the owner, an account without code, can reopen it ('function unpause() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "b925533f9ce7d2e1a9f399d98bdc354c635e6e9e2ec1c20cbb12504888a754d4"
related: []
---

## What happens

BlindBox checks the signer's ECDSA signature for signed box openings, but the contract is paused. The owner can unpause it; then a signer that takes real code breaks signed box openings. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [openBlindBox](https://etherscan.io/address/0x5687a456c55b863b6f695ba326278cf5faeab11a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeVerifier and unpause](https://etherscan.io/address/0x5687a456c55b863b6f695ba326278cf5faeab11a#code) change the signer and unpause the contract, which is paused; only the owner can call them.
- The signer at the block is [0xbd4e…7448](https://etherscan.io/address/0xbd4edd908f2e812be8227d5c42f262703abd7448), an account without code.

## Reviewer notes

### Mechanism

openBlindBox (contracts/gen/BlindBox.sol, line 88) recovers a signer on line 104 and tests it on line 105 against the signer it keeps in storage (verifier() returns 0xbd4edd908f2e812be8227d5c42f262703abd7448). Neither isValidSignature selector is in the code, so that account is never asked. changeVerifier (contracts/gen/BlindBox.sol, line 55) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so openBlindBox, the signed entry, reverts at line 52. The owner, an account without code that has sent transactions, can unpause it with unpause (line 63); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
