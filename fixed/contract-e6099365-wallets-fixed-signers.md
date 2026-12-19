---
id: contract-e6099365-wallets-fixed-signers
format: 2
title: Multisig with fixed owners locks if three owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until three of its five fixed owners move their accounts to real code; no function replaces
  an owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6099365d67d4230c785d9261a155da74b27a747'
  code: bytecode
  code_url: https://etherscan.io/address/0xe6099365d67d4230c785d9261a155da74b27a747#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move any assets out with three owner signatures before three of the five owners move their accounts to real
  code.
evidence_level: bytecode
checks:
- id: sel-execute
  selector: '0xe6099365d67d4230c785d9261a155da74b27a747'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: the wallet's execute function, which takes v, r and s arrays
  for:
  - action
  - what
- id: ecrecover
  bytecode: '0xe6099365d67d4230c785d9261a155da74b27a747'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notowner
  bytecode: '0xe6099365d67d4230c785d9261a155da74b27a747'
  has: 6002849061011d565b610fda565b1561017c565b61113d57
  says: the recovered address is looked up in the isOwner mapping (slot 2) before the SignerNotOwner revert (selector
    0x51c65eae)
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xe6099365d67d4230c785d9261a155da74b27a747'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xe6099365d67d4230c785d9261a155da74b27a747'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: dispatcher
  bytecode: '0xe6099365d67d4230c785d9261a155da74b27a747'
  has: 80632f54bf6e1461007157806342cde4e81461006c578063a0ab965314610067578063aa5df9e2146100625763affed0e00361000e57
  says: 'the dispatcher knows five selectors: isOwner, threshold, execute, ownersArr and nonce; other calldata reverts'
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xe6099365d67d4230c785d9261a155da74b27a747'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners-len
  storage: '0xe6099365d67d4230c785d9261a155da74b27a747'
  slot: 3
  is: 5
  says: the owners array holds five addresses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner5
  call: '0xe6099365d67d4230c785d9261a155da74b27a747'
  fn: ownersArr(uint256)(address)
  args:
  - 5
  reverts: true
  says: there is no sixth owner
  for:
  - evidence-2
- id: owner0
  call: '0xe6099365d67d4230c785d9261a155da74b27a747'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x1c2d661d959d952048c0b7aa5841cedaf4f4bdcb'
  says: first owner
  for:
  - notes
- id: owner4
  call: '0xe6099365d67d4230c785d9261a155da74b27a747'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0xf083e8c8a561ee373bcc90dab52446e69ad905df'
  says: fifth owner
  for:
  - notes
- id: owner0-code
  code: '0x1c2d661d959d952048c0b7aa5841cedaf4f4bdcb'
  is: empty
  says: the first owner has no code
  for:
  - notes
- id: owner1-code
  code: '0x3bfde25b0f39a15a4e2bcb61eac2a1c97b4842cd'
  is: empty
  says: the second owner has no code
  for:
  - notes
- id: owner2-code
  code: '0xba7d68f3aed42268bd3339af17a9d067866ec087'
  is: empty
  says: the third owner has no code
  for:
  - notes
- id: owner3-code
  code: '0xda80812a37a78ec3e462d183029024a838937a23'
  is: empty
  says: the fourth owner has no code
  for:
  - notes
- id: owner4-code
  code: '0xf083e8c8a561ee373bcc90dab52446e69ad905df'
  is: empty
  says: the fifth owner has no code
  for:
  - notes
- id: insufficient
  call: '0xe6099365d67d4230c785d9261a155da74b27a747'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6e49c686'
  says: execute with no signatures reverts InsufficientSignatures
  for:
  - evidence-2
  - what
- id: nonce
  call: '0xe6099365d67d4230c785d9261a155da74b27a747'
  fn: nonce()(uint256)
  is: 0
  says: the wallet has never executed a call
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe6099365d67d4230c785d9261a155da74b27a747'
  is: 0
  says: the wallet holds 0 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-e6099365, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 3-of-5 multisig: each signature is recovered with ecrecover given all gas, signers
    must be ascending owners, and there is no ERC-1271 path. Its only storage write is the nonce, so the five owners
    are fixed. It locks once three owners move to real code: a migration notice, INFORMATIONAL (was HIGH), PQ-17.
    It holds no ETH, its nonce is 0, and all five owners are plain accounts with no transactions (presumed live).
    whose stays empty. The refuter agreed. A candidate on bytecode evidence.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover, notowner and the absent 1271 selectors show ECDSA-only owners; dispatcher, threshold and owners-len show 3 of 5 fixed owners"
  claims: "1ac222ffa356f8197e86da669eec4362501bb57b6fa73cb180135a1d50cda7eb"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the five fixed owners lose; an owner (or any caller when the signed executor is zero) sends execute and first calls the migrated owners' wallets so each vouches for its signature; the call to the destination uses the signed gasLimit, so nothing else locks."
related: []
---

## What happens

This multisig runs a call only with ECDSA signatures of at least three of five owners set at deployment, and no function changes the owners. If three owners move their accounts to real code, what it holds is locked; an EIP-7702 delegation keeps working. It holds no ETH and has never run a call.

## Evidence

- The [bytecode](https://etherscan.io/address/0xe6099365d67d4230c785d9261a155da74b27a747#code) recovers each signature with ecrecover and requires an owner, in ascending order, with no ERC-1271 path.
- The [contract](https://etherscan.io/address/0xe6099365d67d4230c785d9261a155da74b27a747#code) needs 3 of its 5 owners and has five functions, none of which writes an owner or the threshold.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) reverts InsufficientSignatures when fewer signatures than threshold (3) are given, reverts when the three arrays differ in length, and requires executor to be msg.sender or zero. It hashes an EIP-712 message (chain id, this address, destination, value, data, nonce, executor, gasLimit), increments nonce (the only SSTORE in the code) and calls destination with gasLimit, reverting NestedTransactionFailed on failure. The signature loop rejects s above half the curve order (HighSValue), calls precompile 0x01 with all gas (PUSH1 1 GAS STATICCALL), requires the recovered address above the previous one (InvalidSignature, which also refuses address zero) and isOwner[recovered] (SignerNotOwner). The dispatcher has five selectors: isOwner, threshold, execute, ownersArr, nonce; other calldata reverts and empty calldata emits EthDeposit. Owners are in slot 3 (length 5) and the isOwner mapping in slot 2, written only at deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector appears in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (60015afa), so nothing breaks with nobody migrating.
- Ruled out: a setter or upgrade: five selectors only, no DELEGATECALL, one SSTORE (the nonce).
- Ruled out: owners already with code or unset: all five owner addresses have no code at the block and none is zero.
- Ruled out: a closed path: the owners have nonce 0 but a key that has never sent a transaction is presumed live, so the wallet can still be used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
