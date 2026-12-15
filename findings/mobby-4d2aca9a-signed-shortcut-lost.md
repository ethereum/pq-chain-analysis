---
id: mobby-4d2aca9a-signed-shortcut-lost
format: 2
title: Mobby holders whose accounts take real code lose signed approvals and transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfer and approve keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  name: Mobby
  code: verified
  code_url: https://etherscan.io/address/0x4d2aca9a8148013c6369412114c7a4487503a52b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x36f60d8678330abd146847e24f6508874b0a6d10'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and transfer by direct call, not by signature, once their account has real code.
evidence_level: source
checks:
- id: etherless-recover
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: contracts/Etherless.sol
  line: 89
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: transferEtherless recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: etherless-match
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: contracts/Etherless.sol
  line: 90
  has: if (signer != spender) {
  says: the recovered signer must be the spender whose tokens move
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: permit-match
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered signer must be the token owner
  for:
  - evidence-2
  - what
- id: ecdsa-version
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v5.0.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 5.0
  for:
  - notes
- id: transfer
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 109
  - 111
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: locked-owner-only
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: contracts/Mobby.sol
  line: 60
  has: ) external onlyOwner {
  says: transferLockedEtherless is owner-only
  for:
  - notes
- id: unlock
  source: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  file: contracts/Lockable.sol
  line: 107
  has: function unlock(address lockee, uint256 amount) external onlyOwner {
  says: the owner can unlock a holder's locked tokens
  for:
  - notes
- id: code-self
  code: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  is: contract
  says: the token has code at the block
  for:
  - what
- id: no-1271
  bytecode: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-shifted
  bytecode: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted right one bit
  for:
  - notes
- id: owner
  call: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  fn: owner()(address)
  args: []
  is: '0x36f60d8678330abd146847e24f6508874b0a6d10'
  says: who can unlock tokens and call transferLockedEtherless
  for:
  - notes
- id: owner-nonce
  nonce: '0x36f60d8678330abd146847e24f6508874b0a6d10'
  min: 1
  says: the owner key has sent transactions
  for:
  - notes
- id: supply
  call: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  fn: circulatingSupply()(uint256)
  args: []
  is: 8400000000000000
  says: 8,400,000,000 MBB (6 decimals) are in circulation at the block
  for:
  - notes
- id: no-paused
  selector: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  fn: paused()
  absent: true
  says: the code has no paused() getter
  for:
  - what
- id: no-pause
  selector: '0x4d2aca9a8148013c6369412114c7a4487503a52b'
  fn: pause()
  absent: true
  says: the code has no pause() function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4d2aca9a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Mobby''s permit and transferEtherless recover
    the holder with ECDSA only; transfer and approve stay open. Live, with 8.4 billion MBB circulating and no pause.
    The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferEtherless (Etherless.sol:89-90) and permit (ERC20Permit.sol:61-62) require ECDSA signer == holder, no ERC-1271; direct transfer/approve (ERC20.sol:109,132) remain; no pause"
  claims: "1dbc24cfa00d863fd0f676ce6f1c12f868ad716c5a6cf84a586536fc61dc1c73"
related: []
---

## What happens

This token lets a holder approve by permit, or send through a relayer by a signed transfer; both recover the holder's ECDSA key. A holder whose account takes real code loses both, while direct transfer and approve still work; an EIP-7702 delegation keeps working. No pause guards them.

## Evidence

- [transferEtherless](https://etherscan.io/address/0x4d2aca9a8148013c6369412114c7a4487503a52b#code) recovers the signer with ECDSA and requires it to be the spender, with no ERC-1271 path.
- [permit](https://etherscan.io/address/0x4d2aca9a8148013c6369412114c7a4487503a52b#code) does the same for approvals; transfer and approve take the holder's direct call.

## Reviewer notes

### Mechanism

transferEtherless (contracts/Etherless.sol, lines 57-98) checks the deadline, hashes the order with the spender's nonce and the relayer (msg.sender), recovers the signer with OpenZeppelin 5.0 ECDSA and requires it to equal the spender; it then approves and pulls the fee and value. permit (ERC20Permit.sol, lines 44-67) recovers the owner the same way. transferLockedEtherless (contracts/Mobby.sol, lines 51-73) is owner-only: it unlocks the spender's locked tokens and calls transferEtherless, so it also needs the holder's signature. The direct twins are transfer and approve (ERC20.sol, lines 109 and 132). Guards on the signed paths: the per-signature deadline, the per-holder nonce and the holder's unlocked balance (Lockable._update); no pause or global flag exists. The owner at the block is 0x36f60d8678330abd146847e24f6508874b0a6d10, a key that has sent a transaction; it can unlock locked tokens (Lockable.sol, line 107), after which a holder with real code moves them by direct transfer. At the block 8.4 billion MBB circulate and no global guard exists, so the signed paths are live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither recovery calls isValidSignature, and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a proxy or initializer: the contract is set up in its constructor (Mobby.sol, line 25), with no initializer.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
