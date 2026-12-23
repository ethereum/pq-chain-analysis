---
id: basedflorentines-31bbc8af-entry-by-own-signature-only
format: 2
title: Florentines holders whose accounts take real code can no longer change traits
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses trait changes; its token is not affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  name: BasedFlorentines
  code: verified
  code_url: https://etherscan.io/address/0x31bbc8af58717059a356fdef3d4b04160906feb1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the account that holds a token free of real code while you want trait changes; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: user
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: src/BasedFlorentines.sol
  lines:
  - 67
  - 69
  has: require(userSigner == ownerOf(tokenId), "Not token owner");
  says: a trait change needs an ECDSA signature recovered to the token's holder
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: combo
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: src/BasedFlorentines.sol
  lines:
  - 84
  - 90
  has: comboMinted[newComboHash] = true;
  says: a trait change claims a combination no other token may hold
  for:
  - evidence-2
  - what
- id: direct
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: src/BasedFlorentines.sol
  lines:
  - 115
  - 120
  has: require(ownerOf(tokenId) == msg.sender, "Not token owner");
  says: adminStoreMetadata takes a direct call from the holder and rewrites only the metadata pointer
  for:
  - evidence-2
- id: adminsig
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: src/BasedFlorentines.sol
  lines:
  - 78
  - 80
  has: require(adminSigner == owner(), "Not contract owner");
  says: a trait change also needs an ECDSA signature recovered to owner()
  for:
  - what
- id: owner
  call: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  fn: owner()(address)
  is: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  says: the owner at the block is The Deed contract
  for:
  - what
- id: ownercode
  code: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  is: contract
  says: the owner has real code, so no key signs for it
  for:
  - what
- id: holder
  call: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x482979f11f17c853f3a526a28d5d9381cd8aa635'
  says: the deed's token is held by 0x482979...
  for:
  - notes
- id: holdercode
  code: '0x482979f11f17c853f3a526a28d5d9381cd8aa635'
  is: empty
  says: the deed holder is an account without code
  for:
  - notes
- id: claim
  call: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  data: '0x4e71d92d'
  from: '0x482979f11f17c853f3a526a28d5d9381cd8aa635'
  is: ''
  says: the deed holder can call claim() at the block
  for:
  - what
- id: deedslot
  storage: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  slot: 8
  is: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  says: the deed stores this collection as a contract it owns
  for:
  - what
- id: deedtransfer
  bytecode: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  has: 63f2fde38b
  says: the deed's code calls transferOwnership(address) on the collections it holds
  for:
  - notes
- id: swap
  call: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  fn: manualSwapEnabled()(bool)
  is: 'true'
  says: swapping is enabled at the block
  for:
  - notes
- id: unpaused
  call: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31bbc8af, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Based Florentines: a holder''s trait change (updateTokenPointer) needs the holder''s own ECDSA signature
    (plain ecrecover, no ERC-1271), so a holder with real code can no longer change traits; adminStoreMetadata changes
    only metadata. Dormant, since it also needs the owner''s signature and the owner is The Deed, but the Deed holder
    can claim ownership. INFORMATIONAL PQ-21. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateTokenPointer (src/BasedFlorentines.sol:67-69) needs the holder's ECDSA signature, no ERC-1271 or direct twin changes the combo; owner is the Deed contract, so the path is dormant"
  claims: "80f8b72d52c8c432ce6c928fdcdd0dc3d636ccad0a7edac517b77651a917f75b"
related: []
---

## What happens

A trait change claims a unique trait set for a token and needs the holder's ECDSA signature. A holder whose account takes real code cannot sign; an EIP-7702 delegation keeps working. It is dormant today: the owner, a deed contract, must also sign and cannot until the deed's holder takes over.

## Evidence

- [updateTokenPointer](https://etherscan.io/address/0x31bbc8af58717059a356fdef3d4b04160906feb1#code) recovers the holder's signature with ECDSA and requires it to be the token's holder.
- [adminStoreMetadata](https://etherscan.io/address/0x31bbc8af58717059a356fdef3d4b04160906feb1#code) takes a direct call from the holder but changes only the token's metadata, not its trait combination.

## Reviewer notes

### Mechanism

updateTokenPointer (lines 44-93) recovers the holder's EIP-712 signature with OpenZeppelin ECDSA.recover (line 67, which calls the ecrecover precompile, ECDSA.sol line 139) and requires it to equal ownerOf(tokenId) (line 69), with a per-signer nonce. It then needs an admin signature recovered to owner() (lines 78-80) and claims the new combination in comboMinted (lines 84-90) before storing the metadata. Nothing checks msg.sender, and there is no ERC-1271 path, so a holder whose account has real code cannot pass line 69. adminStoreMetadata (lines 96-121) is the only direct-call path: the holder calls it (line 115) with the owner's signature, and it rewrites tokenPointer only (line 119), not tokenComboHash or comboMinted. At the block swapping is enabled (manualSwapEnabled true, supply 1401 of 1401, not paused), but owner() is The Deed (0xc5263b...), a contract with real code, so no admin signature can pass and both paths are dormant. The Deed's token 1 holder 0x482979..., an account without code, can call claim() at the block (eth_call succeeds from it); The Deed holds this collection in slot 8 and its code calls transferOwnership on it, so after acceptOwnership the claimer's key is owner and trait changes reopen.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good because the owner is a contract: the deed holder, an account without code, can claim() today and the deed calls transferOwnership on this collection.
- Ruled out: a direct-call path for the same act: adminStoreMetadata needs a call from the holder but changes only metadata, not the trait combination (lines 115-120).
- Ruled out: an ERC-1271 path for a holder with code: the holder is compared with ownerOf after ECDSA.recover only (lines 67-69).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity ecrecover, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: the owner's own signature on the same path: a separate card covers the owner's key (rotate-signer-before-migrating on this address).
- Ruled out: a claim that a holder can move its token first: a transfer validator (0x721c00...) is set and was not read, so the card does not say so.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
