---
id: contract-acf5c0ea-7702-own-key-only
format: 2
title: Account's own-key-only batch logic locks its funds if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xacf5c0eaad2d1f0103d18562c4ed2d31d97dd82b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xacf5c0eaad2d1f0103d18562c4ed2d31d97dd82b#code
  proxy_of:
  copies: 10
  family: '0xb9e7abae940cf4a9a4ba890477d4e16272c6adf7a308cb7c04884bf5cb7de2c1'
  upgradeable:
  admin:
value:
  usd: 39
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xacf5c0eaad2d1f0103d18562c4ed2d31d97dd82b'
  is: delegation
  target: '0x17cae855e5cf0812031d312856446c8f56c78d28'
  says: the account's code is an EIP-7702 delegation to unverified batch logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xacf5c0eaad2d1f0103d18562c4ed2d31d97dd82b'
  is: 10
  says: 'the account''s transaction nonce is 10: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xacf5c0eaad2d1f0103d18562c4ed2d31d97dd82b'
  is: '27105076486683099'
  says: the account holds 0.0271 ETH
  for:
  - evidence-3
- id: sel-exec
  selector: '0x17cae855e5cf0812031d312856446c8f56c78d28'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has the signed batch entry execute(calls, signature)
  for:
  - what
- id: own
  bytecode: '0x17cae855e5cf0812031d312856446c8f56c78d28'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146104e2576040517f8baa579f
  says: ADDRESS is compared (EQ) with a value on the stack; otherwise the call reverts with InvalidSignature() (0x8baa579f)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  bytecode: '0x17cae855e5cf0812031d312856446c8f56c78d28'
  has: 161461023b576040517f8baa579f
  says: a second comparison (EQ) also reverts with InvalidSignature() when it fails
  for:
  - evidence-2
- id: relay-call
  bytecode: '0x17cae855e5cf0812031d312856446c8f56c78d28'
  has: 5b5f636171d1c960e01b
  says: past that comparison the code builds calldata with selector 0x6171d1c9, the signed execute
  for:
  - evidence-2
- id: no-1271
  selector: '0x17cae855e5cf0812031d312856446c8f56c78d28'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: tracker
  call: '0xd4b37e2a0d8e7b893ec0c78377fef27ba175a4c6'
  data: '0x69615a4c'
  from: '0xacf5c0eaad2d1f0103d18562c4ed2d31d97dd82b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: "the tracker's useNonce() (0x69615a4c), which execute CALLs at 0x03de, answers the account at the block rather than reverting"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own, relay, relay-call, no-1271 and tracker checks hold; bytecode shows two selectors, no SLOAD/SSTORE/DELEGATECALL, CALLs only at 0x0308, 0x03de, 0x076b"
  claims: "1b9f8b9ed13a65659c28d03ef98429d2d98e7c1da95745ab65ca57b7164f5949"
related: []
---

## What happens

This account delegates to batch logic that runs a batch only when the signature recovers the account itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions, so the ETH it holds locks.

## Evidence

- The [logic](https://etherscan.io/address/0x17cae855e5cf0812031d312856446c8f56c78d28#code) (unverified) compares the recovered signer with the address the code runs at, and reverts otherwise.
- Its [relay entry](https://etherscan.io/address/0x17cae855e5cf0812031d312856446c8f56c78d28#code) checks each item's signer against that item's account, then calls that account's own signed execute; it adds no signer.
- The [account](https://etherscan.io/address/0xacf5c0eaad2d1f0103d18562c4ed2d31d97dd82b) delegates to this logic, has nonce 10 and holds 0.0271 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x17cae855 (unverified, 4,239 bytes), which has two entries. execute((address,uint256,bytes)[],bytes) (0x6171d1c9) CALLs the external tracker 0xd4b37e2a0d8e7b893ec0c78377fef27ba175a4c6 with useNonce() (0x69615a4c, CALL at pc 0x03de) and puts the answer in the digest, recovers an eth-signed digest (ecrecover at pc 0x069f) and requires the result to equal ADDRESS (EQ at pc 0x04ac), else InvalidSignature (0x8baa579f). The relay entry 0x58624894 reads nonces(address) (0x7ecebe00) from the tracker by STATICCALL (pc 0x010a), loops over items, checks each recovered signer against the item's account (pc 0x0205) and calls that account's execute, which checks again. No stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 10 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x17cae855e5cf0812031d312856446c8f56c78d28)
- the delegate 0x17cae855e5cf0812031d312856446c8f56c78d28 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for the account and for 0x17cae855e5cf0812031d312856446c8f56c78d28: not verified
- value at block 26,650,000: 0.03 ETH + 0 priced tokens = $39; one multicall of balanceOf over the priced tokens returned 0 for each at the block
- Exits: no SLOAD, SSTORE, DELEGATECALL or SELFDESTRUCT; three CALLs: the tracker (0x03de), the relay's value-0 call of an account's execute (0x0308) and execute's batch (0x076b), reached only past the EQ at 0x04ac; no owner or admin entry. Whether the tracker lets it run today is not stated.
- Read: the delegate's disassembly; the dispatcher has two selectors (0x58624894, 0x6171d1c9).
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.
- Ruled out: the nonce tracker authorising anything: its answer only enters the digest. Its code was not read.
- Copies: 10 accounts delegate to 0x17cae855e5cf0812031d312856446c8f56c78d28 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: execute CALLs the tracker's useNonce() rather than reading a nonce; "what it holds" now "the ETH it holds", exits read from the code; `copies` (10) is the finder's scan count and stays unconfirmed until its list is published.
