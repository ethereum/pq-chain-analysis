---
id: contract-006cd14f-sender-gas-limits
format: 2
title: Multisig executions sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Its latest signed execute left 2,442 gas spare, below a cold recovery's 3,100 more; the sender can
  raise its limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2#code
  copies: 15
  family: b3cc36f4aba958f0b4a9f1fd90aa411b
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have owner 0x1c0a...5a20, and any owner who sends execute, re-estimate its gas limit under EIP-8151 rules.
evidence_level: onchain
checks:
- id: deleg
  bytecode: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  has: 73d54cb65224410f3ff97a8e72f363f224419f4fb05af4
  says: the code delegates every call to the fixed address 0xd54c...4fb0
  for:
  - evidence-1
- id: exec
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 134
  has: function execute(address target, uint256 value, bytes calldata data, bytes calldata sigs) public payable
    {
  says: execute takes a call and the owners' signatures
  for:
  - evidence-1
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
  - what
- id: owner-line
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 155
  has: require(signer > SENTINEL && _owners[signer] != address(0) && signer > prev, InvalidSig());
  says: each recovered signer must be an owner, in ascending order, so signers are distinct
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
  call: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  fn: threshold()(uint16)
  is: 2
  says: two owner signatures are needed
  for:
  - what
- id: owners
  call: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  fn: getOwners()(address[])
  is:
  - '0x5E58BA0e06ED0F5558f83bE732a4b899a674053E'
  - '0x0578944c0Cf5F70F360b8B6C5527669f7b804547'
  - '0x1C0Aa8cCD568d90d61659F060D1bFb1e6f855A20'
  - '0x999657A41753b8E69C66e7b1A8E37d513CB44E1C'
  - '0xCB0592589602B841BE035e1e64C2A5b1Ef006aa2'
  says: the multisig has five owners, among them the sender 0x1c0a...5a20
  for:
  - action
  - what
- id: tx-exec
  tx: '0x19148931cefee9d43d521e02bffc2ba1ee21f238b9f2c464cbc338d9927d35ac'
  to: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  ok: true
  says: 'execute from 0x1c0a...5a20, block 26,435,126: limit 163,122, least that passes 160,680 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: n-before
  call: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  fn: nonce()(uint32)
  is: 75
  at: 26435125
  says: seventy-five executions had run before it
  for:
  - evidence-2
- id: n-after
  call: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  fn: nonce()(uint32)
  is: 76
  at: 26435126
  says: the execute was the 76th
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more for a cold address, 200 for a warm one
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (Multisig.sol:152-153) recovers owners with a plain ecrecover on forwarded gas; tx 0x1914 passed with 2,442 spare, under the 3,100 extra a cold recovery costs; fits PQ-18."
  claims: "24c39ed1d3d3bca74f7ef661bef22a05eacc43c436ed0a585a7de9055cc9d2e2"
related: []
---

## What happens

This 2-of-5 multisig runs or queues a call on owner signatures recovered by ecrecover, with no gas amount set in code. Its latest signed execute left 2,442 gas spare; a cold signer's recovery would cost 3,100 more under EIP-8151.

## Evidence

- [execute](https://etherscan.io/address/0xd54cb65224410f3ff97a8e72f363f224419f4fb0#code), run here through a fixed delegate, recovers each owner signature with a plain ecrecover; no gas amount is set.
- [The latest signed execute](https://etherscan.io/tx/0x19148931cefee9d43d521e02bffc2ba1ee21f238b9f2c464cbc338d9927d35ac) set a limit of 163,122 and used 160,680; two signatures, no access list.

## Reviewer notes

### Mechanism

The 45-byte code at this address delegates every call to the fixed address 0xd54c...4fb0 (verified Multisig). execute (Multisig.sol 134-174) requires exactly threshold x 65 bytes of signatures, recovers each non-zero-v signature with a plain ecrecover whose STATICCALL takes GAS (bytecode 840390855afa), and requires ascending distinct owners (155). Threshold 2 of 5 owners at the block; a delay of 3,600 is set. Its latest signed execute (tx 0x1914...35ac, block 26,435,126, from owner 0x1c0a...5a20, an EIP-7702 account, EIP-1559 tx with an empty access list) carried two signatures with v=27, so two recoveries run. A bisect of eth_call at block 26,435,125 with the tx's calldata and sender gives 160,680 as the least limit that passes; the limit was 163,122, so 2,442 spare. Signers are distinct, so at least one is not the sender and is cold; EIP-8151 adds up to 3,100 for it. The queued call ran in a later transaction with a limit of 1,923,383.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a fixed gas amount: the recovery STATICCALL takes GAS (840390855afa); the limit is the sender's.
- Ruled out: this is another card's address than the parent's: this address has 5 owners (parent 3), nonce() 76, and its own use; it runs the same delegate 0xd54c...4fb0.
- Ruled out: an owner with real code: owner 0x5e58...053e has real code (a forwarder), so it cannot be recovered; that is a separate matter from this card's gas issue (a notice for owners).
- Ruled out: the later executeQueued (tx 0xcc25...a22a, limit 1,923,383) sets a large limit and is not at risk.

### Questions

- No eip8151_more_gas replay exists for 0x1914...35ac: does it succeed under EIP-8151 with 300,000 more gas? That a higher limit fixes it rests on the code giving the recovery all gas it is given.
- Which owners signed it, and whether either was warm, is not read here: the digest comes from source not read; the 3,100 figure for a cold signer assumes the non-sender signer is cold (empty access list).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
