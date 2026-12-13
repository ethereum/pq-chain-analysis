---
id: multisig-00c0e887-sender-gas-limits
format: 2
title: Multisig executions sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Its one signed execute to the block left 201 gas spare, below the 3,300 more; the sending owner can
  raise its limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  name: Multisig
  code: verified
  code_url: https://etherscan.io/address/0x00c0e88778e3e3d17acaabc7550dec7ab61f3790#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have owner 0x357836ff...902b, which sent every signed execute found, re-estimate its gas limit under EIP-8151
  rules.
evidence_level: onchain
checks:
- id: deleg
  bytecode: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  has: 73d54cb65224410f3ff97a8e72f363f224419f4fb05af4
  says: the code delegates every call to the fixed address 0xd54c...4fb0
  for:
  - evidence-1
  - name
  - upgradeable
  - what
- id: size
  code: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  is: contract
  bytes: 45
  says: a 45-byte forwarder with no storage-held target
  for:
  - upgradeable
- id: name
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 4
  has: contract Multisig {
  says: the delegate's verified source is the contract Multisig
  for:
  - name
- id: exec
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 134
  has: function execute(address target, uint256 value, bytes calldata data, bytes calldata sigs) public payable
    {
  says: execute takes a call and the owners' signatures
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 145
  has: require(_threshold != 0 && sigs.length == _threshold * 65, InvalidSig());
  says: exactly threshold signatures must be given
  for:
  - what
- id: ecr
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  lines:
  - 152
  - 153
  has: ecrecover(hash, uint8(sigs[o + 64]), bytes32(sigs[o:o + 32]), bytes32(sigs[o + 32:o + 64]));
  says: each signature with nonzero v is recovered with a plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 155
  has: require(signer > SENTINEL && _owners[signer] != address(0) && signer > prev, InvalidSig());
  says: each recovered signer must be an owner, in ascending order
  for:
  - what
- id: gas-all
  bytecode: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  has: 840390855afa
  says: 'the call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  fn: threshold()(uint16)
  is: 2
  says: two owner signatures are needed
  for:
  - what
- id: owners
  call: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  fn: getOwners()(address[])
  is:
  - '0x5a158af8dc28fe756db81ef669e4db2536bbc50d'
  - '0x2bec51ee68882054ed8f343f97b90278e8d6a0e8'
  - '0x357836ffcb45307fa7ff2a574f505753c961902b'
  - '0xcb83dc24453f008e986e27f331935df6120eb6c6'
  says: the multisig has four owners, the sender among them
  for:
  - action
  - what
- id: delay
  call: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  fn: delay()(uint32)
  is: 3600
  says: a one-hour delay is set, so signed executes are queued
  for:
  - what
- id: tx2
  tx: '0x625f6d71d366846d8f999c2297c4d2f407fd3401bf16fe806bee1727d6e8bf93'
  to: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  ok: true
  says: 'execute from 0x3578...902b on 2026-11-16: limit 72,088, least that passes 71,887 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xbbe11e9d07d7308a453af002b45e1b62c8e099b4db1d3f5dddcde4e9526948fd000000000000000000000000000000000000000000000000000000000000001b6660c82e0bab0e4681dde63eab32cd821a8a7b093b9d51bd1b64affc92489d697e0852b016fa3d92c10625eba27f1ab232eeaf7551e39db26c60e33507c20cf1'
  is: '0x000000000000000000000000357836ffcb45307fa7ff2a574f505753c961902b'
  at: 26424210
  says: its first signature recovers the sender 0x3578...902b
  for:
  - justification
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xbbe11e9d07d7308a453af002b45e1b62c8e099b4db1d3f5dddcde4e9526948fd000000000000000000000000000000000000000000000000000000000000001c338af44eb52f174e8fba1544adad61b6bb61028c16030df18593aae296d03f1d172eb06a3393c957cb6fc50886828f3fe298e40728719422f692ef3adbea45d3'
  is: '0x000000000000000000000000cb83dc24453f008e986e27f331935df6120eb6c6'
  at: 26424210
  says: its second signature recovers owner 0xcb83...b6c6, not the sender
  for:
  - justification
  - what
- id: sender-code
  code: '0x357836ffcb45307fa7ff2a574f505753c961902b'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the sender is an EIP-7702 account, which EIP-8151 still recovers
  for:
  - action
  - what
- id: s2-code
  code: '0xcb83dc24453f008e986e27f331935df6120eb6c6'
  is: empty
  says: owner 0xcb83...b6c6 has no code, so EIP-8151 still recovers it
  for:
  - what
- id: sender-n
  nonce: '0x357836ffcb45307fa7ff2a574f505753c961902b'
  min: 361
  says: the sending owner is active at the block
  for:
  - action
- id: n-before
  call: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  fn: nonce()(uint32)
  is: 2
  at: 26424210
  says: two executions had run before the execute
  for:
  - evidence-2
  - justification
  - what
- id: n-after
  call: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  fn: nonce()(uint32)
  is: 3
  at: 26424211
  says: the execute was the third
  for:
  - evidence-2
  - justification
  - what
- id: n-now
  call: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  fn: nonce()(uint32)
  is: 3
  says: no execute has run here since, up to the block
  for:
  - justification
  - what
- id: n-later
  call: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  fn: nonce()(uint32)
  is: 6
  at: 26538999
  says: three more executes ran after the block, up to block 26,538,999
  for:
  - what
- id: addowner
  call: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  fn: isOwner(address)(bool)
  args:
  - '0x5a158af8dc28fe756db81ef669e4db2536bbc50d'
  is: false
  at: 26424211
  says: 'the owner the execute adds is not yet one after it: the call was queued'
  for:
  - evidence-2
- id: tx3
  tx: '0x3746c754faf974f4c916cf884f3969994c7c5c7f6412b20f08bb6b42ff6679d9'
  to: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  ok: true
  says: 'execute from 0x3578...902b on 2026-11-26: limit 996,293, least that passes 987,290'
  for:
  - action
  - what
- id: tx4
  tx: '0x54c4f493b50cb1b29b2f15415f379c0ad61b6be75367876830a61f43877fa6e1'
  to: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  ok: true
  says: 'execute from 0x3578...902b on 2026-11-26: limit 996,898, least that passes 987,890'
  for:
  - action
  - what
- id: tx5
  tx: '0x6e9040278ce9ec7fbbff806a22040264d7bd23fdcb4b77aa428eb37b70e9f5b6'
  to: '0x00c0e88778e3e3d17acaabc7550dec7ab61f3790'
  ok: true
  says: 'execute from 0x3578...902b on 2026-11-26: limit 627,509, least that passes 621,410'
  for:
  - action
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more for a cold address, 200 for a warm one
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00c0e887, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (Multisig forwarder copy, 2-of-4): its one signed execute to the block (0x625f6d71,
    2026-11-16, owner 0x3578) had a limit 201 above the least that passes against +3,300 (warm sender, cold owner),
    re-bisected by the refuter; the three later executes are not tight. LOW PQ-18, liveness, candidate. Refuter
    agreed.'
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified Multisig's ecrecover-first execute, the real signed executes with their gas bisects, and the queued call are all checked at the block"
  claims: "d8acee7092d5c9ef975c95cfcb1e170f4387b17c62ad08e9d0aefa1a85a73bb7"
related: []
---

## What happens

This 2-of-4 multisig runs or queues calls on owner signatures, recovered by ecrecover with no fixed gas amount. Its one signed execute to the block, on 2026-11-16, set a limit 201 above the least that passes; its two recoveries cost 3,300 more. Three later ones left 6,099 or more.

## Evidence

- [execute](https://etherscan.io/address/0xd54cb65224410f3ff97a8e72f363f224419f4fb0#code), which this address runs through a fixed delegate, recovers each owner signature with a plain ecrecover; no gas amount is set.
- [The signed execute of 2026-11-16](https://etherscan.io/tx/0x625f6d71d366846d8f999c2297c4d2f407fd3401bf16fe806bee1727d6e8bf93) set a limit of 72,088, 201 above the least that passes; it queued adding an owner.

## Reviewer notes

### Mechanism

The 45-byte code here delegates every call to the fixed address 0xd54c...4fb0 (verified Multisig). execute (Multisig.sol 134-174) requires exactly threshold x 65 bytes of signatures (145), recovers each with a plain ecrecover (152-153) whose STATICCALL takes GAS (bytecode 840390855afa), unless v is 0, and requires ascending owners (155); with a delay set it queues the call (160-167). At the block: threshold 2, four owners, delay 3,600. Created at block 26,071,012 by factory 0x0000...cb07 in a transaction from 0x3578...902b. Logs from 26,071,012 to 26,538,999 (2,000-block reads) and nonce() bisects show four signed executes, all from 0x3578...902b: 0x625f6d71 (nonce 2, block 26,424,211, queued addOwner(0x5a15...c50d)), then 0x3746c754, 0x54c4f493, 0x6e904027 (nonces 3-5, 2026-11-26). Margins by eth_call bisect at the block before, from the sender, same calldata, value 0: 201, 9,003, 9,008, 6,099. Each recovers the sender (EIP-7702 account, warm as tx.origin, +200) and one owner without code (cold, +3,100), so each needs 3,300 more; only 0x625f6d71 is tight.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes GAS (840390855afa); the limit is the sender's.
- Ruled out: the executor hook: execute calls the executor only when its top or bottom 16 bits are 0x1111 (lines 139, 170); the executor 0x0000...973f is neither, so the recoveries run in this address's own frame.
- Ruled out: other ways to act: an owner can approve on chain (v = 0, lines 148-150) and the stored executor runs calls with no signature (141); the owner's execute with two signatures is the path its sender used.
- Ruled out: an owner with real code: 0xcb83...b6c6, 0x5a15...c50d and 0x2bec...a0e8 have none, and 0x3578...902b holds an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: the later executes 0x3746c754, 0x54c4f493 and 0x6e904027 (2026-11-26): limits 9,003, 9,008 and 6,099 above the least that passes, above the 3,300 more their two recoveries need; not tight.
- Ruled out: the executeQueued transactions (0x11d1d7f2, 0xff5a3e36, 0x450f7b76, 0x60b99bb3) check no signature; the creation transaction calls the factory 0x000000000e8cb9ed9dc2114d79d9215eacb9cb07, whose limit is that contract's.
- Ruled out: a replay under EIP-8151: the dossier lists none for this address (a row added in review).

### Questions

- No eip8151_more_gas replay exists for 0x625f6d71...bf93: does it succeed under EIP-8151 with 300,000 more gas? That a higher limit fixes it rests on the code giving the recovery all but 1/64 of the remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
