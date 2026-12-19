---
id: contract-5f9f6f5a-rotate-signer-before-migrating
format: 2
title: Token sale stops selling if its approver key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the approver's account moves to real code; the owner can set a new approver first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  code: bytecode
  code_url: https://etherscan.io/address/0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b9375e448542a0b508bc62e0b30407ba325dc46'
value:
  usd: 180
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new approver with _setApprover before the current approver key's account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  has: 6003546001600160a01b03908116911614
  says: the recovered address is compared with the address stored in slot 3
  for:
  - evidence-1
  - justification
  - what
- id: wrongsig
  bytecode: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  has: 57726f6e67207369676e6174757265
  says: the purchase reverts with 'Wrong signature' when the comparison fails
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  has: 80840390855afa15
  says: the ecrecover precompile is called with all remaining gas (GAS STATICCALL), not a fixed amount
  for:
  - notes
- id: buyer
  bytecode: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  has: 88610e863390565b
  says: the signed message includes the buyer (CALLER)
  for:
  - what
- id: mintcall
  bytecode: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  has: 6002546001600160a01b031663669e0ac233
  says: each purchase calls mint(address,uint256,uint256,string,uint256) on the token stored in slot 2, for the
    caller
  for:
  - what
- id: tokenslot
  storage: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  slot: '0x2'
  is: '0x0000000000000000000000002b36e8d3a3676c40208bc6e491d3a70d1ac950eb'
  says: slot 2 holds the token contract
  for:
  - what
- id: tokenname
  call: '0x2b36e8d3a3676c40208bc6e491d3a70d1ac950eb'
  fn: name()(string)
  is: BNV2
  says: the token is named BNV2
  for:
  - what
- id: approver
  storage: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  slot: '0x3'
  is: '0x000000000000000000000000c1c8e329e060f7df5b9d5c8a6f10bc1ea8b94574'
  says: slot 3 holds the approver key
  for:
  - what
- id: approverthen
  storage: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  slot: '0x3'
  is: '0x000000000000000000000000c1c8e329e060f7df5b9d5c8a6f10bc1ea8b94574'
  at: 14365000
  says: the same approver was set when the cited purchase ran
  for:
  - evidence-2
- id: apcode
  code: '0xc1c8e329e060f7df5b9d5c8a6f10bc1ea8b94574'
  is: empty
  says: the approver's account has no code at the block
  for:
  - notes
- id: apnonce
  nonce: '0xc1c8e329e060f7df5b9d5c8a6f10bc1ea8b94574'
  is: 0
  says: 'the approver key has never sent a transaction: it signs off chain'
  for:
  - notes
- id: dispatch
  bytecode: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  has: 636dd0bddb1461022357
  says: selector 0x6dd0bddb (_setApprover(address)) is dispatched
  for:
  - action
  - evidence-1
- id: gate
  bytecode: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  has: 5b6000546001600160a01b03163314610b6957
  says: _setApprover requires the caller to be the owner in slot 0, then jumps to 0x0b69
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  has: 5b6003805473ffffffffffffffffffffffffffffffffffffffff19166001600160a01b0392909216919091179055
  says: at 0x0b69 _setApprover writes the new address into slot 3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  fn: owner()(address)
  is: '0x6b9375e448542a0b508bc62e0b30407ba325dc46'
  says: the owner that can call _setApprover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0x6b9375e448542a0b508bc62e0b30407ba325dc46'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x6b9375e448542a0b508bc62e0b30407ba325dc46'
  min: 990
  says: 'the owner has sent 990 transactions: a live key'
  for:
  - action
  - justification
- id: active
  storage: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  slot: '0xc07eaca1a20b4318b6baa88b3d142cdedfb44363b48ccea97a91935ffa7170cb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: release 0x0eba1084cd3ad0 is flagged active (mapping at slot 9)
  for:
  - what
- id: supply
  storage: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  slot: '0x4b9154eb498ada1455050f437f756e4ffec05f05b735e7f0c5e71c59e7e56d0c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000064'
  says: the release's supply is 100 (mapping at slot 7)
  for:
  - what
- id: sold
  storage: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  slot: '0x484325d41e96bc75a0c5dc6c298266c1a57c6103fd2c9c4a437ec8685115cf19'
  is: '0x000000000000000000000000000000000000000000000000000000000000000c'
  says: 12 of the release are sold (mapping at slot 8)
  for:
  - what
- id: tx
  tx: '0x45cbc5d86a9aedaf1a2bd7a21f8c471c9af44e5d5d41ebedd6be44167cc0ea0a'
  to: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  ok: true
  says: a purchase with a signature succeeded
  for:
  - evidence-2
  - what
- id: tokenowner
  call: '0x2b36e8d3a3676c40208bc6e491d3a70d1ac950eb'
  fn: owner()(address)
  is: '0x74d7df52dac2cf894e40924db875ca894e9488f0'
  says: the token's owner
  for:
  - evidence-3
  - what
