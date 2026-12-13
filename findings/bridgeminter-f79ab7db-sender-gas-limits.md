---
id: bridgeminter-f79ab7db-sender-gas-limits
format: 2
title: Bridge mints with a tight gas limit run out of gas under EIP-8151
status: candidate
severity: LOW
justification: The call needs 92,554 of its 93,327 gas limit today; the two cold recoveries the change reprices
  add 6,200.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  name: BridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the sender of this bridge call, 0x385e0b7d653a0a2e1a1703bd79c7a6558efdc31b, re-estimate its gas limit
  under EIP-8151.
evidence_level: onchain
checks:
- id: tight
  tx: '0x52766b22c0ffc41eb5b2b09d330c9976b62ee3c6ddb9727ebef3258d5bede0ff'
  to: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  ok: true
  says: 'the cited bridge call: limit 93,327, least that passes today 92,554 (eth_call bisect at the block before)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bridgefn
  selector: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  fn: bridge(address,uint256,bytes32,bytes32,bytes,bytes)
  absent: false
  says: the runtime code carries the selector 0x9e07f0db of bridge, the function the transaction calls
  for:
  - evidence-1
  - what
- id: twosigs
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  lines:
  - 51
  - 52
  has: 'require(checkEncoding(approvedMessage,messageHash,hashToVerify,approver)); //dev: invalid signature require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));'
  says: 'bridge checks one signature against the approver and one against the notary: two recoveries in one call'
  for:
  - evidence-2
  - what
- id: recovercall
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  line: 67
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: each check recovers its signer from the message and the 65-byte signature
  for:
  - what
- id: precompile
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  line: 108
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the precompile's ecrecover, with no gas amount fixed by the code
  for:
  - evidence-2
  - what
- id: keyslots
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  lines:
  - 7
  - 8
  has: address private notary; address private approver;
  says: the notary is declared first and the approver second, so they are slots 0 and 1
  for:
  - what
- id: mintline
  source: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  file: bridge_minter.sol
  line: 55
  has: IMinter(tokenAddress).mint(sender, bridgedAmount);
  says: a passing call mints the bridged amount to the address it names
  for:
  - what
- id: approver
  storage: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  slot: '0x1'
  is: '0x000000000000000000000000f2e706f3f563209b24237d0279233a1ca0adf8cb'
  says: the approver key the first check compares against is 0xf2e706f3f563209b24237d0279233a1ca0adf8cb
  for:
  - what
- id: notary
  storage: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  slot: '0x0'
  is: '0x0000000000000000000000002f62c8df48a9b8ac5204f6befe20a6313f7adb64'
  says: the notary key the second check compares against is 0x2f62c8df48a9b8ac5204f6befe20a6313f7adb64, a different
    address
  for:
  - what
- id: approver-eoa
  code: '0xf2e706f3f563209b24237d0279233a1ca0adf8cb'
  is: empty
  bytes: 0
  says: the approver's account has no code, so under the change its signature still recovers
  for:
  - evidence-3
  - justification
  - what
- id: notary-eoa
  code: '0x2f62c8df48a9b8ac5204f6befe20a6313f7adb64'
  is: empty
  bytes: 0
  says: the notary's account has no code, so under the change its signature still recovers
  for:
  - evidence-3
  - justification
  - what
- id: sender-eoa
  code: '0x385e0b7d653a0a2e1a1703bd79c7a6558efdc31b'
  is: empty
  bytes: 0
  says: 'the sender that set the 93,327 limit has no code: the limit is its own choice, not fixed in a relayer'
  for:
  - action
  - what
