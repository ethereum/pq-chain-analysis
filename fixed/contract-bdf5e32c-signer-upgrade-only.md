---
id: contract-bdf5e32c-signer-upgrade-only
format: 2
title: Operator submissions stop once that operator's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Each operator submits its own ECDSA-signed record; the committee follow-up call is unconfigured and
  currently a no-op.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  code: decompiled
  code_url: code/0x56a3b867c532ff473e95fa1fec0e7a943bdd9a72cb9e411d4326394533a0a7a4.sol
  proxy_of: '0xfdfc25e2986d7f246fddfdd641b51238c44c4658'
  copies: 6
  family: 3afcb2ec93884c6c52206ee9cd0032a5
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 190
impact: liveness
evidence_level: bytecode
checks:
- id: threshold
  call: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  fn: committeeThreshold()(uint256)
  is: 2
  says: two signatures are required
  for:
  - evidence-1
- id: quorum
  call: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  fn: withdrawalQuorum()(uint256)
  is: 2
  says: the withdrawal quorum is also two
  for:
  - evidence-1
- id: op0
  call: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  fn: operators(uint256)(address)
  args:
  - 0
  is: '0x4319530784947b96f95f78e20a25d66729da39ce'
  says: operator 0
  for:
  - what
- id: op1
  call: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  fn: operators(uint256)(address)
  args:
  - 1
  is: '0xed3e8c32551fee5fa2f0b535889e9460327830ae'
  says: operator 1
  for:
  - what
- id: op2gone
  call: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  fn: operators(uint256)(address)
  args:
  - 2
  reverts: true
  says: there is no third operator
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0xa2a849c2f220ee41b725d8077286b807a8e74c8a'
  has: 6060526020600160805f825afa
  says: the delegate reads the hash and v/r/s, then calls the ecrecover precompile (address 1)
  for:
  - evidence-2
  - justification
  - what
- id: isoperator
  bytecode: '0xa2a849c2f220ee41b725d8077286b807a8e74c8a'
  has: 825f52600660205260ff60405f205416156106eb
  says: the recovered address keys the isOperator map at slot 6 and must be set
  for:
  - evidence-2
  - justification
  - what
- id: recordslot
  bytecode: '0xa2a849c2f220ee41b725d8077286b807a8e74c8a'
  has: 825f52600d60205260405f2054808211156106d557505f838152600d6020526040902055
  says: the recovered address keys a per-operator record map at slot 0x0d
  for:
  - justification
- id: followupgate
  bytecode: '0xa2a849c2f220ee41b725d8077286b807a8e74c8a'
  has: 600f5491936001600160a01b03909216928315610cd257
  says: the follow-up step reads an address from slot 0x0f and branches on whether it is set
  for:
  - justification
  - what
- id: followupslot
  storage: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  slot: '0xf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the follow-up's target slot is unset at the block
  for:
  - notes
- id: no1271
  selector: '0xa2a849c2f220ee41b725d8077286b807a8e74c8a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the payout's delegate never asks a signer through ERC-1271
  for:
  - evidence-2
  - what
- id: dd1271
  bytecode: '0xfdfc25e2986d7f246fddfdd641b51238c44c4658'
  has: 873b156151435750936064938a80948a9b9c9460209b9a9998630b135d3f60e11b8a525260408a52523701915afa9051630b135d3f60e11b14169056
  says: a separate function checks the signer's code size and, if nonzero, calls isValidSignature instead of ecrecover
  for:
  - evidence-3
- id: upgradesel
  selector: '0xfdfc25e2986d7f246fddfdd641b51238c44c4658'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation exposes an upgrade function
  for:
  - notes
- id: proxykind
  storage: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fdfc25e2986d7f246fddfdd641b51238c44c4658'
  says: the EIP-1967 implementation slot
  for:
  - notes
- id: pendinggate
  bytecode: '0xfdfc25e2986d7f246fddfdd641b51238c44c4658'
  has: 6019546001600160a01b03168015908115611e42575b50611e33
  says: upgradeToAndCall requires its argument to equal the value in a pending-implementation slot
  for:
  - notes
