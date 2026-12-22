---
id: contract-3026fb13-rotate-signer-before-migrating
format: 2
title: Bag keys must be changed before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: A bag's key that moves to real code stops counting; its bag then stays locked, but the key can be
  changed first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  code: bytecode
  code_url: https://etherscan.io/address/0x3026fb13925d812ff62034a7660d1a4aedf0bec8#code
  copies: 2
  family: aeaae11a796d662088417667808ba650
  upgradeable: 'no'
  admin: '0x3e498834fe543eca2f1c793b24b4080571a15a53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell bag holders to change a bag's key with the signed key change before that key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  has: a08411614d30576020935f9360ff60809460405194855216868401526040830152606082015282805260015afa1561
  says: the runtime code holds an s-value bound check followed by a call to the precompile at address 1 with all
    remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: keycmp
  bytecode: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  has: 5b6001600160a01b03806001850154169116036103905761210190613c29
  says: the runtime code compares the recovered address with the word after the bag's nonce, else reverts
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  bytecode: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  has: 5b60018201936001600160a01b03808654169116036103905761033290613c29565b905580610362575b50507f984cbcf51cba481417bc4c1f7faacf7392a4cbcd6c7fb7888b24ed2e50a0be775f80a3005b7fffffffffffffffffffffffff0000000000000000000000000000000000000000825416179055
  says: the runtime code checks the stored key, bumps the nonce, and writes a non-zero new key into the key word
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  bytecode: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  has: 5b60206001600160a01b03600e5416916024604051809481937f6352211e00000000000000000000000000000000000000000000000000000000835260048301525afa9081156108f3575f91613f6f575b506001600160a01b0333911603
  says: the runtime code asks ownerOf on the address in slot 14 and compares the answer with the caller
  for:
  - action
  - evidence-2
  - what
- id: holder8
  call: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  fn: ownerOf(uint256)(address)
  args:
  - 8
  is: '0xb6f6ac47ad5778ec7f329ecadfd7fbbb1b77dddb'
  says: bag 8 is held by 0xb6f6ac47ad5778ec7f329ecadfd7fbbb1b77dddb
  for:
  - action
  - what
- id: key8
  call: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 8
  from: '0xb6f6ac47ad5778ec7f329ecadfd7fbbb1b77dddb'
  is: '0x42962fde02f58076391749879d548b07b3ab9af4'
  says: asked by its holder, bag 8's stored key is 0x42962fde02f58076391749879d548b07b3ab9af4
  for:
  - action
  - what
- id: key8code
  code: '0x42962fde02f58076391749879d548b07b3ab9af4'
  is: empty
  says: bag 8's key account has no code
  for:
  - what
- id: bag8
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  is: 967868617831000
  says: the contract holds 0.000967868617831 DAI
  for:
  - what
- id: no-pause
  selector: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  fn: paused()
  absent: true
  says: the code has no paused() selector
  for:
  - what
- id: lastuse
  tx: '0x46dec07fe88783df7b1a47dd06e022575087cac8b0896e0181de0538ad1ef03c'
  to: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  ok: true
  says: a transaction to this address succeeded
  for:
  - evidence-3
  - what
- id: unbag8
  logs: '0x3026fb13925d812ff62034a7660d1a4aedf0bec8'
  topic: '0xed5cde06b8fd39942af9650caf18ecdd41df6dbb8d7a30385fa440e4bbc03cf7'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000008'
  from: 22205294
  to: 22205294
  count: 1
  says: one Unbagged event for bag 8 in block 22,205,294
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3026fb13, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: bvgs.net bags need the holder''s call plus a stored
    per-bag ECDSA key, which the holder can change with the current key''s signature. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "cb97b12a4419965ef080e257886e8317108a88a52e26ab9d1c65f9f2e2954689"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the holder loses; it sends the transaction itself (checked as the token's owner) and first calls the key's wallet, which vouches for its signature; a signed rotation can also set a new key."
related: []
---

## What happens

Each bag is an NFT holding ETH or tokens; its holder takes them out with an ECDSA signature from the bag's stored key. If that key's account moves to real code, the bag cannot be emptied or re-keyed; an EIP-7702 delegation keeps working. The signed path is open and has been used.

## Evidence

- The [code](https://etherscan.io/address/0x3026fb13925d812ff62034a7660d1a4aedf0bec8#code) recovers the signer with ECDSA and compares it with the bag's stored key; it has no ERC-1271 check.
- A key change sent by the bag's holder and signed by the current key writes the new key ([code](https://etherscan.io/address/0x3026fb13925d812ff62034a7660d1a4aedf0bec8#code)).
- A [signed withdrawal](https://etherscan.io/tx/0x46dec07fe88783df7b1a47dd06e022575087cac8b0896e0181de0538ad1ef03c) from bag 8.

## Reviewer notes

### Mechanism

Unverified code (name() is bvgs.net). Each bag is an ERC-721 token of this contract; mapping slot 15 keeps per token a nonce and a key, written at bagging (internal 0x43a3, called from the bag functions) and by the key change 0xfa414cf4. Every signed function (0xfa414cf4, 0xd2359a1f, 0x6cbd30ff, 0x3d710c3c, 0x3a0d9a7d, 0x1ecf2429, 0x07bff740) first requires msg.sender == ownerOf(tokenId) (0x3f0c, ownerOf on slot 14, which is this address), builds an EIP-712 digest, requires it equal to the passed digest, recovers with OpenZeppelin tryRecover (65 bytes, s check, precompile 0x01 with all gas) and requires the result equal the stored key (else 0x8baa579f), then bumps the nonce. 0xfa414cf4 then writes its address argument into the key word when it is not zero. Fewest distinct keys per signed path: bag 7 one (its key is its holder 0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64); bags 3, 4, 5, 6 and 8 two (the holder's direct call and the bag key). Holders: 0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64 (bags 3-7) and 0xb6f6ac47ad5778ec7f329ecadfd7fbbb1b77dddb (bag 8). Keys: bag 3 0xe8c9d5300779cea551374ab3a56567ac54ee5f2d, bags 4-5 0x993bde7214f7428adce225b18709873f1b82a19f (EIP-7702 delegation), bag 6 0x0d2e7bd4fb247a89eac44ff196d347aae6de92da, bag 8 0x42962fde02f58076391749879d548b07b3ab9af4. Only the bag holder, with the current key's signature, can change a key; the contract owner 0x3e498834fe543eca2f1c793b24b4080571a15a53 has only base-URI and ownership functions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and tryRecover has no code-size branch.
- Ruled out: a direct path without the key: every ERC-20 safeTransfer (helper 0x3f8e) and ETH send sits in a signed function; the ERC-721 safeTransferFrom calls in the bag and deposit functions pull into the contract.
- Ruled out: an owner sweep: the owner-only functions are 0x95480879 (base URI), transferOwnership and renounceOwnership.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS STATICCALL).
- Ruled out: closed path: no pause selector, keys set, holders are accounts without real code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
