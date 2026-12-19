---
id: x2y2-r1-74312363-rotate-signer-before-migrating
format: 2
title: X2Y2 exchange signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a platform signer's account takes real code; the owner can then add a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74312363e45dcaba76c59ec49a7aa8a65a67eed3'
  name: X2Y2_r1
  label: 'X2Y2: Exchange'
  code: verified
  code_url: https://etherscan.io/address/0x6d7812d41a08bc2a910b562d8b56411964a4ed88#code
  proxy_of: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  copies: 2
  family: 0181b019b5d268b2e3a49c2f7f8c8e2e
  upgradeable: 'yes'
  admin: '0xf7735e2c7120c420ff3b619c66b763d2287165cb'
value:
  usd: 1539
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with updateSigners before moving any signer's account to real code.
evidence_level: source
checks:
- id: input-sig
  source: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  file: contracts/X2Y2_r1.sol
  lines:
  - 480
  - 481
  has: require(signers[signer], 'Input signature error');
  says: the run input's signature is recovered with ECDSA and must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: cancel-sig
  source: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  file: contracts/X2Y2_r1.sol
  lines:
  - 134
  - 135
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: cancel recovers the signature with ECDSA and requires a stored signer
  for:
  - evidence-1
  - what
- id: signers-map
  source: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  file: contracts/X2Y2_r1.sol
  line: 62
  has: mapping(address => bool) public signers;
  says: signers are a stored mapping
  for:
  - what
- id: rotate
  source: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  file: contracts/X2Y2_r1.sol
  lines:
  - 95
  - 106
  has: function updateSigners(address[] memory toAdd, address[] memory toRemove)
  says: the owner adds and removes signers
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: rotate-fn
  selector: '0x6d7812d41a08bc2a910b562d8b56411964a4ed88'
  fn: updateSigners(address[],address[])
  says: the code that runs has updateSigners
  for:
  - action
- id: owner
  call: '0x74312363e45dcaba76c59ec49a7aa8a65a67eed3'
  fn: owner()(address)
  is: '0x5D7CcA9Fb832BBD99C8bD720EbdA39B028648301'
  says: the exchange's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: threshold
  call: '0x5d7cca9fb832bbd99c8bd720ebda39b028648301'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe needing 2 signatures
  for:
  - evidence-2
- id: paused
  call: '0x74312363e45dcaba76c59ec49a7aa8a65a67eed3'
  fn: paused()(bool)
  is: false
  says: the exchange is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74312363, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the exchange is dormant (0 transactions in the 90 days to the block, last recovery at
    block 22,410,627) though unpaused with signer 0x67E2…71C4 still stored; the card should say it is idle and the
    notice applies if the owner Safe restarts it'
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: X2Y2 exchange (verified, upgradeable proxy): trades settle and listings cancel only with an ECDSA
    signature from a stored platform signer, with no ERC-1271 path. Only the owner, a 2-of-3 Safe, can change the
    signer set (updateSigners). Re-rated LOW -> INFORMATIONAL PQ-17. Not paused; signer 0x67e2…71c4 is stored. The
    refuter disagreed only because the card does not call the exchange idle (no call in 90 days, last recovery at
    block 22,410,627). The reader keeps the card as written: its header shows the 90-day activity, and a stored,
    unpaused signer path is in use. Candidate: the full signer set needs the EvSigner logs. The users'' own order
    signatures are the other row on this address.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: run and cancel need ECDSA by a stored signer (X2Y2_r1.sol:480-481,134-135); signers set only by onlyOwner updateSigners (95-106); owner is a 2-of-3 Safe at the block"
  claims: "03956f4d229c4cffad2ccc4fbdd3255bff8a17fb4a967cc28c95a2dc82d5f7eb"
related: []
---

## What happens

The X2Y2 exchange settles trades and cancels listings only when one of its stored platform signers signs the input with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [run and cancel](https://etherscan.io/address/0x6d7812d41a08bc2a910b562d8b56411964a4ed88#code) recover the input signature with ECDSA and require it to be a stored signer.
- [updateSigners](https://etherscan.io/address/0x6d7812d41a08bc2a910b562d8b56411964a4ed88#code) lets the owner, a 2-of-3 Safe, add and remove signers.

## Reviewer notes

### Mechanism

This proxy runs X2Y2_r1. run() requires msg.sender to be the trade's user, then _verifyInputSignature (lines 478-482) recovers the platform's signature over the shared input and details and requires signers[signer]. cancel() (lines 125-144) does the same for listing cancellations. signers is a mapping (line 62) set only by updateSigners (lines 95-108, onlyOwner). The owner at the block is a Safe with threshold 2 of 3 owners. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyInputSignature and cancel call ECDSA.recover only (lines 134-135, 480-481).
- Ruled out: a closed path: paused() is false at the block and the owner Safe has three owners and threshold 2.
- Ruled out: the order signature of the trade's user (lines 484-512) is a separate issue (the user's own signature) and is another row on this address.

### Questions

- Which addresses are in signers at the block? Only EvSigner logs show it, and whether any of them already holds real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
