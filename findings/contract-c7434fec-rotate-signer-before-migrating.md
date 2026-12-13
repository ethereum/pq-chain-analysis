---
id: contract-c7434fec-rotate-signer-before-migrating
format: 2
title: Two-owner wallet stops if an owner moves to real code before rotating
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; both owners can replace the keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  name: "MultiSig"
  code: verified
  code_url: https://etherscan.io/address/0xc7434feccf159c215935200a8c68cd870880e3d0#code
  copies: 2
  family: fcaacba8a91bfb4a49dfea95b37cfd9e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an owner's key with setOwners, signed by both owners, before moving that owner's account to real
  code.
evidence_level: bytecode
checks:
- id: threshold
  call: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  fn: threshold()(uint256)
  is: 2
  says: two signatures are required
  for:
  - action
  - evidence-2
  - what
- id: owners
  call: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  data: '0xaffe39c1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000047912780986197066edf3b4fcd8bf1a66e0d5c97000000000000000000000000baf8f97ac3ba6c334be1cf926521481bc395c264'
  says: the owners list holds two addresses, 0x4791...5c97 and 0xbaf8...c264
  for:
  - action
  - evidence-2
  - what
- id: isowner1
  storage: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  slot: '0xb0f521f62212d24f6267dd80a818daae6bcf7d1d6e0483b95483e9e3ec4b79ee'
  is: 1
  says: isOwner[0x4791...5c97] (mapping at slot 2) is set
  for:
  - notes
- id: isowner2
  storage: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  slot: '0x90202b7d2b641d990c264ef5c9286ecde4d092d5472dd5a58cea79f29d0009b7'
  is: 1
  says: isOwner[0xbaf8...c264] (mapping at slot 2) is set
  for:
  - notes
- id: code1
  code: '0x47912780986197066edf3b4fcd8bf1a66e0d5c97'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
- id: code2
  code: '0xbaf8f97ac3ba6c334be1cf926521481bc395c264'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
- id: nonce1
  nonce: '0x47912780986197066edf3b4fcd8bf1a66e0d5c97'
  min: 1
  says: the first owner has sent transactions
  for:
  - justification
- id: nonce2
  nonce: '0xbaf8f97ac3ba6c334be1cf926521481bc395c264'
  min: 1
  says: the second owner has sent transactions
  for:
  - justification
- id: thrreq
  bytecode: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  has: 6001548751146101a7
  says: execute requires the number of signatures to equal the stored threshold (slot 1), else 'Threshold requirement
    not met'
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  has: 6020604051602081039080840390855afa
  says: each signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  bytecode: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  has: 826001600160a01b0316816001600160a01b031611801561048e57506001600160a01b03811660009081526002602052604090205460ff165b6104da
  says: the recovered address must be above the previous one and marked in isOwner (slot 2), else 'Invalid recovered
    address'
  for:
  - evidence-1
  - justification
  - what
- id: setowners
  bytecode: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  has: 3330146106635760405162461bcd60e51b815260206004820152601e60248201527f43616e206f6e6c792062652063616c6c6564206279206d756c74697369670000
  says: setOwners runs only when the caller is the wallet itself ('Can only be called by multisig')
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dispatch
  bytecode: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  has: 8063affe39c111610043578063affe39c1146100f8578063affed0e01461011a578063f3182e851461013057600080fd5b806342cde4e814610075578063a0ab96531461009e578063aa5df9e2146100c057600080fd5b
  says: the dispatcher has six functions and reverts on any other selector
  for:
  - what
- id: no1271a
  selector: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271 call
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call
  for:
  - evidence-1
  - what
- id: nonce
  call: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  fn: nonce()(uint256)
  is: 0
  says: the wallet's nonce is 0
  for:
  - what
