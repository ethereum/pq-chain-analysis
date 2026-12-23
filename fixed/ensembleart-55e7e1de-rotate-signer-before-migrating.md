---
id: ensembleart-55e7e1de-rotate-signer-before-migrating
format: 2
title: 'EnsembleArt: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the contract''s admin reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  name: EnsembleArt
  code: verified
  code_url: https://etherscan.io/address/0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9#code
  copies: 2
  family: 48331c036b579f13449a5832e55e9fce
  upgradeable: 'no'
  admin: '0xb1f58c74dcb2a8767220bc183abaffe2f8cd8cb3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  file: contracts/smart-contracts-dev/main/MentaportVerify.sol
  line: 108
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(message, _signature);
  says: isValidSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  file: contracts/smart-contracts-dev/main/MentaportVerify.sol
  line: 109
  has: require(error == ECDSA.RecoverError.NoError, "Signature Error");
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  file: 'EnsembleArt.sol'
  line: 98
  has: 'whenNotPaused()'
  says: 'mintWithLocationProps reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mintWithLocationProps is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  file: 'MentaportERC721.sol'
  lines: [131, 132]
  has: 'function unpause() external whenPaused onlyContractAdmin { _unpause();'
  says: 'the contract''s admin can unpause it with unpause'
  for: [what, evidence-3, notes]
- id: shut-admin-unpause
  call: '0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9'
  data: '0x3f4ba83a'
  from: '0x94c5d1d0e682ebefcfffef1645f40947e572e54a'
  is: '0x'
  says: 'unpause succeeds from the contract''s admin'
  for: [what, notes]
- id: shut-admin-code
  code: '0x94c5d1d0e682ebefcfffef1645f40947e572e54a'
  is: 'empty'
  says: 'that admin is an account without code'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidSigner (MentaportVerify.sol:108-110) recovers via ECDSA.tryRecover, checks hasRole(SIGNER_ROLE); no 1271 selector; SIGNER_ROLE admin is CONTRACT_ADMIN via grantRole"
  claims: "dbf9e610166f3ba5e94ebabf1deda4d8f479c32051e8957f5219900ca52236cd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithLocationProps is shut at the block (paused() read; EnsembleArt.sol:98); the contract's admin can reopen it with unpause (line 131); recovery against the signer, no 1271 selector."
  claims: "dee03e66d609b50318952a4dff4ccebdf57f7924793810a42d033eec16510beb"
related: []
---

## What happens

EnsembleArt's mintWithLocationProps checks the stored signer's ECDSA signature and is shut at the block: the contract is paused (and mintLocation always reverts). If the contract's admin reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [isValidSigner](https://etherscan.io/address/0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9#code) changes who may sign.
- At the block the contract is paused (and mintLocation always reverts); the contract's admin can unpause it with [unpause](https://etherscan.io/address/0x55e7e1de3ffa33f43740c592bbc6032cad60fbc9#code).

## Reviewer notes

### Mechanism

isValidSigner (contracts/smart-contracts-dev/main/MentaportVerify.sol, line 98) recovers a signer on line 108 and tests it on line 109 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so mintWithLocationProps reverts in whenNotPaused (line 98), and mintLocation reverts on require(false) (line 86). Its default admin 0x94c5…e54a, an account without code that has sent transactions, can unpause it: an eth_call of unpause (line 131) from it succeeds; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
