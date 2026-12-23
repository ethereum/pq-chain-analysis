---
id: trezormultisig2of3-05aa241f-wallets-fixed-signers
format: 2
title: Trezor 2-of-3 multisig locks if two owners move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; the three owners are fixed, so funds lock once two of them
  do.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05aa241faebac082d03528e2045152caf44a9776'
  name: TrezorMultiSig2of3
  code: verified
  code_url: https://etherscan.io/address/0x05aa241faebac082d03528e2045152caf44a9776#code
  copies: 54
  family: c5fe9276b4ebca26d0139393e7e708d9
  upgradeable: 'no'
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: rec
  source: '0x05aa241faebac082d03528e2045152caf44a9776'
  file: TrezorMultiSig2of3.sol
  lines:
  - 96
  - 98
  has: address addr1   = ecrecover(message, v1+27, r1, s1);
  says: spend recovers two ECDSA signatures
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0x05aa241faebac082d03528e2045152caf44a9776'
  file: TrezorMultiSig2of3.sol
  lines:
  - 120
  - 126
  has: require(owners[addr2]);
  says: both recovered addresses must be distinct owners
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x05aa241faebac082d03528e2045152caf44a9776'
  file: TrezorMultiSig2of3.sol
  lines:
  - 48
  - 62
  has: owners[owner3] = true;
  says: exactly three owners are written, only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spend
  source: '0x05aa241faebac082d03528e2045152caf44a9776'
  file: TrezorMultiSig2of3.sol
  lines:
  - 81
  - 89
  has: destination.transfer(value);
  says: spend is the only outflow and needs the two signatures
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05aa241faebac082d03528e2045152caf44a9776'
  is: '100000000000000000'
  says: the wallet holds this ETH at the block
  for:
  - action
  - what
  - whose
- id: own0
  storage: '0x05aa241faebac082d03528e2045152caf44a9776'
  slot: '0x2b39052376fec541bb56720f7b72c915f0f5f326ccce6047d08439e6fc7fb75f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x836e58c7aafcc28ba2d495a4d93ee7a06cd7452b is an owner
  for:
  - justification
  - what
  - whose
- id: own1
  storage: '0x05aa241faebac082d03528e2045152caf44a9776'
  slot: '0xd103867a7a38f5b61139a25404dd630448b244c1738028c0fffc7eb9810ab7f1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xb127b6890d965c3a6f3c0db9018fcfcd1dbb66ae is an owner
  for:
  - justification
  - what
  - whose
- id: own2
  storage: '0x05aa241faebac082d03528e2045152caf44a9776'
  slot: '0xbe2afcdf060a62d590a0795590a9e92b331783a4fa5572b27f33c774ed746c4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xb0342e7bdde453aabe94194a7e88012b58559cfa is an owner
  for:
  - justification
  - what
  - whose
- id: code0
  code: '0x836e58c7aafcc28ba2d495a4d93ee7a06cd7452b'
  is: empty
  says: owner 0x836e58c7aafcc28ba2d495a4d93ee7a06cd7452b has no code at the block
  for:
  - what
- id: code1
  code: '0xb127b6890d965c3a6f3c0db9018fcfcd1dbb66ae'
  is: empty
  says: owner 0xb127b6890d965c3a6f3c0db9018fcfcd1dbb66ae has no code at the block
  for:
  - what
- id: code2
  code: '0xb0342e7bdde453aabe94194a7e88012b58559cfa'
  is: empty
  says: owner 0xb0342e7bdde453aabe94194a7e88012b58559cfa has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB12b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Trezor multisig 2-of-3 (0.1 ETH): the private owners mapping is written only by the constructor,
    which takes exactly three owners, each confirmed by its storage slot; spends need two owners'' ECDSA signatures.
    Locks once two owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; spend (TrezorMultiSig2of3.sol:81-89) is open to any caller, so an owner (or a helper contract the owners use) sends the transaction, calls each migrated owner's wallet first so it vouches for its signature, then calls spend; the payout goes to the signed destination, which the owners choose."
related: []
---

## What happens

This wallet spends only with ECDSA signatures from two of its three fixed owners, all keys with no code today. Owners cannot change. Once two owners' accounts take real code, the 0.1 ETH it holds locks for good.

## Evidence

- [spend](https://etherscan.io/address/0x05aa241faebac082d03528e2045152caf44a9776#code) recovers two signatures and requires two distinct owners; the owners are written only in the constructor.

## Reviewer notes

### Mechanism

spend (lines 81-89) requires _validSignature, which recovers two signatures with ecrecover (lines 96-97) and requires them to be distinct entries of the private owners mapping (lines 120-126). The constructor writes exactly three owners and nothing else writes the mapping. The three owners' mapping slots read true at the block and none has code.

### Checks

- Header facts: this address alone, at block 26,438,999; 54 addresses run this code.
- Ruled out: an ERC-1271 or direct-call path: spend has none.
- Ruled out: another outflow: the contract has only spend and the payable fallback.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
