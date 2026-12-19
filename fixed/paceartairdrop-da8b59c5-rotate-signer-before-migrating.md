---
id: paceartairdrop-da8b59c5-rotate-signer-before-migrating
format: 2
title: 'PaceArtAirdrop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The token holder has approved nothing at the block. Once it does, a signer with real code breaks claims.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  name: PaceArtAirdrop
  code: verified
  code_url: https://etherscan.io/address/0xda8b59c58e4653a3d58ba648cb391ed768cc9e60#code
  copies: 1
  upgradeable: 'no'
  admin: '0x391d417438f57c6a441110ce335d2183a4af1473'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  file: contracts/airdrop/PaceAirdrop.sol
  line: 69
  has: require(ECDSA.recover(ethSignedMessage, _signature) == _signer, "NOT_SIGNED_BY_OWNER!");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  file: contracts/airdrop/PaceAirdrop.sol
  line: 39
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  fn: _signer()(address)
  is: '0x391d417438f57c6a441110ce335d2183a4af1473'
  says: The signer it keeps in storage is 0x391d417438f57c6a441110ce335d2183a4af1473 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x391d417438f57c6a441110ce335d2183a4af1473'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  file: 'contracts/airdrop/PaceAirdrop.sol'
  line: 76
  has: 'require(pace.transferFrom(tokenOwner, _to, toClaim), "TRANFER_PACE_FAILED");'
  says: 'claim pays from the token holder through its allowance'
  for: [what, justification, notes]
- id: shut-holder
  call: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  fn: 'tokenOwner()(address)'
  is: '0x1a85900cab379eb5cf5a8bfd466687c022a1a680'
  says: 'the holder it pays from'
  for: [what, notes]
- id: shut-flag
  call: '0x8ad6b8be2329aa4cdd5f875c10754499a5893631'
  fn: 'allowance(address,address)(uint256)'
  args: ['0x1a85900cab379eb5cf5a8bfd466687c022a1a680', '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60']
  is: 0
  says: 'the holder has approved nothing to the contract: every claim reverts'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  file: 'contracts/airdrop/PaceAirdrop.sol'
  lines: [34, 36]
  has: 'function changeTokenOwner(address _newTokenOwner) external onlyOwner { require(_newTokenOwner != tokenOwner, "TOKEN_OWNER_IS_THE_SAME!"); tokenOwner = _newTokenOwner;'
  says: 'the owner can name another holder'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xda8b59c58e4653a3d58ba648cb391ed768cc9e60'
  fn: 'owner()(address)'
  is: '0x391d417438f57c6a441110ce335d2183a4af1473'
  says: 'the owner can call the setter'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x391d417438f57c6a441110ce335d2183a4af1473'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0x391d417438f57c6a441110ce335d2183a4af1473'
  min: 1
  says: 'the owner has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At line 69, claim checks ECDSA.recover against the stored _signer. changeSigner (line 39, onlyOwner) replaces it, and the signer 0x391d\u20261473 has no code; the node confirmed all of this."
  claims: "4fecfae9a1f4f7a1f688f03805344dcb61e1c9ff708f1c02f7b64de36ab4ef54"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim pays via pace.transferFrom(tokenOwner) (line 76) and that allowance is 0; changeTokenOwner (line 34) is onlyOwner, owner codeless"
  claims: "81847d3a2b7fb91fc4e661d559b46e74350c0cb785db3ff5342aa5531efc3c7f"
related: []
---

## What happens

PaceAirdrop's claim checks the stored signer's ECDSA signature and is shut at the block: the holder it pays from has approved nothing to it. The holder can approve, or the owner can name another; then a signer with real code breaks claims. EIP-7702 delegations still work.

## Evidence

- [claim](https://etherscan.io/address/0xda8b59c58e4653a3d58ba648cb391ed768cc9e60#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and changeTokenOwner](https://etherscan.io/address/0xda8b59c58e4653a3d58ba648cb391ed768cc9e60#code) change the signer and the holder that pays; claim is shut at the block because that holder has approved nothing.
- The signer at the block is [0x391d…1473](https://etherscan.io/address/0x391d417438f57c6a441110ce335d2183a4af1473), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/airdrop/PaceAirdrop.sol, line 66) recovers a signer on line 69 and tests it on line 69 against the signer it keeps in storage (_signer() returns 0x391d417438f57c6a441110ce335d2183a4af1473). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/airdrop/PaceAirdrop.sol, line 39) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: tokenOwner 0x1a85…a680 has a PACE allowance of 0 to the contract, so claim reverts at line 76. That holder has sent no transaction and is presumed live; the owner, an account without code that has sent transactions, can name another with changeTokenOwner (line 34); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