- id: ownermint
  call: '0x2b36e8d3a3676c40208bc6e491d3a70d1ac950eb'
  data: '0x669e0ac2000000000000000000000000c4fc1690394caf190c4b76f7b3afbdb69932c719000000000000000000000000000000000000000000000000000eba1084cd3ad0000000000000000000000000000000000000000000000000001e6b221c77d99900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f78000000000000000000000000000000000000000000000000'
  from: '0x74d7df52dac2cf894e40924db875ca894e9488f0'
  is: 0x
  says: the token's owner can mint a token of this release to a buyer directly, with no signature
  for:
  - evidence-3
  - what
- id: salemint
  call: '0x2b36e8d3a3676c40208bc6e491d3a70d1ac950eb'
  data: '0x669e0ac2000000000000000000000000c4fc1690394caf190c4b76f7b3afbdb69932c719000000000000000000000000000000000000000000000000000eba1084cd3ad0000000000000000000000000000000000000000000000000001e6b221c77d99900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f78000000000000000000000000000000000000000000000000'
  from: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  is: 0x
  says: the token still lets this sale contract mint
  for:
  - notes
- id: saleownerno
  call: '0x2b36e8d3a3676c40208bc6e491d3a70d1ac950eb'
  data: '0x669e0ac2000000000000000000000000c4fc1690394caf190c4b76f7b3afbdb69932c719000000000000000000000000000000000000000000000000000eba1084cd3ad0000000000000000000000000000000000000000000000000001e6b221c77d99900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008697066733a2f2f78000000000000000000000000000000000000000000000000'
  from: '0x6b9375e448542a0b508bc62e0b30407ba325dc46'
  reverts_with: Minting not allowed
  says: the sale's owner cannot mint on the token directly
  for:
  - notes
- id: no1271
  selector: '0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f9f6f5a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified token sale: purchases need an ECDSA signature from the stored approver (no code, nonce
    0), which the live owner (990 txs) replaces with _setApprover; one release active (12 of 100 sold). The BNV2
    token''s owner can mint directly, so the card is scoped to sales through this contract. PQ-17, INFORMATIONAL.
    Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified token sale: purchases need an ECDSA signature from the stored approver (no code, nonce 0), which the live owner (990 txs) replaces with _setApprover; one release active (12 of 100 sold)...."
  claims: "752430d642e049d12c70c9821eca8be917210b739bd02de09d1b93604c78d273"
related: []
---

## What happens

This sale mints BNV2 tokens to buyers who pay and bring a signature from its approver key, checked with ECDSA. One release is active, with 12 of 100 sold. If the approver's account takes real code, sales stop until the owner sets a new approver; the token's owner can still mint directly.

## Evidence

- The [code](https://etherscan.io/address/0x5f9f6f5a8746a750cacfe16a690a76d68bfe6917#code) compares the recovered address with the stored approver; the owner replaces it with _setApprover.
- [A purchase](https://etherscan.io/tx/0x45cbc5d86a9aedaf1a2bd7a21f8c471c9af44e5d5d41ebedd6be44167cc0ea0a) went through with the approver's signature.
- The [token's owner](https://etherscan.io/address/0x74d7df52dac2cf894e40924db875ca894e9488f0) can mint tokens of this release without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Purchase 0x1f4a5b9f(release, ?, tokenIds[], deadline, signature, bool) is payable and guarded by: deadline > timestamp ('Expired'), the release's active flag (mapping slot 9, 'Inactive release'), payment of price x count (slot 5), remaining supply (slot 7 minus sold in slot 8), a per-buyer cap (slot 6, per-buyer counter slot 4). It builds an EIP-712 digest of a struct that includes the caller, recovers it with OpenZeppelin ECDSA (ecrecover called with all remaining gas), and requires the result to equal slot 3 ('Wrong signature'). It then calls mint(caller, release, tokenId, uri, ...) on the token in slot 2 (BNV2) for each id. _setApprover (0x6dd0bddb) is owner-only (slot 0) and writes slot 3. At the block: approver 0xc1c8...4574 has no code and nonce 0; owner 0x6b93...dc46 is an account without code, nonce 990; release 0x0eba1084cd3ad0 is active, 12 of 100 sold, price 0.05 ETH, cap 2 per buyer. A buyer with real code is not hurt: the buyer is the caller, not a signer. On the token, its owner 0x74d7...88f0 can call mint directly for this release (eth_call succeeds), while the sale's owner cannot ('Minting not allowed'); the sale is still allowed to mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an approver with code: the code has no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: the precompile gets all remaining gas.
- Ruled out: a closed path: the release is active and the owner is a live key, so sales stay open while the approver signs; nobody called the sale in the 90 days to the block (dossier lead).
- Ruled out: an owner mint on this contract: none of its functions mints without the signature; the sale's owner cannot mint on the token, but the token's owner can.
- Ruled out: value: the address holds 0.1 WETH and no ETH; whose it is was not established, and the code has no function that moves tokens out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
