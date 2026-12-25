---
id: contract-48eae425-fixed-signer
format: 2
title: Depositors' funds lock if this contract's fixed signing key takes real code
status: candidate
severity: CRITICAL
justification: Depositors submit the fixed key's signatures; its code cannot vouch in their transactions, and nothing replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  code: bytecode
  code_url: https://etherscan.io/address/0x48eae4259ec1498cc9092732edc6e829611d42c3#code
  copies: 2
  family: bd602a1207d6e2d821d91ab4e8c2dfcd
  upgradeable: 'no'
value:
  usd: 265
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Pay out every deposit with the stored key before its account takes real code: changePubKey does not replace
  the key withdrawals check.'
evidence_level: bytecode
checks:
- id: key
  storage: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  slot: 12
  is: '0x0000000000000000000000001620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  says: storage slot 12 holds the key withdrawals are checked against
  for:
  - evidence-1
  - evidence-2
  - what
- id: getkey
  call: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  fn: getPubKey()(address)
  is: '0x1620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  says: getPubKey returns the stored key
  for:
  - evidence-1
- id: cmp
  bytecode: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  has: 600c60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16
  says: the code reads slot 12 as an address, in getPubKey and in the signature check that both withdrawals use
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  has: 56616c69646174696f6e203a205265636f766572656420616464726573732
  says: 'the check reverts with ''Validation : Recovered address does not match with the public key''s address'''
  for:
  - evidence-1
  - what
- id: nowrite
  bytecode: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  has: 600c60006101000a8154
  absent: true
  says: the runtime code has no write of an address to slot 12
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  has: 5b80600b9081
  says: changePubKey stores the new key bytes in slot 11
  for:
  - action
  - evidence-1
  - what
- id: setter-sel
  selector: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  fn: changePubKey(bytes)
  says: changePubKey exists
  for:
  - notes
- id: slot11
  storage: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  slot: 11
  is: '0x0000000000000000000000000000000000000000000000000000000000000081'
  says: slot 11 holds a 64-byte public key, separate from slot 12
  for:
  - evidence-1
  - what
- id: keycode
  code: '0x1620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  is: empty
  says: the key's account has no code at the block
  for:
  - evidence-2
- id: tx
  tx: '0xb9dbfb669a28e5e9caa8386f09b0bb368bf1284e050a601c94cf02abc538a6da'
  to: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  ok: true
  says: a signed withdrawal succeeded in October 2022
  for:
  - evidence-2
  - what
- id: last
  storage: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  slot: 8
  is: '0x0000000000000000000000000000000000000000000000000000000063536c6f'
  says: the last withdrawal was at 2022-10-22 04:07 UTC
  for:
  - evidence-2
- id: paused
  storage: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no pause is in force
  for:
  - notes
- id: no1271
  bytecode: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: owner
  bytecode: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  has: 7f00000000000000000000000096996f233c8449246c1f744d34f3e323bc5d87f3
  says: the owner is an immutable address in the code
  for:
  - evidence-3
  - notes
- id: anyone
  call: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  data: '0x11bd16210000000000000000000000000000000000000000000000000011c37937e080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a3b808fc638f11357e1ee6232d1fdfabfca54d0000000000000000000000000000000000000000000000000000000000000000019f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a0800000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417024b31b2cc6c6e04c410fe85282c4ab0d4100dd4f9b7a338c397a242e7ba68e770778772027791fa616856b408cfa78148092d9b67860bd283b52f77ae493ab1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  at: 15801148
  is: '0x'
  says: the October 2022 signed withdrawal also succeeds when an unrelated account sends it, so withdraw checks no
    caller
  for:
  - evidence-3
  - justification
  - what
- id: dep1
  logs: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  topic: '0x73a19dd210f1a7f902193214c0ee91dd35ee5b4d920cba8d519eca65a7b488ca'
  from: 16621628
  to: 16621628
  count: 1
  has: b1d90c74121e7bf197d2b892d3956fe5652ee14e
  says: 0xb1d9...e14e deposits under a user ID
  for:
  - evidence-3
  - justification
  - what
