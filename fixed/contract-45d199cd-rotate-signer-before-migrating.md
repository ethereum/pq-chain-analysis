---
id: contract-45d199cd-rotate-signer-before-migrating
format: 2
title: BVGS bag keys must rotate before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a bag key moves to real code; the bag owner and the current key can first rotate it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  code: bytecode
  code_url: https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0'
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell bag owners to rotate each bag's key with the key-rotation function before that key's account takes
  real code.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  fn: symbol()(string)
  is: BVGS
  says: the token symbol is BVGS
  for:
  - what
- id: supply
  call: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  fn: totalSupply()(uint256)
  is: 13
  says: 13 bags exist at the block
  for:
  - what
- id: rec
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 5f868152600d6020908152604080832060018101548154
  says: the signature check reads the bag's record from mapping slot 13 (word 0 and word 1)
  for:
  - evidence-1
  - what
- id: keyslot
  storage: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  slot: '0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c6'
  is: '0x000000000000000000000000d6ac5cdaa89e6c2dd35591aa2b452c8c1cadb135'
  says: word 1 of bag 1's record holds its key
  for:
  - what
- id: key1
  call: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 1
  from: '0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64'
  is: '0xd6AC5CDAa89E6C2DD35591Aa2B452C8C1CADB135'
  says: bag 1's active key, read by its owner
  for:
  - evidence-3
  - what
- id: ecrec
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 60018501549091506001600160a01b03808316911614612cb9576040517f8baa579f
  says: the recovered signer must equal word 1 of the bag's record, else InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: rotset
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 866004811115612cdf57612cdf6148ab565b148015612cf457506001600160a01b03871615155b15611ade576001840180546001600160a01b03891673ffffffffffffffffffffffffffffffffffffffff19909116179055
  says: after a valid signature for operation 0 with a non-zero new key, the new key is written to word 1
  for:
  - action
  - evidence-2
  - justification
- id: rotsel
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 63de037a1314610711
  says: selector 0xde037a13 dispatches to 0x0711
  for:
  - action
  - evidence-2
- id: rotfn
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 5b3361291d85611f17565b6001600160a01b031614612944576040516330cd747160e01b815260040160405180910390fd5b5f60405180602001604052805f8152509050611c10858585855f86612b7c56
  says: the rotation function requires the caller to own the bag, then runs the signature check with operation 0
    and the new key
  for:
  - action
  - evidence-2
  - justification
- id: wdsel
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 63d679d884146106f2
  says: selector 0xd679d884 dispatches to the ETH withdrawal
  for:
  - what
- id: wd
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 5b6127be612b23565b336127c887611f17565b6001600160a01b0316146127ef57
  says: the ETH withdrawal requires the caller to own the bag
  for:
  - what
- id: wdverify
  bytecode: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  has: 90506128388787875f600186612b7c56
  says: the ETH withdrawal runs the signature check with operation 1 before it sends
  for:
  - what
- id: tx
  tx: '0x23e36dad314683c19c6d18fdb8cf3e06dfb6cd29de0467759d62da2556dddaee'
  to: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  ok: true
  says: an ETH withdrawal from bag 1 (selector 0xd679d884) succeeded
  for:
  - evidence-3
- id: owner1
  call: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64'
  says: bag 1 belongs to a user account
  for:
  - whose
- id: admin
  call: '0x45d199cd85a607bafe25ee823188b48436c4f34c'
  fn: owner()(address)
  is: '0x4dbd742D04BEdf0ED9ffA77b79a76FEb09241Af0'
  says: the contract owner is not the bag owner
  for:
  - whose
- id: keycode
  code: '0xd6ac5cdaa89e6c2dd35591aa2b452c8c1cadb135'
  is: empty
  says: bag 1's key has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45d199cd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BVGS bags contract: each of 13 bags has its own ECDSA key, and every withdrawal and
    key rotation needs the bag owner as caller plus that key''s signature, no ERC-1271 path; the owner and current
    key can rotate first. INFORMATIONAL PQ-17 notice, not LOW; the old note that the signer is the contract owner
    was wrong. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the withdrawal check compares the recovered signer with the bag's stored key, the rotation needs the current key's signature so a migrated key locks the bag, and the cited withdrawal tx shows the path ran"
  claims: "7e05190a60179f07ebdbcd91903c7a0d761ecbd3eea9efb0503999dd291a7966"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bag''s holder submits the withdrawal or key change after calling the bag key''s account first, whose code vouches for the signature it made; the key is replaceable before or after the migration by the signed rotation, and the payout goes to a recipient the holder names, so nothing else locks'
related: []
---

## What happens

This BVGS contract keeps assets in 13 bags, each with its own signing key. Withdrawing ETH needs the bag owner's call and an ECDSA signature by the bag's key. A key whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code) recovers the signer with ECDSA and reverts with InvalidSignature unless it is the bag's stored key.
- The [contract code](https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code) has a function that stores a new key for a bag on its owner's call and its current key's signature.
- [A withdrawal from bag 1](https://etherscan.io/tx/0x23e36dad314683c19c6d18fdb8cf3e06dfb6cd29de0467759d62da2556dddaee) went through with a signature checked against the bag's key.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Each bag's record sits in mapping slot 13: word 0 is a nonce, word 1 the active key. The shared check (0x2b7c) builds a digest from the record, this address and the call's data, requires the caller's hash to equal its eth-signed form (InvalidMessageHash), recovers the signer with OpenZeppelin ECDSA (staticcall to 0x01 with all gas, 0x3962; a zero result reverts), and reverts with InvalidSignature unless it equals word 1 (0x2c6e-0x2c90). It then increments the nonce and, for operation 0 with a non-zero new key, writes the new key to word 1 (0x2cce-0x2d26). Operations 1 to 4 are called from the withdrawal functions (0x2834 from selector 0xd679d884, the ETH withdrawal that tx 0x23e36dad used on bag 1; 0x1c9b, 0x0a13, 0x1207). Selector 0xde037a13 (0x2913) requires ownerOf(tokenId) == caller (NotOwner) and calls the check with operation 0 and the new key: the rotation. Every outgoing CALL that moves assets follows one of these checks; the two others pull deposits from the caller. At the block, 13 bags exist, all owned by 0xa7a45b3a (an account with an EIP-7702 delegation); bag 1's key 0xd6ac5cda has no code and has sent no transaction. The contract owner 0x4dbd742d is a different account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: the check calls only the ecrecover precompile and compares the result with the stored key (0x2c6e-0x2c90); no other external call sits on the path.
- Ruled out: a fixed gas amount for the recovery: the staticcall to 0x01 forwards GAS (0x394c-0x3962).
- Ruled out: the old note's reading that the signer is the contract owner: the recovered address is compared with the bag's stored key (slot 13 record, word 1), not owner().
- Ruled out: a 2,300-gas exit: the ETH withdrawal sends with a 2,300-gas stipend (0x28a0-0x28b9), but to a recipient the caller names, so it is not tied to the key's account.
- Ruled out: a copy: the verified BVGS at 0xd73b17da437ef27dd3890774a8a250e89c5a6221 runs different code with its own card; the copies table lists no runner of this address's code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
