---
id: contract-42bf571a-rotate-signer-before-migrating
format: 2
title: Degengrounds mint vouchers fail if their signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the voucher signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  code: bytecode
  code_url: https://etherscan.io/address/0x42bf571a76797005cd6d4f0328b0fa8bac0e29db#code
  proxy_of: '0x125119d8e01434fda3d9f93a8fb0b9fd7bc3f2be'
  copies: 1
  upgradeable: 'yes'
  admin: '0x65c2156dddc5808f10f6656f0af50c76f4d4b7c3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new voucher signer with setSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x125119d8e01434fda3d9f93a8fb0b9fd7bc3f2be'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation carries the ECDSA upper bound on s, the check before its ecrecover call
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x125119d8e01434fda3d9f93a8fb0b9fd7bc3f2be'
  has: 496e76616c6964207369676e6174757265
  says: the implementation carries the revert text Invalid signature
  for:
  - evidence-1
- id: no1271
  bytecode: '0x125119d8e01434fda3d9f93a8fb0b9fd7bc3f2be'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: claim-wrong
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  from: '0x00000000000000000000000000000000000000b1'
  data: '0xe86090980000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6d7ca017f751bb93046167444a357d39b7ec1ae1ad8dfe562a8691ed639d140f062b934e43c63fc7ebd49b4436329f5c858d742c099b28b670a13852e497861c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a voucher signed by a test key that is not the stored signer is refused with Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: claim-ok
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  from: '0x00000000000000000000000000000000000000b1'
  data: '0xe86090980000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415d6d7ca017f751bb93046167444a357d39b7ec1ae1ad8dfe562a8691ed639d140f062b934e43c63fc7ebd49b4436329f5c858d742c099b28b670a13852e497861c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  says: the same voucher mints once slot 2 holds the test key's address, so the stored signer decides
  for:
  - justification
  - what
- id: signer
  storage: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  slot: 2
  is: '0xa9f8bad0c92d87ae92106a4dee49005de770d044'
  says: the stored voucher signer at the block
  for:
  - what
- id: signer-code
  code: '0xa9f8bad0c92d87ae92106a4dee49005de770d044'
  is: empty
  says: the voucher signer has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xa9f8bad0c92d87ae92106a4dee49005de770d044'
  is: 0
  says: the voucher signer has sent no transaction, so it signs off chain
  for:
  - what
- id: supply
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  fn: totalSupply()(uint256)
  is: 278
  says: 278 tokens exist at the block
  for:
  - what
- id: max
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  fn: MAX_SUPPLY()(uint256)
  is: 500
  says: the cap is 500 tokens
  for:
  - what
- id: name
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  fn: name()(string)
  is: Degengrounds
  says: the token is named Degengrounds
  for:
  - what
- id: set-owner
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  from: '0x65c2156dddc5808f10f6656f0af50c76f4d4b7c3'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000abc'
  is: []
  says: the owner can set a new voucher signer
  for:
  - action
  - evidence-2
  - justification
- id: set-other
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  from: '0x00000000000000000000000000000000000000b1'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000abc'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused as an unauthorized account
  for:
  - action
  - evidence-2
- id: owner
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  fn: owner()(address)
  is: '0x65c2156dddc5808f10f6656f0af50c76f4d4b7c3'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x65c2156dddc5808f10f6656f0af50c76f4d4b7c3'
  min: 1400
  says: the owner has sent at least 1,400 transactions, a live key
  for:
  - action
- id: reinit
  call: '0x42bf571a76797005cd6d4f0328b0fa8bac0e29db'
  from: '0x65c2156dddc5808f10f6656f0af50c76f4d4b7c3'
  data: '0x8199422300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf92ee8a9'
  says: the reinitializer is spent and reverts with InvalidInitialization
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-42bf571a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Degengrounds UUPS proxy (unverified implementation 0x125119d8, added): a claim mints only for a voucher
    whose ECDSA signature recovers to the signer in slot 2 (no code, never sent a transaction), no ERC-1271; the
    live owner (1,400 transactions) can replace it with setSigner. Path live (278 of 500 minted). Migration notice,
    PQ-17, INFORMATIONAL, candidate on bytecode evidence. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim-wrong/claim-ok simulations show the slot-2 signer alone decides claim and it mints at the block (path live, 222 under cap); set-owner/set-other show owner-only setSigner rotation"
  claims: "bb93c5872fff21717c858027b89a039ed73ecab5e22d0a1ab77d5b13db4d4985"
related: []
---

## What happens

The Degengrounds NFT mints to a caller who shows a voucher whose ECDSA signature recovers to one stored signer, up to 500 tokens; 278 exist. If that signer's account takes real code, its vouchers stop working; an EIP-7702 delegation keeps working.

## Evidence

- [The implementation's bytecode](https://etherscan.io/address/0x125119d8e01434fda3d9f93a8fb0b9fd7bc3f2be#code) recovers the voucher signer with ecrecover and reverts with "Invalid signature" unless it is the stored signer.
- [The proxy](https://etherscan.io/address/0x42bf571a76797005cd6d4f0328b0fa8bac0e29db#readProxyContract) lets its owner replace the signer with setSigner; anyone else is refused.

## Reviewer notes

### Mechanism

claim((address receiver,uint16 limit,bytes signature),uint256 amount), selector 0xe8609098, nonpayable: it requires the amount already minted on this voucher plus amount to stay within limit ("Minting would exceed voucher limit"), hashes (receiver, limit) as EIP-712 typed data under the domain Degengrounds, version 1, chain 1, this proxy, recovers the signer with OpenZeppelin ECDSA (ecrecover at code offset 0x1e92, forwarding all gas), and requires it to equal the address in storage slot 2 ("Invalid signature"). It then requires msg.sender to be the receiver and totalSupply plus amount to stay within 500, and mints. setSigner (0x6c19e783) is onlyOwner and writes slot 2; the owner is an account with no code and 1,400 transactions. The signer 0xa9f8bad0 has no code and has sent no transaction, so it is presumed live as an off-chain signing key. A simulated claim signed by a test key passes once slot 2 holds that key's address, and reverts with Invalid signature at the real state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation bytecode.
- Ruled out: a pause, sale window or phase on claim: the code path reads only the per-voucher count, the signer, the receiver and the 500 cap; 222 tokens remain under the cap.
- Ruled out: a second mint path: the other state-changing functions are ERC-721 transfers and approvals, setSigner, the base URI setter, ownership and upgradeToAndCall; the reinitializer 0x81994223 reverts with InvalidInitialization because version 2 is already set.
- Ruled out: a rated issue for vouchers already handed out: minting is free (claim is nonpayable) and the owner can void every outstanding voucher with setSigner without the signer migrating, so this is a notice.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas.
- Ruled out: the implementation 0x125119d8 itself: its own row was removed as not in use; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
