---
id: basedflorentines-31bbc8af-rotate-signer-before-migrating
format: 2
title: Florentines NFT owner must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Owner-signed trait changes stop once the owner's account takes real code; ownership can move to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  name: BasedFlorentines
  code: verified
  code_url: https://etherscan.io/address/0x31bbc8af58717059a356fdef3d4b04160906feb1#code
  copies: 2
  family: 2e7d54fef000e3855d9cf4f361ab70ab
  upgradeable: 'no'
  admin: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 405
impact: liveness
action: Claim ownership to an account without real code, and transfer it to a new such key before that account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: src/BasedFlorentines.sol
  line: 78
  has: address adminSigner = ECDSA.recover(adminDigest, ownerSignature);
  says: the owner's signature on a trait change is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: adminsig
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: src/BasedFlorentines.sol
  line: 80
  has: require(adminSigner == owner(), "Not contract owner");
  says: a trait change needs the recovered admin signer to be the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: adminsig2
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: src/BasedFlorentines.sol
  lines:
  - 110
  - 112
  has: require(adminSigner == owner(), "Not contract owner");
  says: a metadata upload needs an ECDSA signature recovered to the stored owner
  for:
  - what
- id: user
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: src/BasedFlorentines.sol
  lines:
  - 67
  - 69
  has: require(userSigner == ownerOf(tokenId), "Not token owner");
  says: a trait change also needs the token holder's ECDSA signature; the feature serves the holders
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: rotate
  source: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  file: lib/seadrop/lib/utility-contracts/src/TwoStepOwnable.sol
  lines:
  - 42
  - 63
  has: function acceptOwnership() public virtual {
  says: the owner names a new owner with transferOwnership and that account takes over with acceptOwnership
  for:
  - action
  - justification
- id: owner
  call: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  fn: owner()(address)
  is: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  says: the owner at the block is The Deed contract
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  is: contract
  says: the owner has real code, so no key signs for it
  for:
  - evidence-2
  - what
- id: holder
  call: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x482979f11f17c853f3a526a28d5d9381cd8aa635'
  says: the deed's token is held by 0x482979...
  for:
  - what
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
  - action
  - evidence-2
  - what
- id: claimother
  call: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  data: '0x4e71d92d'
  reverts_with: '0x5e1b6e59'
  says: anyone else's claim() reverts NotDeedOwner
  for:
  - notes
- id: deedslot
  storage: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  slot: 8
  is: '0x31bbc8af58717059a356fdef3d4b04160906feb1'
  says: the deed stores this collection as one of the contracts it owns
  for:
  - action
  - evidence-2
  - what
- id: deedtransfer
  bytecode: '0xc5263b56d823ce6aa0291878dd2e2302d00401a1'
  has: 63f2fde38b
  says: the deed's code calls transferOwnership(address) on the collections it holds
  for:
  - action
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
  note: 'kept: Based Florentines: trait swaps and metadata uploads need an ECDSA signature from owner(); the owner
    is The Deed contract, which cannot sign, so both paths are dormant until the deed holder (codeless) claims ownership;
    ownership can then be moved before migrating. No ERC-1271 path. INFORMATIONAL PQ-17. Refuter agreed; no corrections.
    The holder''s own trait-change path is a separate added row.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateTokenPointer (lines 78-80) and adminStoreMetadata (110-112) require ECDSA.recover == owner(); owner is The Deed, whose codeless holder's claim() succeeds; TwoStepOwnable rotates"
  claims: "c200947c2106e5e579d242e183a216489ea9e3e22cde92b646510e03f3b453e8"
related: []
---

## What happens

Trait changes and metadata uploads need an ECDSA signature from the contract's owner; trait changes also need the holder's. Today the owner is a deed contract, which cannot sign, so both are dormant; the deed's holder can claim ownership. An owner whose account takes real code can no longer sign.

## Evidence

- [updateTokenPointer](https://etherscan.io/address/0x31bbc8af58717059a356fdef3d4b04160906feb1#code) recovers the holder's and the owner's signatures with ECDSA and requires the second to be the owner.
- The owner is [The Deed](https://etherscan.io/address/0xc5263b56d823ce6aa0291878dd2e2302d00401a1), a contract whose token holder can claim ownership of this collection.

## Reviewer notes

### Mechanism

updateTokenPointer (lines 44-93) recovers the token holder's EIP-712 signature with OpenZeppelin ECDSA.recover (line 67) and requires it to be ownerOf(tokenId) (line 69), then recovers an admin signature (line 78) and requires it to be owner() (line 80). adminStoreMetadata (lines 96-121) needs the same owner signature (lines 110-112) and a call from the token holder. ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 139); there is no ERC-1271 path. owner() is replaceable by TwoStepOwnable transferOwnership plus acceptOwnership. At the block owner() is The Deed (0xc5263b...), a contract with real code, so no owner signature can be produced and both signed paths are dormant. The Deed's state is active; its token 1 holder 0x482979... (no code) can call claim() (selector 0x4e71d92d) today: eth_call from it succeeds, from others it reverts NotDeedOwner. The Deed's bytecode calls transferOwnership (0xf2fde38b) on the address in its slot 8, which is this collection, so after claim and acceptOwnership the owner is the claimer's account, and the signed paths reopen. Swapping is enabled (manualSwapEnabled true, supply 1401 of 1401) and the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner or holder with code: ECDSA.recover only, compared with owner() and ownerOf (lines 67-80, 110-112).
- Ruled out: closed for good because the owner is already a contract: The Deed's token holder, an account without code, can claim ownership today (eth_call of claim() from it succeeds), and the claim calls transferOwnership on this collection.
- Ruled out: a fixed gas amount: Solidity ecrecover forwards all gas; nothing breaks under the change with nobody migrating.
- Ruled out: a separate notice beside this one: a token holder whose account takes real code can no longer sign trait changes; updateTokenPointer has no direct-call path (adminStoreMetadata takes a direct call but changes only metadata, not the trait combination). The reader may file it as its own row.
- Ruled out: recent signed use: the three latest traced transactions are setApprovalForAll with no recoveries; the card does not claim recent use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
