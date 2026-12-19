---
id: proxy-9146855a-signed-shortcut-lost
format: 2
title: ADT stakers lose signed withdrawals once their key takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a staker's key takes real code; the staker can still act directly or name a
  new key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  name: Proxy
  code: bytecode
  code_url: https://etherscan.io/address/0x9146855a5187cd04951330b580cef9da8df6bbeb#code
  proxy_of: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  copies: 33
  family: 57cce150dc5c240a9ba311b542d96ceb
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Name a new signing key, or call directly, before the account holding a staker's key takes real code.
evidence_level: bytecode
checks:
- id: impl
  call: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  fn: implementation()(address)
  is: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  says: the proxy runs the code at 0x76c1…5c07
  for:
  - evidence-1
  - proxy_of
  - what
- id: slot0
  storage: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  slot: 0
  is: '0x00000000000000000000000176c131cc28a0edf781c3ec06d090907446ec5c07'
  says: slot 0 holds the code address and the set-up flag (byte 20 is 1)
  for:
  - proxy_of
- id: token
  call: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  fn: token()(address)
  is: '0xd0d6d6c5fe4a677d343cc433536bb717bae167dd'
  says: the staked token is AdToken (ADT)
  for:
  - evidence-3
  - what
- id: dec
  call: '0xd0d6d6c5fe4a677d343cc433536bb717bae167dd'
  fn: decimals()(uint8)
  is: 9
  says: ADT has 9 decimals
  for:
  - evidence-3
- id: bal
  call: '0xd0d6d6c5fe4a677d343cc433536bb717bae167dd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  is: 150
  says: the proxy holds 150 base units of ADT
  for:
  - evidence-3
  - whose
- id: total
  storage: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  slot: 2
  is: 150
  says: the total stake recorded at slot 2 is 150 base units
  for:
  - evidence-3
  - whose
- id: recover
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 5b600080600187868686604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af115
  says: the routine at 0x2f26 calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: keycmp
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 5b8073ffffffffffffffffffffffffffffffffffffffff16600b60008873ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff161415156130a357600080fd5b
  says: the recovered address must equal the key stored for the named staker in mapping slot 11, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: signed-other
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 6118b86118b28287878787612f26565b876130fe56
  says: signed entry 0x5080fb9b checks the signature (0x2f26), then runs action 0x30fe for the staker
  for:
  - what
- id: signed-withdraw
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 611d75611d6f8287878787612f26565b876134e356
  says: signed entry 0x8740bba2 checks the signature (0x2f26), then runs the withdrawal 0x34e3 for the staker
  for:
  - what
- id: direct-other
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 5b6118ca33826130fe565b
  says: entry 0x56d8574e runs action 0x30fe for msg.sender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-withdraw
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 5b6123d933826134e3565b
  says: removeTokens(uint256) runs the withdrawal 0x34e3 for msg.sender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setkey
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 5b80600b60003373ffffffffffffffffffffffffffffffffffffffff16
  says: entry 0x6c105434 writes the caller's own key in mapping slot 11
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271a
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
- id: no1271b
  bytecode: '0x76c131cc28a0edf781c3ec06d090907446ec5c07'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - notes
- id: slot1
  storage: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  slot: 1
  is: '0xae3a53dddb94e5b13157ffc78044fbf57e682e11'
  says: slot 1, required non-zero on the signed path, is set
  for:
  - notes
