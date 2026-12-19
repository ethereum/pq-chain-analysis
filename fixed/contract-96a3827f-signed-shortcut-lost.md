---
id: contract-96a3827f-signed-shortcut-lost
format: 2
title: The owner's signatures for this contract stop counting once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code, and the owner keeps a direct call that does what a signature
  would.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  code: bytecode
  code_url: https://etherscan.io/address/0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner key's account takes real code, have that owner act through arbitraryCalls instead of signatures.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  has: 600435815282805260015afa
  says: isValidSignature writes the hash from calldata and calls the ecrecover precompile (address 1) with all remaining
    gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e2016911614
  says: the recovered address is compared with the constant 0x315b47a8c3780434b153667588db4ca628526e20
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  has: 60207f1626ba7e
  says: when the comparison passes, isValidSignature returns the ERC-1271 magic value 0x1626ba7e
  for:
  - what
- id: refuse
  call: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  is: '0xffffffff'
  says: a signature that does not recover the owner is refused
  for:
  - what
- id: eoa
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: the owner 0x315b47a8 has no code at the block
  for:
  - justification
  - what
- id: direct
  selector: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  fn: arbitraryCalls(address[],bytes[])
  says: the contract has a function that makes arbitrary calls
  for:
  - action
  - what
  - whose
- id: callerowner
  bytecode: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e2016330361057d57
  says: direct functions compare msg.sender with the same owner constant and revert otherwise, with no ecrecover
  for:
  - what
  - whose
- id: direct-ok
  call: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  data: '0x1f3177ba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: 0x
  says: arbitraryCalls succeeds when the owner calls it directly (here with no targets), with no signature
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  data: '0x1f3177ba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the same call from another account reverts, so the direct path is the owner's alone
  for:
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-96a3827f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract whose ERC-1271 accepts only the owner 0x315b47a8 written into the code; that
    owner keeps arbitraryCalls by direct call (eth_call checks from it and from another account). Moved from signer-upgrade-only
    to signed-shortcut-lost (PQ-19), INFORMATIONAL from MEDIUM, like 0xd7def2e1. Refuter agrees. Candidate at bytecode
    level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 accepts only constant 0x315b47a8; arbitraryCalls succeeds from it and reverts from others: the direct path PQ-19 names"
  claims: "b3786960498b8c4d6e5d6d1ded5226cd9fb88a8a2654164560bad73bffd5a39b"
related: []
---

## What happens

The contract vouches for a signature by ECDSA only when it recovers one owner address written into its code. If that owner's account takes real code, its signatures stop counting; an EIP-7702 delegation still does. The owner still acts through arbitraryCalls by direct call. It holds no ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0x96a3827fda7385e54c79c52d0aa0980e2a42bbc9#code) recovers the signer with ECDSA and compares it with one owner address held as a constant.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (bytecode 0x1c48) accepts a 65-byte or 64-byte compact signature, rejects a high s, calls the ecrecover precompile (address 1) with all remaining gas (0x1da1-0x1db0), and compares the recovered address with the PUSH32 constant 0x315b47a8c3780434b153667588db4ca628526e20 (0x1cba-0x1cf4). On a match it returns 0x1626ba7e, otherwise 0xffffffff. The same constant gates eleven direct functions on msg.sender (CALLER SUB, revert 0xc2aadfcc at 0x057d), among them arbitraryCalls (0x1ba2), which makes any call from the contract, and rescueEther. The runtime code has no SSTORE, SLOAD or DELEGATECALL, so the owner cannot change without a new deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 call to an owner that has code: isValidSignature makes no call other than to the ecrecover precompile before it answers.
- Ruled out: a setter or an upgrade: the runtime code has no SSTORE, SLOAD or DELEGATECALL opcode, so the owner is a constant.
- Ruled out: the three other addresses written into the code (0x5678a6dd, 0x0f521a9a, 0xa47be2bd) as signers: isValidSignature compares only with 0x315b47a8, and arbitraryCalls and rescueEther revert with 0xc2aadfcc when called from 0x5678a6dd (eth_call at the block).
- Ruled out: a fault at activation: the precompile gets all remaining gas, not a fixed amount, and no other STATICCALL in the code targets address 1.
- Ruled out: a lost path that the owner cannot replace: arbitraryCalls from the owner succeeds at the block with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
