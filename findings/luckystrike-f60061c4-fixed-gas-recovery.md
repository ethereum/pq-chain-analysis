---
id: luckystrike-f60061c4-fixed-gas-recovery
format: 2
title: LuckyStrike players wait on Oraclize warming its proof signers
status: candidate
severity: CRITICAL
justification: The proof check has 3,000 gas; only Oraclize sends the callback, so players cannot warm the proof
  signers.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9#code
  copies: 7
  family: 2827ac7bf319221dc45217f819e703bb
  upgradeable: 'no'
  admin: '0xf732628f2757a880a5d73b19fb98bc61c1950d81'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Tell players not to bet; a draw pays only if Oraclize answers again and warms the signer, and the code cannot
  change.
evidence_level: source
checks:
- id: gas
  source: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  file: LuckyStrike.sol
  line: 1329
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  file: LuckyStrike.sol
  line: 1163
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  file: LuckyStrike.sol
  line: 2020
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback is the only path to a jackpot draw
  for:
  - what
- id: cb-sender
  source: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  file: LuckyStrike.sol
  line: 2022
  has: require(msg.sender == oraclize_cbAddress());
  says: only Oraclize's callback address may deliver the jackpot draw
  for:
  - action
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - justification
  - what
- id: revert
  source: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  file: LuckyStrike.sol
  lines:
  - 2026
  - 2028
  has: revert();
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  file: LuckyStrike.sol
  line: 2054
  has: winner.transfer(sum[jackpotType]);
  says: only the success branch pays a jackpot pool to its winner
  for:
  - evidence-2
  - what
- id: nootherpay
  source: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  file: LuckyStrike.sol
  line: 2073
  has: sum[jackpotType] = 0;
  says: the pool is cleared only in that same success branch
  for:
  - what
- id: no-proxy
  storage: '0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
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
- who: "skylenet:T-01a2bd51-1456-749d-95db-52eea9b75d1c, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,000-gas proof ecrecover; callback sender only Oraclize, failed proof reverts, only success branch pays, senders silent."
  claims: "fb255f2b9190626c41015d48a02c9d0bf8c27408ca5950f484c098ca1de7a68a"
related:
- luckystrike-56c66952-fixed-gas-recovery
---

## What happens

LuckyStrike pays its jackpot pools only through an Oraclize callback whose proof check has 3,000 gas: enough warm, not 5,900 cold. Only Oraclize's callback address sends it, so players cannot warm the signers, and a failed proof reverts. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xf60061c4b73e82bc7237735e3f17f3fad05ad0c9#code) reverts on a failed proof; only Oraclize's callback address may call it, and only the success branch pays a jackpot pool to its winner.

## Reviewer notes

### Mechanism

The same code family as 0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c (code hash 0x117063106fb4081e9529c9c7b13f6d6e1ae30700e7416ec60d2b1b995841846c), whose reviewed card (luckystrike-56c66952-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check s1 and what rests on it (whose), because it gives FAIL: 0.
- Left out here: check s2 and what rests on it (whose), because it gives FAIL: 0.
- Left out here: check s3 and what rests on it (whose), because it gives FAIL: 0.
- Left out here: check s4 and what rests on it (whose), because it gives FAIL: 0.
- Left out with those parts: check play.

### History
- 2026-12-28: back to candidate: a copy card that lacks its parent's `whose` is a candidate (COPIES-FOLLOW-PARENT). It is confirmed again once it carries the parent's `whose` and a new stamp.

- 2026-12-20: Written by script from the reviewed card of the same code (luckystrike-56c66952-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
