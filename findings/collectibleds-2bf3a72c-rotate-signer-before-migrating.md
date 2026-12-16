---
id: collectibleds-2bf3a72c-rotate-signer-before-migrating
format: 2
title: collectibleds minting stops once the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can transfer ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  name: collectibleds
  code: verified
  code_url: https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda49994e683cc25b5a7c1f82ac3ede10b74f2798'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key before moving the owner's account to real code.
evidence_level: source
checks:
- id: owner
  call: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  fn: owner()(address)
  is: '0xda49994e683cc25b5a7c1f82ac3ede10b74f2798'
  says: the stored owner at the block is 0xda49994e683cc25b5a7c1f82ac3ede10b74f2798
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xda49994e683cc25b5a7c1f82ac3ede10b74f2798'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xda49994e683cc25b5a7c1f82ac3ede10b74f2798'
  min: 1
  says: the owner has sent transactions, so it is an externally owned account
  for:
  - evidence-2
  - what
- id: verify-hash
  source: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  file: collectibleds.sol
  lines:
  - 889
  - 890
  has: bytes32 hash = keccak256(abi.encodePacked(this, caller, tokenURI, sign.nonce));
  says: the signed hash covers this contract, the caller, the token URI and a nonce
  for:
  - what
- id: verify-owner
  source: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  file: collectibleds.sol
  line: 891
  has: require(owner == ecrecover(
  says: the recovered signer must equal the stored owner, or the call reverts
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: create
  source: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  file: collectibleds.sol
  lines:
  - 903
  - 908
  has: 'function createCollectible(string memory tokenURI, uint256 fee, Sign memory sign) public returns (uint256)
    { require(!usedNonce[sign.nonce],"Nonce : Invalid Nonce"); usedNonce[sign.nonce] = true; uint256 newItemId =
    tokenCounter; verifySign(tokenURI, msg.sender, sign); _safeMint(msg.sender, newItemId, fee);'
  says: createCollectible verifies the owner's signature with the caller and token URI, then mints to the caller
  for:
  - evidence-1
  - evidence-3
  - what
- id: transfer
  source: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  file: collectibleds.sol
  lines:
  - 882
  - 887
  has: 'function transferOwnership(address newOwner) public onlyOwner returns(bool){ require(newOwner != address(0),
    "Ownable: new owner is the zero address"); emit OwnershipTransferred(owner,newOwner); owner = newOwner; return
    true; }'
  says: transferOwnership replaces the stored owner with a new non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  file: collectibleds.sol
  lines:
  - 877
  - 880
  has: 'require(owner == msg.sender, "Ownable: caller is not the owner");'
  says: owner-only functions require the caller to be the stored owner
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  fn: totalSupply()(uint256)
  is: 1
  says: one collectible exists at the block
  for:
  - evidence-3
- id: bad-sig
  call: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  fn: createCollectible(string,uint256,(uint8,bytes32,bytes32,uint256))(uint256)
  args:
  - ''
  - 0
  - - 27
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 999999
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Owner sign verification failed
  says: a call with a zero signature reverts with Owner sign verification failed
  for:
  - what
- id: no-1271
  selector: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: transfer-from
  source: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  file: collectibleds.sol
  lines:
  - 701
  - 705
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom requires the caller to be the token's owner or an approved operator
  for:
  - notes
- id: approved-or-owner
  source: '0x2bf3a72ce029412f24145238f8cedfe5d46e0354'
  file: collectibleds.sol
  lines:
  - 741
  - 745
  has: return (spender == owner || getApproved(tokenId) == spender || ERC721.isApprovedForAll(owner, spender));
  says: moving a minted collectible needs the token's owner or an approved operator, not the contract owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2bf3a72c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: collectibleds mints only when ecrecover returns the stored owner, which can move ownership to
    a new key with transferOwnership. The study filed the row LOW; a notice that breaks only when that key holder
    moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every part: one mint
    path checks the signature, the owner has no code, and there is no ERC-1271 path or fixed gas. No correction
    to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: createCollectible recovers the owner's signature with ECDSA, the owner can transfer ownership, and the owner has no code at the block."
  claims: "6d77bed5e532d336058b5a751ee6c657e38451e41b2b649cd6aacc8561395491"
related: []
---

## What happens

Minting needs the owner's ECDSA signature over the token URI, caller and nonce. The owner has no code and can transfer ownership to a new key. Once the owner's account takes real code, its signatures stop recovering and minting fails until the key is replaced; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354#code) recovers the signer with ECDSA and requires it to equal the stored owner before minting to the caller.
- [The owner](https://etherscan.io/address/0xda49994e683cc25b5a7c1f82ac3ede10b74f2798) is an account with no code and can call `transferOwnership` to replace itself.
- [The contract](https://etherscan.io/address/0x2bf3a72ce029412f24145238f8cedfe5d46e0354) has minted one collectible; further mints need the owner's signature.

## Reviewer notes

### Mechanism

verifySign (collectibleds.sol, lines 889-892) hashes this contract, the caller, the token URI and sign.nonce, prefixes the Ethereum signed message header, and requires the recovered signer to equal the stored owner, reverting with "Owner sign verification failed" otherwise. createCollectible (lines 903-912) is public: it marks the nonce used, calls verifySign(tokenURI, msg.sender, sign), mints the new token to msg.sender and stores the token URI. The constructor sets owner = msg.sender (line 874); transferOwnership (lines 882-887) stores a new owner, and the onlyOwner modifier (lines 877-880) lets only the current owner call it. At block 26,438,999 owner() is 0xdA49994E683Cc25B5a7c1F82aC3edE10b74F2798, an account with no code (nonce 13); totalSupply() is 1 and tokenCounter() is 2, so one collectible has been minted through the signed path. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so while the stored owner is unchanged every createCollectible call reverts; an EIP-7702 delegation still recovers. The owner can transfer ownership before its account takes real code, and any account it names with no real code can then sign.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path or code-size branch: the verified source has a single ecrecover call (line 891) and the ERC-1271 selector is absent from the runtime code.
- Ruled out: No fixed gas amount and no activation-day failure: ecrecover is the Solidity builtin called directly (line 891), not a low-level call with a literal gas cap; the dossier holds no replay and nothing else here reads a signature.
- Ruled out: No direct mint path: the only call to _safeMint is in createCollectible (line 908), which always calls verifySign first (line 907); _mint and _safeMint are internal.
- Ruled out: Not an unused implementation: this address is not a proxy, its own owner() is set, and it has minted one collectible (totalSupply 1, tokenCounter 2).
- Ruled out: The minted collectible does not depend on the owner's key: transferFrom checks the token owner or an approved operator (lines 701-705, 741-745), so the impact is liveness, not funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
