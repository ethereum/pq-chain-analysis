---
id: contract-e457d0fb-rotate-signer-before-migrating
format: 2
title: Signed mints stop for a collection once its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Works until a signer moves to real code: that collection''s signed mints then revert until its stored
  signer is replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  code: bytecode
  code_url: https://etherscan.io/address/0xe457d0fb6dd0465320edea37c13166ba9855537e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the collection's signer with setSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  is: contract
  bytes: 4943
  says: The address runs 4,943 bytes of contract code at the block.
  for:
  - notes
- id: signer
  call: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  fn: signerOf(address)(address)
  args:
  - '0x00000000000000000000000000000000000000aa'
  is: '0x90f79bf6eb2c4f870365e785982e1f101e93b906'
  says: The signer stored for collection 0x...aa is 0x90f79bf6eb2c4f870365e785982e1f101e93b906.
  for:
  - action
  - evidence-1
  - what
- id: slot
  storage: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  slot: '0xea884bc9e01816c7f8cd1062f39a48e8d02208f0fddf1dc9abea850d9cf83fd9'
  is: '0x90f79bf6eb2c4f870365e785982e1f101e93b906'
  says: That signer is the value held in the signer mapping's slot for the collection.
  for:
  - notes
- id: setter
  selector: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  fn: setSigner(address,address)
  says: The contract has a setSigner function that takes two addresses.
  for:
  - action
  - justification
  - what
- id: store
  bytecode: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  has: 5b6001600160a01b039182165f90815260056020526040902080546001600160a01b03191691909216179055
  says: setSigner stores its second address in the mapping at slot 5 under its first address.
  for:
  - action
  - what
- id: accept
  call: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  data: '0x4b61cd6f00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eecb09157e5d69f72e053a5bfb534e54726a17ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000006ac3d034000000000000000000000000000000000000000000000000000000006ac3de44000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d1b3ec7c2300000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004168ce0418e186a5708ce35d39b9788d1f932f8801ee2a1d6c8dd8fe322dfa62bf4010f5ca6323d2e472487287c265178435a75acc2a17676127edeef051ec46c21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xeecb09157e5d69f72e053a5bfb534e54726a17ff'
  at: 26127364
  override:
    '0xe457d0fb6dd0465320edea37c13166ba9855537e':
      stateDiff:
        '0x8a2c9207c789ebad85a197d3fde33052a7846422e695874da1358600a9238f41': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: The real signed mint passes again once the mark that its digest was used is cleared.
  for:
  - evidence-1
  - justification
  - what
- id: refuse
  call: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  data: '0x4b61cd6f00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eecb09157e5d69f72e053a5bfb534e54726a17ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000006ac3d034000000000000000000000000000000000000000000000000000000006ac3de44000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d1b3ec7c2300000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004168ce0418e186a5708ce35d39b9788d1f932f8801ee2a1d6c8dd8fe322dfa62bf4010f5ca6323d2e472487287c265178435a75acc2a17676127edeef051ec46c21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xeecb09157e5d69f72e053a5bfb534e54726a17ff'
  at: 26127364
  override:
    '0xe457d0fb6dd0465320edea37c13166ba9855537e':
      stateDiff:
        '0x8a2c9207c789ebad85a197d3fde33052a7846422e695874da1358600a9238f41': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xea884bc9e01816c7f8cd1062f39a48e8d02208f0fddf1dc9abea850d9cf83fd9': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: With another address stored as the collection's signer, the same signed mint reverts as an invalid signature.
  for:
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0xb747fbae41ff63ed0700c42bccb0d41f61b9a31965529e14bb3196f4951dc85c'
  to: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  ok: true
  says: A signed mint to this contract succeeded in block 26,127,364.
  for:
  - evidence-2
- id: used
  call: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  fn: usedDigest(bytes32)(bool)
  args:
  - '0x67ca3de409baa12087fe69f8a45a8fed54c017868238a0822ddf0551b1d5fb41'
  is: true
  says: The contract recorded the digest of that signed mint as used.
  for:
  - evidence-2
- id: eip191
  bytecode: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: The contract builds the EIP-191 personal-sign hash before it recovers the signer.
  for:
  - evidence-1
  - justification
  - what