- id: bridged
  logs: '0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913'
  topic: '0x48b87fc02925b37a6aefac60c14fa9d8e9988d7dfadf262d4bd845872ca40730'
  from: 26345299
  to: 26345299
  count: 1
  says: the transaction reached this contract's bridge and emitted its Bridged event
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the specification at the pinned commit: a successful recovery of a cold address costs 3,100 gas more'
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
- who: r-f79ab7db, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BridgeMinter at 0xf79ab7db, the same code as 0x8c30f306 but its own state: its own bridge call 0x52766b22
    carries a 93,327 gas limit and needs 92,554 to pass today (the receipt''s 87,578 is after refunds, so the bisect
    at block 26,345,298, repeated at the transaction''s block with the nonce slot cleared, is the figure a limit
    must cover). The two cold recoveries add 6,200 under EIP-8151 (slots 1 and 0 hold 0xf2e7 and 0x2f62, both code-free
    and distinct from sender, target and miner, empty access list, no call before the ecrecovers), leaving the call
    5,427 short. No replay line exists for 0x52766b22 in the published record, so the card is a candidate with that
    under Questions. Its keys, transaction, sender and /bin/bash are this address''s, not 0x8c30f306''s. The refuter
    agreed. LOW, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The cited call's 93,327 limit against a 92,554 bisect minimum leaves 773 gas, and the two cold recoveries add 6,200, so it runs out as sent; both keys are code-free and this address's own."
  claims: "4ffb79e97643b79464e7f5c5076b6c7c02d7a589af4538e5844c99d3784c7f1a"
related: []
---

## What happens

BridgeMinter mints a bridged amount when two signatures recover to the approver and the notary it stores. One bridge call carried a 93,327 gas limit and needs 92,554 to pass today. Under EIP-8151 its two cold recoveries add 6,200, so the call needs 98,754 against its 93,327 limit.

## Evidence

- [The bridge call](https://etherscan.io/tx/0x52766b22c0ffc41eb5b2b09d330c9976b62ee3c6ddb9727ebef3258d5bede0ff) carried a 93,327 gas limit; the same call at the block before needs 92,554, 773 below it.
- [bridge_minter.sol](https://etherscan.io/address/0xf79ab7dbc00ce40b3cb8e435a4c1ac37f760c913#code) checks one signature against the approver and one against the notary, each with ecrecover (lines 51, 52, 108).
- Both keys, [the approver](https://etherscan.io/address/0xf2e706f3f563209b24237d0279233a1ca0adf8cb) and [the notary](https://etherscan.io/address/0x2f62c8df48a9b8ac5204f6befe20a6313f7adb64), are accounts with no code, so only the gas changes.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol lines 43-59) is the only external function. It rebuilds the signed hash from the nonce, receiver and amount (47-49) and requires checkEncoding twice (51-52), once with approver and once with notary, the values the constructor writes into slots 1 and 0 (7-8, 23-24). checkEncoding (61-68) compares the recovered address with the stored key, and recoverSigner (86-114) calls ecrecover (108) with all remaining gas, so the code fixes no gas amount. The cited transaction 0x52766b22 (block 26,345,299) is one bridge call (0x9e07f0db) from 0x385e (no code) with a 93,327 gas limit; the receipt reports 87,578 used, after refunds, and it emitted this contract's Bridged event and the mint it causes. Bisected by eth_call at block 26,345,298 from the same sender with the same calldata, the least gas the call completes on is 92,554 (92,553 is out of gas). Under EIP-8151 a successful recovery of a cold address costs 3,100 more (6,100 instead of 3,000); neither key is in accessed_addresses before its recovery and the access list is empty, so the two add 6,200 and the call needs 98,754, 5,427 over its limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the way to the recovery: ecrecover gets all gas, so the only limit is the sender's.
- Ruled out: the signer-code variant: both keys have no code at the block, so only the gas changes.
- Ruled out: another signed step: the input is one bridge call, its logs are this contract's Bridged event and the mint, and its only recoveries are this contract's two.
- Ruled out: a replay to cite: the record has no line for this transaction and none of its 240 transactions calls this address.
- Ruled out: the second call the row's note names (0x754db19a..., limit 93,310): only a hash prefix is on record, so it is not cited.
- Ruled out: an unused implementation: a real call at block 26,345,299 succeeded and minted.
- Ruled out: the fixed keys: this address's separate migration notice, not this gas card.
- Ruled out: the other addresses running this code: each is its own row.

### Questions

- The replay record has no run of 0x52766b22 (today, eip8151 or eip8151_more_gas), so the failure rests on the receipt and the change's 6,200 rather than a re-run; a replay would settle it and measure how much more gas it uses.
- No check kind pins a gas limit: the 93,327 limit, the 87,578 used and the 92,554 bisect are read from the node, not from a check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
