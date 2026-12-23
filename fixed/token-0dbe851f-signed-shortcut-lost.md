---
id: token-0dbe851f-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit and keep approve
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only after moving its account to real code, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  name: __Token__
  code: verified
  code_url: https://etherscan.io/address/0x0dbe851fea83d2e7451052881e6376f8a048f0f9#code
  copies: 7
  family: ac54acc195af19465b40d23e21348efc
  upgradeable: 'no'
  admin: '0x77dbfcb4bddf1aacda197bac417c68d6a429f213'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders with a direct approve call instead of
  permit.
evidence_level: source
checks:
- id: recover
  source: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  file: __Token__.sol
  lines:
  - 1292
  - 1295
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner unless it equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  file: __Token__.sol
  line: 843
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin
  for:
  - what
- id: zero-revert
  source: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  file: __Token__.sol
  lines:
  - 862
  - 863
  has: revert ECDSAInvalidSignature();
  says: a recovery marked InvalidSignature, as a zero result is (lines 844-846), reverts
  for:
  - what
- id: zero-branch
  source: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  file: __Token__.sol
  lines:
  - 844
  - 846
  has: if (signer == address(0)) {
  says: tryRecover marks a zero recovery as InvalidSignature
  for:
  - notes
- id: approve
  source: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  file: __Token__.sol
  lines:
  - 1100
  - 1104
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of msg.sender for a spender without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-int
  source: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  file: __Token__.sol
  lines:
  - 1223
  - 1229
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance with no list or context check
  for:
  - evidence-2
- id: no1271
  selector: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-proxy
  storage: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: owner
  call: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  fn: owner()(address)
  is: '0x77dbfcb4bddf1aacda197bac417c68d6a429f213'
  says: owner() is 0x77db...f213
  for:
  - what
  - whose
- id: owner-code
  code: '0x77dbfcb4bddf1aacda197bac417c68d6a429f213'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: supply
  call: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  fn: totalSupply()(uint256)
  is: '25000000000000000'
  says: the total supply is 25,000,000,000,000,000 base units
  for:
  - what
  - whose
- id: ownerbal
  call: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x77dbfcb4bddf1aacda197bac417c68d6a429f213'
  is: '25000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: nonce0
  call: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  fn: nonces(address)(uint256)
  args:
  - '0x77dbfcb4bddf1aacda197bac417c68d6a429f213'
  is: 0
  says: the owner's permit nonce is 0
  for:
  - notes
- id: dec
  call: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  fn: decimals()(uint8)
  is: 6
  says: the token has 6 decimals
  for:
  - notes
- id: name
  call: '0x0dbe851fea83d2e7451052881e6376f8a048f0f9'
  fn: name()(string)
  is: Tet..r USD..
  says: the token's name is Tet..r USD..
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
- who: r-0dbe851f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: __Token__ (name "Tet..r USD..") at 0x0dbe851f. permit recovers the signer with ECDSA (ecrecover
    builtin) and reverts unless it equals the owner argument. A zero recovery under EIP-8151 reverts with ECDSAInvalidSignature.
    There is no ERC-1271 path (no isValidSignature selector). approve sets the same allowance by a direct call with
    no signature, so this is a PQ-19 INFORMATIONAL notice with liveness impact. permit has no pause or list guard.
    Not upgradeable: no upgradeTo, and the EIP-1967 slot is empty. At block 26438999 owner() is 0x77db...f213, an
    account with no code. It holds the whole supply of 25e15 base units (6 decimals), and its permit nonce is 0,
    so whose=operator. A live permit call through the gateway timed out (502), so the claim that permit is open
    rests on the source. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit/approve code and pinned-block checks establish the live signed shortcut, surviving direct approval and owner holdings; PQ-19 fits, with no duplicate."
  claims: "3c0db3bab4872be073a74b4d9ec4af0215bcf04d12223cf55d27ca8569d3bfbd"
related: []
---

## What happens

This token, named "Tet..r USD..", lets a holder set an allowance by a direct approve call or by an ECDSA-signed permit. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Its owner holds all of its supply.

## Evidence

- [permit](https://etherscan.io/address/0x0dbe851fea83d2e7451052881e6376f8a048f0f9#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x0dbe851fea83d2e7451052881e6376f8a048f0f9#code) sets the caller's allowance for a spender with no signature.

## Reviewer notes

### Mechanism

permit (lines 1275-1298) rejects a passed deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless the signer is the owner argument (lines 1292-1295); then _approve sets the allowance. tryRecover calls the ecrecover builtin (line 843) and marks a zero result as InvalidSignature (lines 844-846), which _throwError turns into ECDSAInvalidSignature (lines 862-863): under EIP-8151 a holder whose account has real code recovers zero and permit reverts. permit has no pause or list guard. approve (lines 1100-1104) sets the same allowance for msg.sender, and _approve (lines 1223-1229) writes it with no other check. The runtime code holds no isValidSignature selector. At block 26,438,999 the owner 0x77db...f213, an account with no code, holds the whole supply of 25,000,000,000 tokens (6 decimals), and its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature(bytes32,bytes) selector and permit compares the recovered address only (lines 1292-1295).
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover builtin (line 843), not a call with a constant gas amount.
- Ruled out: an upgrade path: the code has no upgradeTo function and the EIP-1967 implementation slot is empty.
- Ruled out: copies: the row counts 7 addresses with this code; the dossier lists none, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
