---
id: tanknft-64665143-rotate-signer-before-migrating
format: 2
title: 'TankNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both signed mints are blocked now. The owner can reopen either; a signer with real code then breaks mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  name: TankNFT
  code: verified
  code_url: https://etherscan.io/address/0x6466514368a0c2e1396bc3164495c6f90cba92f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x575a18ff843609330d7b6fea53a9e0512b602df7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  file: contracts/Tank.sol
  line: 226
  has: return ecrecover(hash, v, r, s) == _signer;
  says: verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  file: contracts/Tank.sol
  line: 138
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  fn: getSigner()(address)
  is: '0x9db5171227c41198384442da05b3938d1603c981'
  says: The signer it keeps in storage is 0x9db5171227c41198384442da05b3938d1603c981 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x9db5171227c41198384442da05b3938d1603c981'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: freeclaim-condition
  source: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  file: contracts/Tank.sol
  line: 231
  has: require(_publicTokenId + 1 <= MAX_PUBLIC_ID, "TankNFT
  says: freeClaim requires room under MAX_PUBLIC_ID before verifySig runs
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: premint-condition
  source: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  file: contracts/Tank.sol
  line: 242
  has: require(state == State.PreMint, "TankNFT
  says: preMint requires state PreMint before verifySig runs
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: id-eq-max
  call: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  fn: getCurrentPublicId()(uint16)
  is: '3720'
  says: The public token id is 3,720, equal to MAX_PUBLIC_ID (no room for freeClaim)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: max-public-id
  call: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  fn: MAX_PUBLIC_ID()(uint16)
  is: '3720'
  says: MAX_PUBLIC_ID is 3,720 at the block
  for:
  - what
  - evidence-3
  - notes
- id: state-is-publicmint
  call: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  fn: state()(uint8)
  is: '2'
  says: state is 2 (PublicMint), not PreMint, so preMint reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: not-permanent
  call: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  fn: isPermanent()(bool)
  is: 'false'
  says: isPermanent is false, so updateSigner, updateMaxPublicId and setStateToPreMint are all still callable
  for:
  - action
  - evidence-2
  - notes
- id: cap-setter
  source: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  file: contracts/Tank.sol
  lines:
  - 157
  - 160
  has: function updateMaxPublicId(uint16 _newMax) external onlyOwner {
  says: The owner can raise MAX_PUBLIC_ID
  for:
  - what
  - action
  - evidence-2
  - notes
- id: state-setter
  source: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  file: contracts/Tank.sol
  lines:
  - 171
  - 173
  has: function setStateToPreMint() public onlyOwner {
  says: The owner can set state back to PreMint
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x6466514368a0c2e1396bc3164495c6f90cba92f6'
  fn: owner()(address)
  is: '0x575a18ff843609330d7b6fea53a9e0512b602df7'
  says: The owner is a live account that can reopen either mint and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x575a18ff843609330d7b6fea53a9e0512b602df7'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x575a18ff843609330d7b6fea53a9e0512b602df7'
  min: 1
  says: The owner has sent transactions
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig ecrecover==_signer (Tank.sol:226); freeClaim full at 3720, state PublicMint; isPermanent false so owner can updateMaxPublicId/setStateToPreMint/updateSigner"
  claims: "8f389c5001932659aad42bae44a6b51ce93ca9f021658c7ad9572eb9fb7124e0"
related: []
---

## What happens

TankNFT's two signed mints are dormant: freeClaim needs room under MAX_PUBLIC_ID (full) and preMint needs state PreMint (it is PublicMint). The owner can reopen either; the signed path then fails if the stored signer takes real code. EIP-7702 delegations still work. The owner can replace it first.

## Evidence

- [verifySig](https://etherscan.io/address/0x6466514368a0c2e1396bc3164495c6f90cba92f6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner, updateMaxPublicId and setStateToPreMint](https://etherscan.io/address/0x6466514368a0c2e1396bc3164495c6f90cba92f6#code) replace the signer, raise the cap and reset the state; only the owner can call them.
- MAX_PUBLIC_ID equals the current id (3,720) and state is PublicMint; the owner is [0x575a…02df7](https://etherscan.io/address/0x575a18ff843609330d7b6fea53a9e0512b602df7), an account without code.

## Reviewer notes

### Mechanism

verifySig (contracts/Tank.sol, line 223) recovers a signer on line 226 and tests it on line 226 against the signer it keeps in storage (getSigner() returns 0x9db5171227c41198384442da05b3938d1603c981). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/Tank.sol, line 138) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Both signed mints are dormant: freeClaim (line 229) requires _publicTokenId+1<=MAX_PUBLIC_ID, both 3,720; preMint (line 241) requires state PreMint, but state() is 2 (PublicMint). isPermanent is false, so the owner, an account without code that has sent transactions, can reopen either with updateMaxPublicId (line 157) or setStateToPreMint (line 171); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the full public cap and the PublicMint state, and the owner's way to reopen either; migration notice and rating stand.
