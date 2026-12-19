---
id: usdb-daf05c86-signed-shortcut-lost
format: 2
title: USDB permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for such holders; approve from their account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  name: USDB
  code: verified
  code_url: https://etherscan.io/address/0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea3021f4a10a94e80d60bf7cc1f855312e263846'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders whose accounts will take real code to send approve themselves instead of signing a permit.
evidence_level: source
checks:
- id: name
  call: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  fn: name()(string)
  is: USDB
  says: the token's name() is USDB
  for:
  - what
- id: supply
  call: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  fn: totalSupply()(uint256)
  is: 100050000108
  says: supply has been issued, so there are holders
  for:
  - what
  - whose
- id: paused
  call: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: paused-src
  source: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  file: USDB.sol
  lines:
  - 5470
  - 5478
  has: whenNotPaused notBlacklisted(owner) notBlacklisted(spender)
  says: permit needs the token unpaused and neither owner nor spender blacklisted
  for:
  - what
- id: deadline-src
  source: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  file: USDB.sol
  lines:
  - 4635
  - 4637
  has: block.timestamp > deadline
  says: each signature carries its own deadline
  for:
  - notes
- id: ec-src
  source: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  file: USDB.sol
  lines:
  - 4644
  - 4647
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); }
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - what
- id: ecrecover-src
  source: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  file: USDB.sol
  line: 875
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA recovery calls the ecrecover precompile
  for:
  - what
- id: permit-live
  call: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000b2'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x5fd41ba4d46de70e0f10f8aa562deb996bb7a5b4544208aa1b1d9cc84a1085ac'
  - '0x06e9722c90ada5b16435a96db37e3c735931e38319b94d5dd6fc7bcef695a795'
  is: ''
  says: a valid signature by a fresh key is accepted by permit
  for:
  - what
- id: permit-stub
  call: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000b2'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x7aaf5afac939db876b5fd807e96b0239c795b918c5da3690a93eef600f6eb848'
  - '0x769ca49dc61bde63f14ebd94c4c73cea4533aa41a07d827dac0e148a49057467'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: '0x4b800e460000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a1'
  says: 'an owner with a stub that answers the ERC-1271 magic value is refused: only ECDSA counts'
  for:
  - evidence-1
  - justification
  - what
- id: approve-code
  call: '0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - 1
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  is: true
  says: approve sent from an account with real code succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-daf05c86, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): USDB permit stops working for holders whose accounts take real
    code. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic value
    is refused; the holder''s direct call still works); path state as the card states it from the guards read: It
    never asks the owner account through ERC-1271, so under EIP-8151 a holder whose account takes real code loses
    permit but can still call approve. Evidence: verified source. No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (USDB.sol:5470, 4627-4647) is ECDSA-only and refuses an ERC-1271 stub owner; approve works from real-code account; live: unpaused, supply issued, fresh-key permit passes"
  claims: "4ef5e110b0af00055d7da0bd1678b8c9f57f24a25fd5bd5c27a5236e3530560e"
related: []
---

## What happens

USDB's permit sets an allowance from an ECDSA signature and runs today: it is not paused and supply is issued. It never asks the owner account through ERC-1271, so under EIP-8151 a holder whose account takes real code loses permit but can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb#code) recovers the signer with ECDSA and reverts unless it equals the owner, with no ERC-1271 branch.
- [approve](https://etherscan.io/address/0xdaf05c8680a06a5a30a8e3ffe25062ed4e4d21fb#code) still works from an account with real code, so holders keep a direct path.

## Reviewer notes

### Mechanism

ec-src: permit recovers the signer with ECDSA and reverts unless it equals the owner; ecrecover-src: that recovery is the ecrecover precompile; permit-stub: an owner account with a stub that answers the ERC-1271 magic value is still refused, so no ERC-1271 branch exists; approve-code: approve from an account with real code succeeds. Guards read: paused (paused, paused-src), supply issued (supply), deadline (deadline-src), per-owner nonce (permit-live passes for a fresh key), blacklist on owner and spender (paused-src); the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit-stub refuses a stub owner that answers the magic value
- Ruled out: a closed path: paused is false and supply is issued, and permit-live accepts a valid signature

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
