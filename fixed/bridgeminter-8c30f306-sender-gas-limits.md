---
id: bridgeminter-8c30f306-sender-gas-limits
format: 2
title: Tight-limit bridge mints run out of gas under EIP-8151
status: candidate
severity: LOW
justification: The call needs 109,602 of its 109,756 limit today; the two cold recoveries the change reprices add
  6,200.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  name: BridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0x8c30f3061c736538ba71fd8955ce1a811ed0d668#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the sender of this bridge call, 0xbd590a0d7c6e9654203fe3dae56329d63163b1b3, re-estimate its gas limit
  under EIP-8151.
evidence_level: onchain
checks:
- id: tight
  tx: '0xb83178400cb15adfd4e365e94cc5b355533c4b6c00ca9484a150e90fe4470b5a'
  to: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  ok: true
  says: 'the cited bridge call: limit 109,756, least that passes today 109,602 (eth_call bisect at the block before)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bridgefn
  selector: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  fn: bridge(address,uint256,bytes32,bytes32,bytes,bytes)
  absent: false
  says: the runtime code carries the selector 0x9e07f0db of bridge(address,uint256,bytes32,bytes32,bytes,bytes),
    the call the transaction makes
  for:
  - evidence-1
  - what
- id: twosigs
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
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
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  line: 67
  has: return signer == recoverSigner(messageHash, signedMessage);
  says: each of the two checks recovers its signer from the message and the 65-byte signature
  for:
  - what
- id: precompile
  source: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  file: bridge_minter.sol
  line: 108
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the precompile's ecrecover, with no gas amount fixed by the code
  for:
  - evidence-2
  - what
- id: approver
  storage: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  slot: '0x1'
  is: '0x0000000000000000000000005e86d1c2fc847ec91c48868617f36bf2430e5f4f'
  says: the approver key the first check compares against is 0x5e86d1c2fc847ec91c48868617f36bf2430e5f4f
  for:
  - what
- id: notary
  storage: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  slot: '0x0'
  is: '0x000000000000000000000000e5db4ef2a98d5eb3d157761ffea1b2971ec4b284'
  says: the notary key the second check compares against is 0xe5db4ef2a98d5eb3d157761ffea1b2971ec4b284, a different
    address
  for:
  - what
- id: approver-eoa
  code: '0x5e86d1c2fc847ec91c48868617f36bf2430e5f4f'
  is: empty
  bytes: 0
  says: the approver's account has no code, so under the change its signature still recovers
  for:
  - evidence-3
  - justification
  - what
- id: notary-eoa
  code: '0xe5db4ef2a98d5eb3d157761ffea1b2971ec4b284'
  is: empty
  bytes: 0
  says: the notary's account has no code, so under the change its signature still recovers
  for:
  - evidence-3
  - justification
  - what
- id: sender-eoa
  code: '0xbd590a0d7c6e9654203fe3dae56329d63163b1b3'
  is: empty
  bytes: 0
  says: 'the sender that set the 109,756 limit has no code: the limit is its own choice, not fixed in a relayer'
  for:
  - action
  - what
- id: bridged
  logs: '0x8c30f3061c736538ba71fd8955ce1a811ed0d668'
  topic: '0x48b87fc02925b37a6aefac60c14fa9d8e9988d7dfadf262d4bd845872ca40730'
  from: 26373318
  to: 26373318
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8c30f306-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BridgeMinter, verified source: the cited call 0xb8317840 used 104,626 of 109,756 gas and makes two
    cold recoveries, to the approver in slot 1 (0x5e86) and the notary in slot 0 (0xe5db), both code-free, so 6,200
    gas is added against 5,130 spare and the call as sent fails under EIP-8151 by at least 1,070 (the eth_call bisect
    at block 26,373,317 gives 109,602, a 6,046 shortfall). The published replay record has no run of the transaction
    and none of its 240 transactions calls this address, so the card is a candidate with that under Questions, and
    the failure rests on the spec''s 3,100-per-cold-recovery price plus the receipt and bisect, not a measured run.
    The only fix is the sender''s own gas limit (0xbd59, an EOA); the contract has no owner, admin, pause or setter,
    so its team can change nothing in it. The first refuter proposed exactly this candidate shape and a fresh refuter
    agreed. LOW, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The cited call used 104,626 of 109,756 gas and makes two cold recoveries to the stored keys, so the spec's 6,200 added gas exceeds the 5,130 spare, and the bisect confirms it needs 109,602."
  claims: "e84a8c6167c093c2475bdca35eab7f7f52366bb08cacf9fa1eb3c662caf643ff"
