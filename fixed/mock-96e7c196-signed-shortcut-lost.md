---
id: mock-96e7c196-signed-shortcut-lost
format: 2
title: Holders of the mock token whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops, for a holder who moves to real code; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  name: mock
  code: verified
  code_url: https://etherscan.io/address/0x96e7c196d09c771c21e4a13864ce0c4f90209fc9#code
  copies: 6
  family: 836e9c456fabbc5650e3d4af6a34700c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  fn: name()(string)
  is: mock
  says: the token is named mock
  for:
  - what
- id: ecrecover
  source: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  file: lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: recover
  source: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  file: lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit sets an allowance only when the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  file: lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: mint
  source: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  file: src/mock.sol
  lines:
  - 9
  - 16
  has: require(msg.sender == address(rover), "403"); _;
  says: mint and burn are open only to rover, and mint credits the caller
  for:
  - what
- id: rover
  storage: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  slot: '0x6'
  is: '0x000000000000000000000000ec48a5703f75bfe2354b7b9a229627fd32c1696e'
  says: rover is 0xec48...696e
  for:
  - what
- id: rover-code
  code: '0xec48a5703f75bfe2354b7b9a229627fd32c1696e'
  is: contract
  says: rover is a contract
  for:
  - what
- id: supply
  call: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: approval-log
  logs: '0x96e7c196d09c771c21e4a13864ce0c4f90209fc9'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 24477033
  to: 24477033
  count: 1
  has: ec48a5703f75bfe2354b7b9a229627fd32c1696e
  says: one Approval by the rover contract at block 24,477,033
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The ''mock'' token of an unverified contract named rover: ECDSA-only permit, supply 0. PQ-19, INFORMATIONAL.
    The refuter was unsure whether anyone but rover can ever hold it, and found nothing else wrong. Answered by
    the reader: the full logs show no transfer ever, but rover''s code is unverified, so it cannot be shown that
    nobody will hold it. An address that holds nothing is filed like any other, so the card stays.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. Supply zero and the only minter are read."
  claims: "b96c5c6c092edbf5cd0dc9c1e3fb448dd8bc5113e6d52d068af176d97bab057a"
related: []
---

## What happens

This mock token lets a holder approve a spender by ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. It has no supply at the block; only one contract can mint, to itself.

## Evidence

- [permit](https://etherscan.io/address/0x96e7c196d09c771c21e4a13864ce0c4f90209fc9#code) recovers the signer with ecrecover and requires it to be the owner named in the call.
- [approve](https://etherscan.io/address/0x96e7c196d09c771c21e4a13864ce0c4f90209fc9#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

mock (src/mock.sol) extends solmate ERC20. permit (ERC20.sol lines 116-160) builds the EIP-712 Permit digest, calls the ecrecover precompile with all gas (line 130) and requires the result to be nonzero and equal to owner (line 154), then sets the allowance. There is no ERC-1271 path. approve (lines 68-74) sets msg.sender's allowance with no signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit fails for it; approve still works; an EIP-7702 delegation still recovers. mint and burn (mock.sol lines 15-20) are onlyVogue: msg.sender must equal rover (storage slot 6, 0xec48...696e, a contract), and mint credits msg.sender, so new tokens go only to that contract. totalSupply is 0 at the block. The only Approval log is the rover contract approving another contract for the maximum amount at block 24,477,033.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: permit calls ecrecover only (lines 130-154) and the code has no isValidSignature selector.
- Ruled out: a fixed gas amount: Solidity's ecrecover built-in forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature rechecked later: permit checks the signature in the same call that sets the allowance.
- Ruled out: a proxy or upgrade path: the scaffold found no proxy slots, no DELEGATECALL and no upgrade selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
