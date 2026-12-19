---
id: contract-7c5fcccd-fixed-gas-recovery
format: 2
title: This idle Fuel rollup's fraud proofs stop working under EIP-8151
status: candidate
severity: CRITICAL
justification: Signature fraud proofs fail from activation day and the code cannot change, so a bad block would
  stand.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Warn users not to deposit to or commit blocks on this rollup after EIP-8151 activates; its code cannot be
  changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  has: 600160206080608084856001610bb8f1151510156118d55760208152602081fd
  says: the call to address 1 with 128 bytes in and 32 out gets a constant 3,000 gas (PUSH2 0bb8), and the code
    reverts when the call fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sum-site
  bytecode: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  has: 615bc98c6121ac565b611891565b14610bf756
  says: a caller of the recovery routine at 0x1891 compares the recovered address with a value from the input proof
    and requires them to be equal
  for:
  - what
- id: witness-proof
  selector: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  fn: proveInvalidWitness(bytes,bytes)
  says: the code answers selector 0x67df9aa7, proveInvalidWitness(bytes,bytes) in the published Fuel source
  for:
  - action
  - what
- id: sum-proof
  selector: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  fn: proveInvalidSum(bytes,bytes)
  says: the code answers selector 0x84e9520c, proveInvalidSum(bytes,bytes) in the published Fuel source
  for:
  - action
  - what
- id: price
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s pinned commit: a successful recovery costs 200 (warm) or 3,100 (cold) gas more
    than 3,000'
  for:
  - what
- id: no-proxy
  storage: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - justification
- id: no-admin
  storage: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: tip
  call: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  fn: blockTip()(uint256)
  is: 0
  says: the rollup's block tip is 0 at the block read
  for:
  - evidence-3
  - what
- id: no-block-1
  call: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  fn: blockCommitment(uint256)(bytes32)
  args:
  - 1
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no block 1 is committed
  for:
  - what
- id: open
  call: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  data: '0xb4cb0fbc00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000401111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: 'commitRoot(bytes32,uint256,uint256,bytes) from a plain account succeeds at the block read: the contract
    still takes transaction roots'
  for:
  - evidence-3
- id: operator
  call: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  fn: operator()(address)
  is: '0x416fd705858c247de79972112974e25bfabb83ca'
  says: operator() returns this address
  for:
  - notes
- id: operator-code
  code: '0x416fd705858c247de79972112974e25bfabb83ca'
  is: contract
  says: the operator address has code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  is: '6000000000000000'
  says: the address holds 0.006 ETH
  for:
  - what
- id: b-anyone
  bytecode: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  has: 6114da6018821515610bf7565b865443116114ea60405183610b5e565b43101615611500576114ff6019853314610bf756
  says: commitBlock requires caller == producer only while number > penalty and number < root's block + a bound;
    otherwise any caller
  for:
  - action
- id: b-subdelay
  call: '0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2'
  fn: SUBMISSION_DELAY()(uint256)
  is: 46522
  says: the producer's exclusive window for a root is 46,522 blocks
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
- who: r-7c5fcccd, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the team cannot retire the rollup or keep blocks out, since any account may commit a
    root older than 46,522 blocks. The action should tell the 0.006 ETH depositor to exit before activation. (the
    card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Fuel v1 rollup, byte-identical runtime to the 0x59bd11f8 template: proveInvalidWitness
    and proveInvalidSum call ecrecover with a constant 3,000 gas and revert when it fails, so under EIP-8151 a block
    that spends funds with a wrong signature can no longer be challenged. PQ-14, CRITICAL: no update path. No block
    was ever committed; it holds 0.006 ETH. Refuter agreed with every part but the action (''retire the rollup''):
    commitRoot and commitBlock stay open to any caller after the producer''s 46,522-block window. Reader replaced
    it with a warning not to deposit or commit blocks after activation, backed by the refuter''s b-anyone and b-subdelay
    checks.'
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the challenger sends proveInvalidWitness or proveInvalidSum and wants it to pass (a failed recovery reverts); it warms the recovered signer''s address with an access list, and the fixed 3,000 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This Fuel rollup recovers signers in its fraud proofs with a fixed 3,000 gas and reverts when that call fails. Once EIP-8151 raises the cost, those proofs revert, so a block that spends funds with the wrong key's signature cannot be challenged. No block was ever committed; it holds 0.006 ETH.

## Evidence

- The [deployed code](https://etherscan.io/address/0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2#code) calls address 1 with a constant 3,000 gas and reverts if the call fails.
- The [contract](https://etherscan.io/address/0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2#code) has no upgrade function and its proxy slots are empty.
- Its [block tip](https://etherscan.io/address/0x7c5fcccd3c94faf14a3a9391a7c52b734ac9fbd2#readContract) is 0; a plain account can still submit a transaction root.

## Reviewer notes

### Mechanism

Unverified code. The runtime is byte-for-byte the code of 0x59bd11f8a5a833f26723d044cbb501a40c9c5e43 (filed card fuel-59bd11f8-fixed-gas-recovery) for its first 23,717 bytes; only the constructor data appended after the code differs (operator 0x416fd705858c247de79972112974e25bfabb83ca, a 1 ETH bond, other delays). The routine at 0x1891 stores the transaction id, v, r, s at memory 0-127 and runs CALL(3000, 0x01, 0, 0, 128, 128, 32) at 0x18c4, reverting if the call fails, else returning mload(128). Its callers sit in proveInvalidWitness(bytes,bytes) and proveInvalidSum(bytes,bytes); the proveInvalidSum site compares the recovered address with the input's owner. The published Fuel v1 source is a lead, matched by the selectors. Under EIP-8151 a recovery that returns an address costs more than 3,000, so the call fails, the routine reverts and both fraud proofs revert for every valid signature. A block that spends an input with a signature of the wrong key then stays unchallenged and becomes final.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 implementation and admin slots are empty and there is no upgradeTo selector; 3,000 is a code literal.
- Ruled out: a handled failure: the routine reverts when the call to address 1 fails.
- Ruled out: a contract closed for good: commitRoot from a plain account still succeeds at the block read, and the operator's address is a contract that could commit.
- Ruled out: use: no transaction called this address in the 90 days before the block read, and no block was ever committed (tip 0, commitment 1 empty).
- Ruled out: the copy at 0x59bd11f8: same code, separate state (tip 3, other operator and holdings); it has its own card.

### Questions

- Whose 0.006 ETH: the deposit logs would show whether a user or the team's own account deposited it; whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