- id: minted
  call: '0xe457d0fb6dd0465320edea37c13166ba9855537e'
  fn: minted(address,address)(uint256)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0xeecb09157e5d69f72e053a5bfb534e54726a17ff'
  is: 3
  says: The collection has recorded 3 mints for the transaction's sender.
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e457d0fb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-3: the signer''s account already holds an EIP-7702 delegation (0xef0100...8a67), so the card
    should say so; the real-code step it warns of needs that delegation replaced.; accept/refuse: the card''s two
    signature checks run at block 26,127,364, where the signed drop window is current; at the card''s block the
    same calldata reverts 0x13da22f2, so they should be described as a historical replay (a fresh signed mint at
    the card''s block does pass). (the card was edited after this answer)'
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The contract at 0xe457d0fb records mints per collection; a signed mint is accepted only when its
    signature recovers with the ecrecover precompile to the collection''s stored signer, and the cited transaction''s
    digest is recorded as used. The signer at the block, 0x90f79bf6, holds an EIP-7702 delegation, which the change
    still recovers; only replacing it with real code makes the recovery return nothing, and the code has no ERC-1271
    path, so that collection''s signed mints would revert until the signer is replaced. The mint checks replay the
    cited transaction at block 26,127,364, where its window was current; a fresh signed mint with a current window
    still passes at the card''s block. PQ-17 migration notice, INFORMATIONAL; the code is unverified, so the card
    is a candidate. Corrected after its refuter: the card now states the signer''s delegation and that its mint
    checks are a historical replay.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds after the correction. mintSigned recovers the 65-byte signature with the ecrecover precompile called with all gas and refuses it unless the recovered address equals signerOf[collection]; the mint checks replay the cited transaction at block 26,127,364, where its window was current, and a fresh signed mint with a current window still passes at the card's block. The signer at the block holds an EIP-7702 delegation, which the card now states and which the change still recovers; only replacing it with real code stops the recovery, and the code has no ERC-1271 path. PQ-17 migration notice at INFORMATIONAL is right, and the code is unverified so the card is a candidate."
  claims: "9c8bf556367e54c85c9df55b8e1dd99e0142da5145ad9f0d9e6655fd50be5517"
related: []
---

## What happens

The contract records mints per collection; a signed mint is accepted only when its signer recovers to the collection's stored signer. A signer whose account takes real code recovers as nothing, so its mints revert until replaced; today the signer holds an EIP-7702 delegation, which still recovers.

## Evidence

- [The code](https://etherscan.io/address/0xe457d0fb6dd0465320edea37c13166ba9855537e#code) recovers each signed mint's signer with ecrecover and refuses it unless it equals the collection's stored signer.
- [Transaction 0xb747fbae...](https://etherscan.io/tx/0xb747fbae41ff63ed0700c42bccb0d41f61b9a31965529e14bb3196f4951dc85c) called a signed mint here at block 26,127,364; the mint checks replay it there.

## Reviewer notes

### Mechanism

mintSigned (selector 0x4b61cd6f) takes a collection address, a second address, the minter, a quantity, a struct of seven numbers and a flag, a further number and a signature. It checks the struct's time window and the quantity, then computes keccak256(abi.encode(chainid, this, collection, minter, quantity, the struct's eight fields, the further number)). It requires that digest unused, requires 65 signature bytes, builds the EIP-191 personal hash and calls ecrecover in a STATICCALL that forwards all gas. The recovered address must equal signerOf[collection], the mapping at slot 5: a stored zero or any other address reverts InvalidSignature (0x8baa579f). It then marks the digest used and raises minted[collection][minter] and the collection's total. setSigner(a, b) writes b into the same slot-5 mapping under a.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the ecrecover STATICCALL at 0xb74 is given GAS, so all gas is forwarded and no 3,000-gas budget is fixed in the code.
- Ruled out: Signature re-checked later: the signer authorises each mint as it is called and the digest is single-use; no other party checks this signature afterwards.
- Ruled out: Not affected: the address is in use (a signed mint succeeded in block 26,127,364, 4 calls in the last 90 days), so the card is about this address.
- Ruled out: A proxy or an owner: no EIP-1967 implementation or admin slot is set, slot 0 is zero, the address holds no ETH, and the code makes no external call besides ecrecover.
- Ruled out: The stored signer is 0x90F79bf6EB2c4f870365E785982E1f101E93b906 at the block; storing another address, or zero, for the collection makes the same signed mint revert (checked).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
