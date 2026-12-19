---
id: contract-5f522c61-rotate-signer-before-migrating
format: 2
title: Payouts stop if the protocol signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f522c617bbab774027e11d417360b768e06f494'
  code: decompiled
  code_url: code/0xd2eb24b6dc9c72c5290b39cf5cdcdd67414fc443a013417c19e5d69046aac346.sol
  copies: 2
  family: 7bbb6c7999b1f60700c8251088cb413d
  upgradeable: 'no'
  admin: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2239
impact: liveness
action: Set a new signer with setProtocolSigner before the current signer's account moves to real code.
evidence_level: executed
checks:
- id: tx
  tx: '0xf181b6193ff68e53849782abe1553e02d34d3f39dab11fe0391cb8d652224ebe'
  to: '0x5f522c617bbab774027e11d417360b768e06f494'
  ok: true
  says: a real payout call to this contract that succeeded, moving WETH from the treasury to a recipient
  for:
  - evidence-1
  - what
- id: replay-today
  replay: '0xf181b6193ff68e53849782abe1553e02d34d3f39dab11fe0391cb8d652224ebe'
  run: today
  ok: true
  says: the payout succeeds under today's rules
  for:
  - evidence-1
  - what
- id: replay-8151
  replay: '0xf181b6193ff68e53849782abe1553e02d34d3f39dab11fe0391cb8d652224ebe'
  run: eip8151
  ok: true
  says: the payout still succeeds under EIP-8151 when nobody migrates
  for:
  - justification
- id: replay-code
  replay: '0xf181b6193ff68e53849782abe1553e02d34d3f39dab11fe0391cb8d652224ebe'
  run: eip8151_signer_code
  ok: false
  says: the payout reverts under EIP-8151 when the signer's account has real code
  for:
  - evidence-1
  - justification
  - what
- id: replay-delegated
  replay: '0xf181b6193ff68e53849782abe1553e02d34d3f39dab11fe0391cb8d652224ebe'
  run: eip8151_signer_delegated
  ok: true
  says: the payout still succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
- id: signer
  call: '0x5f522c617bbab774027e11d417360b768e06f494'
  data: '0xdfd383c9'
  is: '0x000000000000000000000000fa4204eb74e128ac2c1b3c99353921d885ddab04'
  says: the stored protocol signer is 0xfa42...ab04, the address recovered in the real payouts
  for:
  - action
  - evidence-1
  - what
- id: signer-eoa
  code: '0xfa4204eb74e128ac2c1b3c99353921d885ddab04'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: treasury
  call: '0x5f522c617bbab774027e11d417360b768e06f494'
  fn: treasury()(address)
  is: '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  says: the treasury the payouts are drawn from
  for:
  - what
- id: allowance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x79630c1fd0f72cdc50075fcdd0c9af4e09e510ae'
  - '0x5f522c617bbab774027e11d417360b768e06f494'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the treasury lets this contract move its WETH without limit
  for:
  - what
- id: owner
  call: '0x5f522c617bbab774027e11d417360b768e06f494'
  fn: owner()(address)
  is: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: empty
  says: the owner is a key with no code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: 209
  says: the owner key has sent 209 transactions
  for:
  - evidence-2
- id: set-owner
  call: '0x5f522c617bbab774027e11d417360b768e06f494'
  data: '0xb6646ac70000000000000000000000000000000000000000000000000000000000001234'
  from: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: 0x
  says: the owner can call setProtocolSigner with a new address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x5f522c617bbab774027e11d417360b768e06f494'
  data: '0xb6646ac70000000000000000000000000000000000000000000000000000000000001234'
  from: '0xdefca77571ae79344e2513315de3b451323fa59f'
  reverts_with: '0x118cdaa7000000000000000000000000defca77571ae79344e2513315de3b451323fa59f'
  says: anyone else, even the account that sends payouts, is refused
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-5f522c61, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payout contract: payouts approved by an ECDSA signature from the one stored protocol
    signer (slot 7, 0xfa42...ab04, a live key with no code) move tokens (WETH in the replay) from treasury 0x79630c...10ae,
    which lets it move its WETH without limit (3.34 WETH there); callers outside the callers list are refused (0x5c427cd9);
    no ERC-1271 path. Replays: passes under EIP-8151 alone, fails with real code at the signer, passes with a 7702
    delegation. Re-rated LOW to INFORMATIONAL, PQ-17: only the signer migrating stops payouts, and the owner (live
    key, 209 transactions) can set a new signer with setProtocolSigner first (setter from decompiled code, owner-only
    by call simulation). whose empty; the treasury''s owner is not shown. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and node reads; replays, where cited, from the study record"
  claims: "e32e007fb375375b1c60ff259f817d68c3c2b8a37e69df0b7d3b170cc6494b70"
related: []
---

## What happens

This contract pays tokens such as WETH out of its treasury contract when a stored protocol signer approves the payout with an ECDSA signature. If that signer's account takes real code, payouts revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- A [real payout](https://etherscan.io/tx/0xf181b6193ff68e53849782abe1553e02d34d3f39dab11fe0391cb8d652224ebe) succeeds today and reverts when the stored signer's account is given real code.
- The [owner](https://etherscan.io/address/0xc493f943a1fd910d01dcabea86e61415ce43e787), a key that has sent 209 transactions, can replace the signer; other callers are refused.

## Reviewer notes

### Mechanism

The payout function (selector 0x02cb49e7) takes an id, a token, a recipient, amounts, a deadline and a 65-byte signature. It recovers the signer with the ecrecover precompile and compares it with the protocol signer kept in the low 160 bits of slot 7 (returned by selector 0xdfd383c9), then moves the token from the treasury (slot 6, selector 0x61d027b3) to the recipient with transferFrom; the treasury approves this contract without limit. The replay of a real payout succeeds today and under EIP-8151 (89,378 gas, limit 110,411), with the signer delegated, and reverts with real code at the signer. setProtocolSigner (selector 0xb6646ac7) is owner-only (Ownable2Step: OwnableUnauthorizedAccount for others) and, per the decompiled code, writes slot 7; a call from the owner at the block does not revert.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and the replay with code at the signer reverts.
- Ruled out: a break with nobody migrating: the payout replay under EIP-8151 alone succeeds with 89,378 gas under its 110,411 limit.
- Ruled out: a stale or unset key: the stored signer is the address recovered in the 85 traced payouts, and it has no code at the block.
- Ruled out: an unreachable setter: the owner is a key with no code and 209 transactions, no pending owner is set, and its call to setProtocolSigner does not revert.
- Ruled out: the family has a second address running this code; it is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