related: []
---

## What happens

BridgeMinter mints when two signatures recover to the approver and the notary it stores. One bridge call used 104,626 of its sender's 109,756 gas limit and needs 109,602 to pass today. Under EIP-8151 its two cold recoveries cost 6,200 more, so it runs out of gas by at least 1,070.

## Evidence

- [The bridge call](https://etherscan.io/tx/0xb83178400cb15adfd4e365e94cc5b355533c4b6c00ca9484a150e90fe4470b5a) used 104,626 of its 109,756 gas limit; the same call needs 109,602 to pass at the block before.
- [bridge_minter.sol](https://etherscan.io/address/0x8c30f3061c736538ba71fd8955ce1a811ed0d668#code) checks one signature against the approver and one against the notary, each with ecrecover (lines 51, 52, 108).
- Both keys, [the approver](https://etherscan.io/address/0x5e86d1c2fc847ec91c48868617f36bf2430e5f4f) and [the notary](https://etherscan.io/address/0xe5db4ef2a98d5eb3d157761ffea1b2971ec4b284), are accounts with no code: only the gas changes.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol lines 43-59) builds the signed message and calls checkEncoding twice (lines 51-52), once with the approver and once with the notary; checkEncoding (61-68) compares the message hash and calls recoverSigner (86-95), which reaches tryRecover (97-114) and ecrecover (108) with all gas. The keys sit in slot 1 (approver 0x5e86d1c2fc847ec91c48868617f36bf2430e5f4f) and slot 0 (notary 0xe5db4ef2a98d5eb3d157761ffea1b2971ec4b284); nothing writes them after the constructor and both accounts have no code. The cited transaction 0xb8317840 (block 26,373,318) is one bridge call (selector 0x9e07f0db) carrying two 65-byte signatures; its receipt shows 104,626 gas used of a 109,756 limit. Bisected by eth_call at block 26,373,317 from the same sender with the same calldata, the least gas that passes is 109,602, 154 below the limit; the gap to the receipt is the refund for clearing the re-entrancy flag. Under EIP-8151 each successful recovery of a cold address costs 3,100 gas more, and neither key is touched before its recovery, so the call needs 6,200 more and cannot fit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the way to the recovery: the code calls ecrecover with all gas and fixes none, so the only limit is the sender's.
- Ruled out: the signer-code variant: both keys are accounts with no code, so under the change their signatures still recover and only the gas changes.
- Ruled out: another signed step in the transaction: its input is one bridge call (selector 0x9e07f0db), and the only recoveries in it are this contract's two.
- Ruled out: a replay to cite: the published record has no line for 0xb8317840 and none of its 240 transactions is a call to this address; this row's dossier carries no scan, so the card rests on the receipt and the eth_call bisect.
- Ruled out: the twin deployment 0xce6e3394, same code and family: the failing call was sent to this address, so the card is here; its own fixed-signer card is separate.
- Ruled out: the fixed keys themselves (approver and notary, no setter): a fixed-signer issue for this address, not this gas card.

### Questions

- This row's dossier lists no replay of 0xb8317840: can its today, eip8151 and eip8151_more_gas runs be attached here? That more gas fixes it rests on the code forwarding all gas to ecrecover, which it does, and no replay of the change itself is in the published record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