- id: setup-closed
  call: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  fn: setup(address,address,uint256,uint256,uint256,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0xb4b26709ffed2cd165b9b49eea1ac38d133d7975'
  - 1
  - 1
  - 1
  - 1
  reverts: true
  says: setup can no longer run
  for:
  - notes
- id: window
  storage: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  slot: 4
  is: 172800
  says: the withdrawal window is 172,800 seconds
  for:
  - notes
- id: period
  storage: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  slot: 5
  is: 2764800
  says: the rest of each period is 2,764,800 seconds
  for:
  - notes
- id: start
  storage: '0x9146855a5187cd04951330b580cef9da8df6bbeb'
  slot: 3
  is: 1532471396
  says: the start time is 1532471396
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-9146855a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AdToken staking proxy (code 0x76c1...5c07, unverified): a staker''s own registered key signs withdrawals
    or one other action for that staker; each has a direct call and the staker can replace its key, so this is PQ-19
    (signed-shortcut-lost), INFORMATIONAL, not a stored signer only an upgrade replaces. Refuter agrees and reads
    the one staker (0xae3a...2e11, no code) and its key (0x4556...b48a, no code). Guard read: withdrawals run only
    in a 2-day window every 34 days; at the block''s timestamp the window is closed (offset 1,051,683 s of 2,937,600),
    and it reopens on its own every cycle, so the path is periodic, not shut. Stays a candidate: bytecode evidence
    and the finder''s open questions.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AdToken staking proxy (code 0x76c1...5c07, unverified): a staker's own registered key signs withdrawals or one other action for that staker; each has a direct call and the staker can replace its ke..."
  claims: "78cc9fe668e9f5378f7fa9b20b3f6209f55162063b8b8372e97c5fc4d6d195f7"
related: []
---

## What happens

This proxy keeps AdToken stakes. A signature from the key a staker registered withdraws that staker's tokens to it, or takes one other action for it. If that key's account takes real code, both signed calls fail; the staker can still make them directly or name a new key.

## Evidence

- The unverified [code](https://etherscan.io/address/0x76c131cc28a0edf781c3ec06d090907446ec5c07#code) behind this proxy recovers the signer with ecrecover and requires the key the named staker registered.
- The same [code](https://etherscan.io/address/0x76c131cc28a0edf781c3ec06d090907446ec5c07#code) runs both actions for the caller itself, without a signature, and lets the caller replace its own key.
- This [proxy](https://etherscan.io/address/0x9146855a5187cd04951330b580cef9da8df6bbeb#code) holds 150 base units of ADT (0.00000015 ADT), equal to its recorded total stake.

## Reviewer notes

### Mechanism

The proxy delegates every call to the code at slot 0 (implementation() returns it). In that code, two signed entry points (selectors 0x5080fb9b and 0x8740bba2, arguments uint256, address staker, uint8 v, bytes32 r, bytes32 s) hash their inputs and jump to one routine at 0x2f26: it calls precompile 1 with all remaining gas, requires the stored address at slot 1 to be non-zero, then requires the recovered address to equal mapping slot 11 [staker], and increments mapping slot 12 [recovered]. 0x5080fb9b then runs internal 0x30fe(staker, id); 0x8740bba2 runs 0x34e3(staker, amount), which transfers ADT to the staker and lowers the total stake at slot 2. 0x56d8574e(uint256) runs 0x30fe(msg.sender, id) and removeTokens(uint256) runs 0x34e3(msg.sender, amount) with no signature. 0x6c105434(address) writes mapping slot 11 [msg.sender] = key. register(address) takes the stake by transferFrom and stores the key the same way.

### Checks

- Header facts: this address alone, at block 26,438,999; 33 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery passes GAS to the call (bytes 865af1 at 0x2f8d), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the comparison at 0x300a reads only the stored key.
- Ruled out: the old claim of a stored signer set that only an upgrade replaces: the recovered address is compared with a per-staker key that each staker sets itself (0x6c105434); slot 1 is only required to be non-zero.
- Ruled out: the guard on slot 1 being reopened or cleared: setup is one-time (initialized flag in slot 0 byte 20 is 1, a call to setup reverts) and no other code path writes slot 1.
- Ruled out: 33 addresses run the same proxy code family; this card is for this address only.

### Questions

- Which staker holds the 150 base units still recorded, and which key did it register? Only the Registration and key-change logs of this address show it (topic 0 0xcee02352690bbe849827b930e997d1ad93ad17fd3e6ab69fd65a88d342532120 and 0x61b43642725203b63b0fd3b7a1b09da02a115741b5da04b81e59de23dbfd934c).
- Withdrawals, signed or direct, run only inside a timed window: (now - 1532471396) mod (172,800 + 2,764,800) must be below 172,800, plus a per-staker period check not read here. Is the staker's withdrawal open in the current window?
- The project behind this code is not named on chain; the code is unverified, so the reading above rests on bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