- id: dep2
  logs: '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  topic: '0x73a19dd210f1a7f902193214c0ee91dd35ee5b4d920cba8d519eca65a7b488ca'
  from: 16842076
  to: 16842076
  count: 1
  has: 532b61a3d5c5359489943febab383197a9238ca2
  says: 0x532b...8ca2 deposits under a user ID
  for:
  - evidence-3
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  is: '59640100000000000'
  says: the contract holds 0.0596 ETH
  for:
  - notes
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48eae4259ec1498cc9092732edc6e829611d42c3'
  is: '245000'
  says: the contract holds 0.00245 WBTC
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48eae425, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified contract whose two withdrawals require an ECDSA signature from the key in slot 12,
    which no code writes (changePubKey writes slot 11): moved to fixed-signer, INFORMATIONAL under PQ-17 (was LOW),
    funds-locked if that key takes real code. Bytecode, so a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly: both withdrawals (0x398, 0xa29) reach the check comparing the signer to slot 12; slot 12 is only ever loaded, never stored; changePubKey writes slot 11; no ERC-1271"
  claims: "022600bde3c327d0589e0b644b27df53393610f71f65cc5b9df6a7ecf74aeaa4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slot 12 is only read (no SSTORE to 0x0c); withdraw checks no caller and non-owner accounts deposited, so depositors submit a fixed key's signatures they cannot make vouch: third-party."
  claims: "5d4bc543af2ca7d5bf112ffaa28d3868560b13570eb70496a39c2b03dc2b6dad"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "21cd37afeb83537be05eefc4f3f4b753bfde21d0c873531a7ea4c4f986a787e9"
related: []
---

## What happens

This contract holds ETH and WBTC deposited under user IDs, also by two accounts besides its owner. Anyone may send a withdrawal; each needs an ECDSA signature of a key nothing replaces. If that key's account takes real code, it vouches only where its code runs first, which a depositor cannot cause.

## Evidence

- The [code](https://etherscan.io/address/0x48eae4259ec1498cc9092732edc6e829611d42c3#code) compares the recovered address with the stored key 0x1620…7abb; changePubKey stores a key it never checks.
- [A withdrawal of October 2022](https://etherscan.io/tx/0xb9dbfb669a28e5e9caa8386f09b0bb368bf1284e050a601c94cf02abc538a6da) was signed by that key, which has no code at the block.
- [Deposits](https://etherscan.io/tx/0x390bb663b32277fef97f018febd76ca836e5aa0b2708dc333196ada8a0d71ec9) came from two accounts other than the owner; that withdrawal goes through whoever sends it.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. withdraw (0x11bd1621) and withdrawERC (0xc1678cd8) both reach one internal check: it marks the nonce used, builds an eth_sign hash of the request, recovers the signer with OpenZeppelin's tryRecover (ecrecover by STATICCALL with all remaining gas) and requires the result to equal the address in storage slot 12, else it reverts with 'Validation : Recovered address does not match with the public key's address'. getPubKey returns slot 12. changePubKey (owner only, the immutable owner 0x96996f...87f3, an EOA, and only 180 days after the last withdrawal) hashes a 64-byte public key, requires a non-zero address and stores the bytes in slot 11; no runtime code writes slot 12, so the key withdrawals check was set at deployment and cannot be replaced. The other functions are deposit and depositERC (any caller, under a user ID), pause and resume (owner), resetWithdrawalLimit and the views; none sends ETH or tokens out. Both withdrawals write the time to slot 8; it reads 2022-10-22.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent and the check compares one recovered address.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to the precompile passes GAS, all remaining gas.
- Ruled out: a replaceable key: changePubKey writes only slot 11; the stored 64-byte key in slot 11 hashes to the same address as slot 12 today, and no runtime code writes slot 12.
- Ruled out: paused: slot 2 (pause start) is 0 at the block, so withdrawals are open.
- Ruled out: the other address with this code is a copy with its own state and is not part of this card.
- Amended text: withdraw checks no caller (the 2022 request succeeds by eth_call from 0x...dead) and both depositors, 0xb1d9...e14e and 0x532b...8ca2, are not the owner (Deposited logs). The recovery gets all gas, so a warm (3,000) or cold (5,900) price changes nothing; only the key's own code can vouch, and a depositor's transaction does not run it.

### Questions

- Who holds the key 0x1620e29295b2a50ae6e008e4c1cb9a0294a77abb (it has never sent a transaction)? The owner 0x96996f...87f3 sent the October 2022 withdrawal, but that does not show it holds the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed third-party.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