- id: nonceinc
  bytecode: '0xc7434feccf159c215935200a8c68cd870880e3d0'
  has: 6000546104fd906001610d39565b600081905550
  says: execute adds one to the nonce (slot 0) before each call, so a nonce of 0 means no call has run
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc7434feccf159c215935200a8c68cd870880e3d0'
  is: 0
  says: the wallet holds no ETH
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
- who: r-c7434fec, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A working 2-of-2 multisig wallet (unverified), not fixed signers: setOwners replaces the owners
    when both sign the wallet''s own execute (a direct call is refused), so it moves to rotate-signer-before-migrating,
    PQ-17, INFORMATIONAL (was HIGH). Each signature is recovered with ECDSA with all remaining gas and no ERC-1271
    path; an owner whose account takes real code reads as address 0 and stops counting, and with two of two needed
    the wallet stops. At block 26,438,999 both owners have no code and have sent transactions, the wallet holds
    0 ETH and has never completed a call. The refuter agreed with every part. Stays a candidate: bytecode evidence
    only.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: execute needs threshold (2) ascending sigs, ecrecover vs isOwner, no 1271; setOwners only self-called; owners codeless, nonce 0, 0 ETH at block"
  claims: "a1fcdfd47520dc6416d6898d438141e364292e7837c6bcc4add3f0327c81f30c"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the 2-of-2 owners' ascending all-gas ECDSA check, both code-less owners, the wallet-only setOwners and the unused nonce are checked at the block"
  claims: "7740d7e130bd1de420a9ed3b75bb2019590b089c2a8d624feb16a15c4a3aab13"
related: []
---

## What happens

This wallet runs a call only when both of its owners sign it with ECDSA. If an owner's account takes real code, that owner stops counting and the wallet can neither run calls nor replace its owners. An EIP-7702 delegation keeps working. It holds no ETH and has never run a call.

## Evidence

- The [wallet's code](https://etherscan.io/address/0xc7434feccf159c215935200a8c68cd870880e3d0#code) recovers each signature with ecrecover and needs a stored owner, in ascending order; it has no ERC-1271 path.
- The [wallet](https://etherscan.io/address/0xc7434feccf159c215935200a8c68cd870880e3d0#code) needs 2 signatures from 2 owners without code; setOwners runs only when the wallet calls itself.

## Reviewer notes

### Mechanism

Bytecode of a SimpleMultiSig-style wallet (its transaction type hash is keccak of MultiSigTransaction(address destination,uint256 value,bytes data,uint256 nonce,address executor,uint256 gasLimit)). execute (0xa0ab9653) requires the number of signatures to equal threshold (slot 1), requires the executor argument to be the caller or zero, builds an EIP-712 digest with the nonce (slot 0), then for each signature makes a STATICCALL to precompile 0x01 with all remaining gas and requires the recovered address to be above the previous one and marked in the isOwner mapping (slot 2), reverting with 'Invalid recovered address' otherwise. It then increments the nonce and calls the destination. setOwners (0xf3182e85) reverts unless the caller is the wallet itself ('Can only be called by multisig'), clears the old isOwner entries, sets new ones in ascending order, rewrites the owners array (slot 3) and the threshold. So owners are replaced only through execute with the current owners' signatures. At the block the threshold is 2 and the two owners are accounts without code, so both must sign every call; one owner with real code recovers no address, and neither execute nor setOwners can run again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas to the recovery: the STATICCALL to 0x01 takes the GAS opcode's value (bytes 855afa), so nothing breaks by itself under EIP-8151.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a direct path for an owner: the dispatcher has six functions (threshold, execute, ownersArr, owners, nonce, setOwners) and a plain ETH receive; none acts on an owner's call alone.
- Ruled out: fixed signers, the row's old claim: setOwners replaces the owners and threshold when the wallet calls itself.
- Ruled out: dead keys: both owners are accounts without code that have sent transactions (nonces 10 and 40).
- Ruled out: a proxy or implementation: the scaffold read no proxy slots and no DELEGATECALL; the owners and threshold are set at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
