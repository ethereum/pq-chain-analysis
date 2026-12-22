---
id: feecollector-862268aa-signed-shortcut-lost
format: 2
title: '1inch FeeCollector: owner with real code loses ERC-1271 signing'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code, and the owner can still move every asset
  by direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb'
  name: FeeCollector
  code: verified
  code_url: https://etherscan.io/address/0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 33
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the owner's direct calls (arbitraryCalls, rescueEther) instead of signatures once its account takes
  real code.
evidence_level: source
checks:
- id: isv
  source: '0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb'
  file: contracts/FeeCollector.sol
  line: 23
  has: if (ECDSA.recover(hash, signature) == _OWNER)
  says: ERC-1271 answer rests on ECDSA recovery of the owner
  for:
  - evidence-1
  - justification
  - what
- id: imm
  source: '0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb'
  file: contracts/FeeCollector.sol
  line: 11
  has: address private immutable _OWNER;
  says: owner fixed in code
  for:
  - evidence-1
  - what
- id: onlyowner
  source: '0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb'
  file: contracts/FeeCollector.sol
  line: 18
  has: if(msg.sender != _OWNER) revert OnlyOwner();
  says: owner acts by direct call
  for:
  - justification
  - whose
- id: arb
  source: '0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb'
  file: contracts/BalanceManager.sol
  line: 45
  has: function arbitraryCalls(address[] calldata targets, bytes[] calldata arguments, uint256[] calldata values)
    public payable onlyOwner
  says: owner can make any call
  for:
  - action
  - justification
  - what
- id: rescue
  source: '0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb'
  file: contracts/BalanceManager.sol
  lines:
  - 203
  - 204
  has: 'payable(msg.sender).call{value: address(this).balance}'
  says: owner takes the ETH
  for:
  - action
  - justification
  - what
  - whose
- id: okey
  bytecode: '0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb'
  has: a98f85f55f259ef41548251c93409f1d60e804e4
  says: the owner address is in the code
  for:
  - action
  - what
- id: onon
  nonce: '0xa98f85f55f259ef41548251c93409f1d60e804e4'
  min: 12906
  says: owner key is live
  for:
  - action
- id: ocode
  code: '0xa98f85f55f259ef41548251c93409f1d60e804e4'
  is: empty
  says: owner has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-862268aa, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FeeCollector: ERC-1271 approval rests on an owner key fixed in the code (constructor immutable);
    the owner moves everything by direct calls. Used on its own (it holds its own 0.0181 ETH; its immutable owner
    is not an initializer template); proxy 0x1fd60200 runs the same code and needs its own row. Moved to signed-shortcut-lost,
    PQ-19, INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

The FeeCollector answers ERC-1271 checks with yes only when an ECDSA signature recovers to its owner, fixed in the code. If the owner's account takes real code, those signatures stop working; an EIP-7702 delegation keeps working. The owner still moves its ETH and tokens by direct calls.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x862268aae81a90e7976a4b4eeecef6c1fb08bfdb#code) compares ECDSA.recover with the immutable _OWNER.

## Reviewer notes

### Mechanism

isValidSignature (FeeCollector.sol line 23) returns the magic value only when ECDSA.recover(hash, signature) equals the immutable _OWNER (lines 11, 14). onlyOwner (line 18) checks msg.sender == _OWNER, so the owner can call arbitraryCalls (BalanceManager line 45), transfer and rescueEther (lines 203-204, full-gas call) directly. _OWNER is the EOA 0xa98f…04e4 (in the bytecode, nonce 12,906).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Locked funds: every asset exit is an owner direct call, not a signature.
- Ruled out: Proxy 0x1fd60200157d4df058acfbf3203c9092fca34ec4 points its EIP-1967 slot at this code and shares the same immutable owner; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