- id: pendingslot
  storage: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  slot: '0x19'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pending-implementation slot is unset at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdf5e32c-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: upgradeToAndCall reverts while pending slot 0x19 is zero. The slot is written only on
    the 0f60e014 path after a stored-record check, so the card must name that step and who can complete it (not
    established) (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified upgradeable contract: function 4178bf52 records each operator''s own ECDSA-signed
    submission (the delegate 0xa2a849 has no ERC-1271 path); a follow-up call is gated on slot 0x0f, zero at the
    block, so nothing of value moves today; an operator with real code stops submitting. Re-rated HIGH to INFORMATIONAL,
    PQ-17, liveness. Three refuter rounds; the last objected only that upgradeToAndCall reverts while the pending
    slot 0x19 is zero, so the reader made the action a question (who completes the 0f60e014 step). Candidate.'
related: []
---

## What happens

A committee function lets each operator submit its own ECDSA-signed record through a delegate contract, checked against the operator list. An operator moving to real code stops submitting; a 7702 delegation still recovers. The committee follow-up call is unconfigured, a no-op today.

## Evidence

- [Bytecode](https://etherscan.io/address/0xbdf5e32c9b525e7dceaada11da50037274125f16#code): committeeThreshold and withdrawalQuorum both read 2, and operators(2) reverts: exactly two operators.
- [Bytecode](https://etherscan.io/address/0xa2a849c2f220ee41b725d8077286b807a8e74c8a#code): the delegate recovers one ECDSA signature per call, checks isOperator, and records it; no ERC-1271 call appears there.
- [Bytecode](https://etherscan.io/address/0xfdfc25e2986d7f246fddfdd641b51238c44c4658#code): a separate function already asks a signer with code through ERC-1271.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, implementation 0xfdfc25e2986d7f246fddfdd641b51238c44c4658) delegatecalls selector 0x4178bf52 into 0xa2a849c2f220ee41b725d8077286b807a8e74c8a. Each call recovers one 65-byte signature with the ecrecover precompile (pc 1494-1507), checks the recovered address against the operator map at slot 6 (pc 1542-1562), and records the submission into a per-operator map at slot 0x0d (pc 1563-1598); no ERC-1271 call exists in this delegate. A loop then checks whether every operator's own record agrees (pc 1619-1692) before a follow-up step runs. That follow-up reads an address from slot 0x0f (pc 2485) and skips its external call entirely when that slot is zero (pc 2502-2507); it is zero at the block, so the follow-up is a no-op today. committeeThreshold() and withdrawalQuorum() both read 2, and operators(2) reverts, so exactly 2 operators exist, both plain accounts today (nonces 86 and 80). Separately, the implementation's own dd8ed530 function already checks EXTCODESIZE and, for a code-bearing signer, calls isValidSignature (selector 0x1626ba7e) instead of ecrecover. The implementation exposes upgradeToAndCall (selector 0x4f1ef286), gated on a pending-implementation slot (0x19) that is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a payout: the delegate's only external call is gated on slot 0x0f, which is zero at the block, so the call is skipped; nothing of value moves through this function today.
- Ruled out: an ERC-1271 fallback in this delegate: it only calls the ecrecover precompile (pc 1494-1507); no isValidSignature selector appears there.
- Ruled out: the dossier's replay 0xce9c94f3b4f86d5698b962f5c97df07fb4eda9717d322743ffd1e8d65345f99f, which reverts when its signer is delegated: it calls selector 0xdd8ed530, a different function whose own EXTCODESIZE-gated ERC-1271 check is what the replay exercises; it is not evidence about selector 4178bf52.
- Ruled out: a one-step upgrade right now: upgradeToAndCall requires its argument to match a pending-implementation slot that is zero at the block (pc 7548-7560).

### Questions

- Who can complete the step that writes the pending-implementation slot 0x19 (the 0f60e014 path, after a check against a stored record)? upgradeToAndCall reverts while that slot is zero, as it is at the block, so the fix path is not yet established. Which account may set the follow-up's slot 0x0f? Event logs on this contract would show both.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
