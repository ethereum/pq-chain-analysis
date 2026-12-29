---
id: boringamigos-3f8caf8b-fixed-signer
format: 2
title: 'BoringAmigos: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the holder claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  name: BoringAmigos
  code: verified
  code_url: https://etherscan.io/address/0x3f8caf8b4b10cb5d6b047d00157cd652c495faab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbe99b78ca224b0b5fa3d71fecdd08c24ab0cdd75'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  file: contracts/BoringAmigos.sol
  line: 140
  has: address signer = ecrecover(digest, holder.v, holder.r, holder.s);
  says: _isVerifiedHolder recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  file: contracts/BoringAmigos.sol
  line: 141
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  file: contracts/BoringAmigos.sol
  line: 55
  has: _adminSigner = adminSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xac2c8d1c733109fc2de90809cc6e97d7e9864488'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-const
  bytecode: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  has: 000000000000000000000000ac2c8d1c733109fc2de90809cc6e97d7e9864488
  says: the signer fixed at deployment, held in the code itself, is 0xac2c…4488
  for:
  - what
  - evidence-2
  - evidence-3
  - justification
- id: guard-condition
  source: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  file: 'contracts/BoringAmigos.sol'
  line: 84
  has: 'require(stage == Stage.Holder, "Not in the holder mint stage!");'
  says: claim, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  fn: 'stage()(uint8)'
  is: 2
  says: At the block stage() is 2, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  file: 'contracts/BoringAmigos.sol'
  lines:
  - 120
  - 121
  has: 'function setStage(Stage _stage) public onlyOwner {'
  says: The owner can set it back with setStage
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x3f8caf8b4b10cb5d6b047d00157cd652c495faab'
  fn: 'owner()(address)'
  is: '0xbe99b78ca224b0b5fa3d71fecdd08c24ab0cdd75'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x3f8caf8b4b10cb5d6b047d00157cd652c495faab"
  file: "contracts/BoringAmigos.sol"
  line: 78
  has: "function claim("
  says: "claim doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x3f8caf8b4b10cb5d6b047d00157cd652c495faab"
  file: "contracts/BoringAmigos.sol"
  line: 211
  has: "function withdraw() public onlyOwner nonReentrant {"
  says: "the owner withdraws the ETH held"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(stage == Stage.Holder, \"Not in the holder mint stage!\");') that fails at the block ( fn: 'stage()(uint8)'  is: 2 ); the owner, an account without code, can reopen it ('function setStage(Stage _stage) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "367cfd2c3b159b787f1e8f55f92b63f86419139f8ae842a37a0548ed9644c02d"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isVerifiedHolder compares ecrecover to signer fixed at deployment (lines 55, 140-141), no 1271 or writer; stage 2 closes claim but owner can setStage; signer no code; claimants lose, unfixed third-party"
  claims: "af90f0f9974e63db2cddab83f9fbedf797e2588a61c548b9ef8b16b84e7dc690"
related: []
---

## What happens

BoringAmigos checks the signer's ECDSA signature for holder claims, but the holder stage is over. The owner can set it back; then a signer that takes real code breaks holder claims. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_isVerifiedHolder](https://etherscan.io/address/0x3f8caf8b4b10cb5d6b047d00157cd652c495faab#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x3f8caf8b4b10cb5d6b047d00157cd652c495faab#code) and nothing rewrites it; the holder stage is over, and the owner can set it back with setStage.
- The signer held in the code is [0xac2c…4488](https://etherscan.io/address/0xac2c8d1c733109fc2de90809cc6e97d7e9864488), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedHolder (contracts/BoringAmigos.sol, line 136) recovers a signer on line 140 and tests it on line 141 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _adminSigner is written on line 55 of contracts/BoringAmigos.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the holder claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: stage() is 2, Public, so claim, the signed entry, reverts at line 84. The owner, an account without code that has sent transactions, can set it back with setStage (line 120); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
- 2026-12-28: #6036: a check now ties the signer to the contract: its address is in the code.
