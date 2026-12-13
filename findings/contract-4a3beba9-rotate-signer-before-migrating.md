---
id: contract-4a3beba9-rotate-signer-before-migrating
format: 2
title: Signer set checker needs its signers to rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  code: bytecode
  code_url: https://etherscan.io/address/0x4a3beba987688c6bbcb5642d7034dcc7161f08cd#code
  copies: 4
  family: afc7277cc781887c4e1ade6de028aec5
  upgradeable: 'no'
  admin: '0xd622a0dbf1b6aab919fda85182a669653d3e1448'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner replace a signer key with setSigner before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  has: 60015afa
  says: the code staticcalls the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  has: 1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  selector: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  fn: setSigner(address,bool)
  says: the contract has setSigner(address,bool)
  for:
  - action
  - justification
  - what
- id: ownergate
  bytecode: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  has: 5b5f546001600160a01b0316330361038457565b
  says: the shared guard lets only the address in slot 0 through
  for:
  - action
  - what
- id: owner
  call: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  fn: owner()(address)
  args: []
  is: '0xd622A0DBf1b6AaB919fDA85182a669653d3E1448'
  says: the owner is a contract address
  for:
  - action
  - justification
  - what
- id: threshold
  call: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  fn: threshold()(uint256)
  args: []
  is: '2'
  says: the threshold is 2
  for:
  - what
- id: count
  call: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  fn: signerCount()(uint256)
  args: []
  is: '2'
  says: two signers are stored
  for:
  - what
- id: idle-count-same
  call: '0x4a3beba987688c6bbcb5642d7034dcc7161f08cd'
  fn: signerCount()(uint256)
  args: []
  is: '2'
  at: 26300000
  says: signer count is 2 also at an earlier block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a3beba9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: add a sentence that the verifier looks idle: 0 calls in 90 days, signerCount unchanged at an
    earlier block (check idle-count-same) (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter objected that the card did not say the verifier looks idle (0 transactions in 90 days,
    signer count unchanged at block 26,300,000): the sentence and its check were added. Afterwards the no1271 check
    was corrected (its hex ''absent'' was ignored by verify.py); my scan of the runtime code finds no 0x1626ba7e
    or shifted form of it.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover staticcall (60015afa) with no 1626ba7e selector, and setSigner gated to the slot-0 owner (ownergate, owner checks), fit PQ-17; state read as dormant."
  claims: "79ba114c663fd2ccccf1e4e68d24856166111d83df04ce85960a0b3dd7446d7e"
related: []
---

## What happens

This contract checks bundles of ECDSA signatures against a stored signer set. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace signers. The set is unchanged since block 26,300,000 and nobody called it in 90 days.

## Evidence

- [Runtime code](https://etherscan.io/address/0x4a3beba987688c6bbcb5642d7034dcc7161f08cd#code) is unverified; it calls the ecrecover precompile and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified 2,239-byte runtime. verify(bytes32,bytes[]) and requireQuorum(bytes32,bytes[]) run a STATICCALL to address 1 with all gas (60 01 5a fa) and compare the recovered address with the isSigner set; no EXTCODESIZE-gated ERC-1271 path and the selector 0x1626ba7e is absent. setSigner(address,bool) and setThreshold(uint8) start with the owner check at 0x705 (CALLER equals slot 0). Slot 3 packs signerCount 2 and threshold 2. Owner is a contract with code. Judged from bytecode and selector names only.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the runtime.
- Ruled out: ETH held: the contract holds none at the block.
- Ruled out: the dossier shows no call in the last 90 days; not stated on the card because no check backs it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
