---
id: contract-8c33d309-custody-wallets-fixed-signers
format: 2
title: Multisig with fixed owners locks funds if three owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first move the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c33d309157553d69413d98ea853424689c0c2b1#code
  copies: 2
  family: 051d356810ecba1609f75aab780c552a
  upgradeable: 'no'
value:
  usd: 9739334
  basis: held
activity:
  txs_90d: 23
impact: funds-locked
action: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  has: 80632f54bf6e1461005a57806342cde4e8146100975780635bebe4ee146100c25780637ecebe00146100eb578063daccfbb41461012857610055565b
  says: 'the code has five functions: isOwner, threshold, execute, nonces and fullNonce, then the fallback'
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  has: 5b6020604051602081039080840390855afa1580156106de573d6000803e3d6000fd5b
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notenough
  bytecode: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  has: 6e6f7420656e6f756768207369676e617475726573
  says: execute reverts 'not enough signatures' below the threshold
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: exectx
  tx: '0x9801db4c1bea500941282bd104d204aed0e8797554021bc92cd2817bf8bf5e69'
  to: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  ok: true
  says: a signed execute on this wallet succeeded in June 2023
  for:
  - action
  - evidence-2
  - justification
- id: own1
  call: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  fn: isOwner(address)(bool)
  args:
  - '0x173164d6e04410ac2fb941a64e83174bfb7801fd'
  is: true
  says: 0x1731…01fd is an owner
  for:
  - evidence-2
- id: own2
  call: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  fn: isOwner(address)(bool)
  args:
  - '0x44a7f1eb0ff6b13a98b2975fa066b74719db954f'
  is: true
  says: 0x44a7…954f is an owner
  for:
  - evidence-2
- id: own3
  call: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  fn: isOwner(address)(bool)
  args:
  - '0xd5b80d80be5182da29ab7a8bc8c754dc72b21da2'
  is: true
  says: 0xd5b8…1da2 is an owner
  for:
  - evidence-2
- id: own4
  call: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  fn: isOwner(address)(bool)
  args:
  - '0x44839f3779c551e763ba5c46e7b3ee7e7d7a616d'
  is: true
  says: 0x4483…616d is an owner
  for:
  - evidence-2
- id: own5
  call: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  fn: isOwner(address)(bool)
  args:
  - '0xf514a2a0bf2198f3f1b83f1197860ee5a64b7eb6'
  is: true
  says: 0xf514…7eb6 is an owner
  for:
  - evidence-2
- id: c1
  code: '0x173164d6e04410ac2fb941a64e83174bfb7801fd'
  is: empty
  says: owner 0x1731…01fd has no code
  for:
  - evidence-2
- id: c2
  code: '0x44a7f1eb0ff6b13a98b2975fa066b74719db954f'
  is: empty
  says: owner 0x44a7…954f has no code
  for:
  - evidence-2
- id: c3
  code: '0xd5b80d80be5182da29ab7a8bc8c754dc72b21da2'
  is: empty
  says: owner 0xd5b8…1da2 has no code
  for:
  - evidence-2
- id: c4
  code: '0x44839f3779c551e763ba5c46e7b3ee7e7d7a616d'
  is: empty
  says: owner 0x4483…616d has no code
  for:
  - evidence-2
- id: c5
  code: '0xf514a2a0bf2198f3f1b83f1197860ee5a64b7eb6'
  is: empty
  says: owner 0xf514…7eb6 has no code
  for:
  - evidence-2
- id: owner-check
  bytecode: '0x8c33d309157553d69413d98ea853424689c0c2b1'
  has: 8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611801561076d57506000808273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff165b61077657600080fd5b
  says: each recovered signer must be a stored owner, in ascending order, else the call reverts
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-8c33d309, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1 check invalidsig is false: a recovered non-owner reverts with no reason (owner check
    at 0x6eb-0x776); ''invalid signatures'' is the v/r/s length mismatch. Replace it with the owner-check bytecode;
    the card''s sentences stand. (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified custody wallet: a call needs three ECDSA signatures from owners fixed at deployment
    (no setter, no upgrade, no ERC-1271), so the funds lock if fewer than three owners can still sign. Re-rated
    HIGH to INFORMATIONAL, PQ-17: a key holder must move its own account to real code before anything breaks. Candidate
    (bytecode); only five owners are known from past recoveries, the full list is a question on the card. Refuter
    agreed with the sentences, pattern and rating and objected to one check: ''invalid signatures'' is the length-mismatch
    error, a non-owner reverts without a reason; the reader replaced check invalidsig with the refuter''s owner-check
    bytecode.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The caller using its own nonce can have three owners' wallets vouch for the ordered signatures before execute in the same transaction."
related: []
---

## What happens

This wallet runs a call only when three of its owners sign it with ECDSA. No function changes the owners or the threshold. An owner whose account takes real code stops counting; if fewer than three owners can still sign, the funds are locked. An EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x8c33d309157553d69413d98ea853424689c0c2b1#code) recovers each signature with ECDSA and requires an owner, with three signatures.
- [A signed call in June 2023](https://etherscan.io/tx/0x9801db4c1bea500941282bd104d204aed0e8797554021bc92cd2817bf8bf5e69) succeeded; five owners it recovered have no code at the block.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The dispatcher has five functions: isOwner (0x2f54bf6e), threshold (0x42cde4e8), execute (0x5bebe4ee), nonces (0x7ecebe00) and fullNonce (0xdaccfbb4). execute checks the caller's nonce and the gas price, requires at least threshold signatures ('not enough signatures'), sends each to the ecrecover precompile with all remaining gas (STATICCALL at 0x6ce), and requires each recovered address to be greater than the previous one and marked in the owner mapping at slot 0 ('invalid signatures'). It then increments the caller's nonce (the only SSTORE, at 0x36e) and makes the call. Owners and threshold are set at deployment only: no function writes them, and the code has no DELEGATECALL.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither ERC-1271 selector is in the code; the only static call is the recovery.
- Ruled out: a way to replace owners, change the threshold or upgrade: the five functions write only the caller's nonce; no delegatecall, no proxy.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: owners already with code: the five recovered owners have no code and nonce 0 at the block.
- Ruled out: the copy: one more address runs this code; this card covers this address only.

### Questions

- How many owners does this wallet have? The owner mapping (slot 0) can only be listed from the deployment transaction; five are known from recoveries.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
