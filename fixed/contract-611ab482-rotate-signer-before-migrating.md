---
id: contract-611ab482-rotate-signer-before-migrating
format: 2
title: Operator key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the operator's account takes real code; the owner can then replace the key with setOperator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  code: bytecode
  code_url: https://etherscan.io/address/0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
value:
  usd: 947
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the operator key with setOperator before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: isval
  selector: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 signature checks
  for:
  - what
- id: recover
  bytecode: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile at address 1
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  has: 5b5f612da8838361314f565b73ffffffffffffffffffffffffffffffffffffffff81165f9081526002602052604090205490915060ff16610dbd57
  says: the recovered address is looked up in the mapping at slot 2 and its low byte must be set
  for:
  - evidence-1
  - justification
  - what
- id: isop
  call: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  fn: isOperator(address)(bool)
  args:
  - '0xdd5ceab2c1a491f66535ead5426032d70a846490'
  is: true
  says: 0xdd5c...6490 is a stored operator
  for:
  - evidence-2
  - what
- id: opslot
  storage: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  slot: '0x5f9cd58aee031446ab0ca2e85c518eb552f3abb52423b76d84e2de91b7fe7d36'
  is: 1
  says: the slot-2 mapping entry of that operator is 1, the same table the signature check reads
  for:
  - evidence-1
- id: opset
  logs: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  topic: '0x1a594081ae893ab78e67d9b9e843547318164322d32c65369d78a96172d9dc8f'
  from: 25823422
  to: 25823422
  topics:
  - '0x000000000000000000000000dd5ceab2c1a491f66535ead5426032d70a846490'
  min: 1
  says: OperatorSet for that address was logged in the deployment block
  for:
  - evidence-2
- id: opcode
  code: '0xdd5ceab2c1a491f66535ead5426032d70a846490'
  is: empty
  says: 'the operator''s account has no code: an ECDSA key controls it'
  for:
  - evidence-2
  - what
- id: setop
  selector: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  fn: setOperator(address,bool)
  says: the code has a setter for the operator table
  for:
  - action
  - justification
- id: onlyowner
  bytecode: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  has: 5b611c7d612d4b565b610bfa828261305956
  says: setOperator's entry first runs the check 0x2d4b
  for:
  - action
  - justification
- id: ownerchk
  bytecode: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  has: 5b5f5473ffffffffffffffffffffffffffffffffffffffff163314
  says: that check requires the caller to equal the address in storage slot 0
  for:
  - action
  - justification
- id: owner
  call: '0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownersafe
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe multisig with a threshold of 2
  for:
  - action
  - justification
- id: ownerlive
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: nonce()(uint256)
  is: 18
  says: the owner Safe has executed 18 transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-611ab482, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'agree: none that break the card; note, not an objection: the contract is quiet (WETH 0.301 unchanged and
    no owner Safe transaction since block 25,945,499; checks weth-before, owner-nonce-before) while the operator
    key stays active (op-nonce-before)'
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Operator key must be rotated before its account takes real code. This contract answers ERC-1271 checks
    by recovering an ECDSA signer and accepting it if it is a stored operator. An operator whose account takes real
    code is no longer accepted; an EIP-7702 delegation keeps working. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating),
    impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers via ecrecover and requires a slot-2 operator, no signer call; owner-only setOperator (Safe, threshold 2) rotates it; operator has no code."
  claims: "8a394fe28a7edb345f1fd208666aa9819649c7f03411af9355409c0b499a9e18"
related: []
---

## What happens

This contract answers ERC-1271 checks by recovering an ECDSA signer and accepting it if it is a stored operator. An operator whose account takes real code is no longer accepted; an EIP-7702 delegation keeps working.

## Evidence

- [The contract code](https://etherscan.io/address/0x611ab4828a2114f0af2da11c9427d9ad11bbbe8f#code) looks the recovered signer up in its operator table and refuses it if unset.
- [Operator 0xdd5c…6490](https://etherscan.io/address/0xdd5ceab2c1a491f66535ead5426032d70a846490) is set and has no code, so an ECDSA key controls it.

## Reviewer notes

### Mechanism

Decompiled and read from bytecode (unverified). isValidSignature(bytes32,bytes) (selector 1626ba7e) takes a signature of 66 bytes (type byte 1 plus 65) or 130 bytes, recovers the signer with the ecrecover precompile through an OpenZeppelin-style tryRecover, and requires the recovered address to be set in the mapping at storage slot 2 (isOperator reads the same slot); the longer form also checks a deadline and an optional second address. There is no call to the signer, so no ERC-1271 fallback. setOperator(address,bool) writes that mapping and starts with the owner check (storage slot 0 == msg.sender). The owner is a Safe proxy. The operator 0xdd5c... was set in the deployment block; later changes were not scanned.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer-code check or an ERC-1271 call on the signer: the only STATICCALLs are the precompile, a balanceOf read and two reads of configured addresses.
- Ruled out: a direct call by the operator that does the same as its signature: operators also call other functions directly (the decompiled code gates six on the operator table), but none authorises an order by signature, so the signed path is not duplicated and this is not a lost shortcut.
- Ruled out: operators set after the deployment block, and any removal: needs logs over a wide range, not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
