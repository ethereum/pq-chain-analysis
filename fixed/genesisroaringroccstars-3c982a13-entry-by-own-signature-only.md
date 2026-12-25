---
id: genesisroaringroccstars-3c982a13-entry-by-own-signature-only
format: 2
title: Token renters lose marketplace breeding if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a renter with real code; the other owner sends and loses the breeding, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  name: GenesisRoaringRoccstars
  code: verified
  code_url: https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20601758550ea4391cda5a8e2c47b462f3f31c30'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell renters to finish marketplace breeding before their account takes real code; another owner sends the
  call.
evidence_level: source
checks:
- id: code
  code: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  is: contract
  bytes: 22703
  says: the address runs its verified code directly, 22,703 bytes
  for:
  - notes
- id: breed
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  line: 123
  has: function breedUsingMarketplace(uint256 firstTokenId, uint256 secondTokenId, bool instantCooldown, address
    renter,
  says: breedUsingMarketplace is the marketplace entry point taking a listing signature
  for:
  - evidence-1
  - evidence-2
  - what
- id: hashlisting
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  lines:
  - 78
  - 84
  has: function hashListing(uint256 tokenId, uint256 rentalFee, uint256 expiry) public pure returns (bytes32) {
  says: hashListing binds the token id, rental fee and expiry
  for:
  - what
- id: hashtoverify
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  line: 136
  has: 'bytes32 hashToVerify = hashListing(acceptorIsFirstOwner ? secondTokenId : firstTokenId, rentalFee, expiry);'
  says: the hash covers the renter's token id, the fee and the expiry
  for:
  - what
- id: recover
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  line: 137
  has: require(renter == hashToVerify.toEthSignedMessageHash().recover(listingSignature), "Invalid listing signature");
  says: the recovered signer must equal the renter named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: zero
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery becomes address zero and reverts
  for:
  - justification
  - what
- id: ownercheck
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  lines:
  - 130
  - 132
  has: 'hasDepositsOrOwns(acceptorIsFirstOwner ? msg.sender : renter, tokenIds)'
  says: the caller must own one token and the renter the other
  for:
  - evidence-2
- id: fee
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  line: 140
  has: roarTokenContractInstance.transferFrom(msg.sender, renter, rentalFee * 10 ** 18);
  says: the caller pays the rental fee to the renter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  line: 143
  has: _safeMint(msg.sender, _tokenIdCounter.current());
  says: the caller receives the new cub
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  line: 139
  has: 'roarTokenContractInstance.burnFrom(msg.sender, instantCooldown ? (mintRoarPrice + cooldownPillPrice) * 10
    ** 18 : mintRoarPrice * 10 ** 18);'
  says: the caller pays the roar token mint cost
  for:
  - notes
- id: breedgen
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  lines:
  - 100
  - 108
  has: require(genesisRoarStakingContractInstance.hasDepositsOrOwns(msg.sender, tokenIds), "Not owner");
  says: breedGenesisLeaders requires the caller to own both tokens
  for:
  - notes
- id: reaches
  call: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  fn: breedUsingMarketplace(uint256,uint256,bool,address,bool,uint256,uint256,bytes)
  args:
  - 1
  - 2
  - true
  - '0x00000000000000000000000000000000000000bb'
  - true
  - 0
  - 9999999999
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Invalid listing signature
  override:
    '0x3faf5ec3b197d77af93d4155bf96cef9e0cfcc8b':
      code: '0x600160005260206000f3'
    '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x0000000000000000000000b44b7e7988a225f8c479cb08a63c04e0039b53ff01'
  says: with counter and breeding overridden and staking stubbed true, caller 0x00000000000000000000000000000000000000aa
    reaches the renter check
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
- id: no1271legacy
  selector: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature function
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: active
  call: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  fn: breedingIsActive()(bool)
  args: []
  is: false
  says: breeding is switched off at the block
  for:
  - evidence-2
  - what
- id: total
  call: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  fn: totalSupply()(uint256)
  args: []
  is: 100
  says: 100 tokens exist at the block
  for:
  - evidence-2
  - what
- id: max
  call: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  fn: maxTokenSupply()(uint256)
  args: []
  is: 100
  says: the maximum supply is 100 at the block
  for:
  - what
- id: counter
  storage: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  slot: '0xb'
  is: 100
  says: the token counter is 100 at the block, at the maximum
  for:
  - what
- id: owner
  call: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  fn: owner()(address)
  args: []
  is: '0x20601758550ea4391cda5a8e2c47b462f3f31c30'
  says: the owner at the block is 0x20601758550ea4391cda5a8e2c47b462f3f31c30
  for:
  - what
- id: ownercode
  code: '0x20601758550ea4391cda5a8e2c47b462f3f31c30'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x20601758550ea4391cda5a8e2c47b462f3f31c30'
  is: 1452
  says: the owner has sent 1,452 transactions
  for:
  - what
- id: flip
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  lines:
  - 67
  - 69
  has: function flipBreedingState() public onlyOwner {
  says: the owner can toggle breeding with flipBreedingState
  for:
  - what
- id: setvars
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  lines:
  - 71
  - 76
  has: maxTokenSupply = maxCubSupply;
  says: the owner can set the maximum supply with setVariables
  for:
  - what
- id: onlyowner
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner restricts the call to the owner
  for:
  - what
- id: setaddr
  source: '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  file: GenesisRoaringRoccstars.sol
  lines:
  - 61
  - 65
  has: signerAddress = newSignerAddress;
  says: setAddresses writes the stored signerAddress
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c982a13, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GenesisRoaringRocStars: breedUsingMarketplace requires the renter''s ECDSA listing signature, and
    another token owner sends the call, so a renter whose account takes real code cannot vouch; no ERC-1271 selectors
    and no direct rental path; the path is dormant at the block: breedingIsActive is false and totalSupply is at
    maxTokenSupply, and the owner 0x2060...1c30 is a code-less EOA (nonce 1452) that can reopen via flipBreedingState
    and setVariables. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling
    of 2026-12-21 15:00 on #4194: the signer loses, and another party (the token owner) sends the checking call,
    which the card''s check names; until the owner rules, such rows do not move to fixed/. The refuter agreed with
    no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GenesisRoaringRoccstars.sol 123-146: breedUsingMarketplace requires the renter's ECDSA listing signature and another token owner sends the call; no ERC-1271 selectors or direct rental path; breedingIsActive false and totalSupply at maxTokenSupply (100), owner 0x20601758 (code-less, nonce 1452) can reopen via flipBreedingState/setVariables; holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (owner sends, renter cannot vouch)."
  claims: "5ee32b8cd7ee29a3fbd3d4c0706c2d6a1167c1c5920369d037070d0949c8a86b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the other owner sends the call and loses the breeding when the renter's signature fails, so it calls the renter's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The other owner sends the call and loses the breeding if the renter's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "915ec7bb8ecb56b1db0a654114defe290b683f1a86dc36553335bc4b8bb47fb5"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and ownercheck show the breeding owner sends and loses the breeding when the renter's signature fails, so it calls that wallet first: covered"
  claims: "915ec7bb8ecb56b1db0a654114defe290b683f1a86dc36553335bc4b8bb47fb5"
related: []
---

## What happens

Token owners rent out tokens for breeding with signed listings, and the recovered address must equal the renter. The owner who breeds sends the call and loses the breeding if that fails, so it can call the renter's wallet first. Breeding is off with all 100 tokens minted.

## Evidence

- [breedUsingMarketplace](https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code) recovers the renter with ECDSA and requires the result to equal renter, with no ERC-1271 path.
- [breedUsingMarketplace](https://etherscan.io/address/0x3c982a130a228ede6d7e0a460dfb92dfe2da97fa#code) is sent by another owner, who pays the fee and gets the cub; breeding is off, 100 tokens minted.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

breedUsingMarketplace (GenesisRoaringRoccstars.sol, 123-146) checks counter < maxTokenSupply (124), breedingIsActive (125), expiry (126) and hasDepositsOrOwns for msg.sender and renter's tokens (130-132). It hashes the renter's token id, rentalFee and expiry (136, 78-84), applies the Ethereum prefix (ECDSA.sol 93-96) and requires renter == ECDSA.recover(listingSignature) (137). ECDSA.recover calls ecrecover with all gas (ECDSA.sol 79) and reverts on zero (80); no ERC-1271 branch. Then msg.sender burns roar tokens (139), pays rentalFee to renter (140) and receives the new cub (143); the renter is not called before the check (128-137). At the block breeding is off (flag in slot 19), counter 100, maxTokenSupply 100, totalSupply 100; owner 0x20601758550ea4391cda5a8e2c47b462f3f31c30 is an EOA (nonce 1452) and onlyOwner lets it toggle breeding (67-69) and raise the cap (71-76), so the path is dormant, not closed. Under EIP-8151 real code recovers nothing, so ECDSA.recover reverts "ECDSA: invalid signature"; an EIP-7702 delegation still recovers. The other owner sends the call and loses the breeding when the renter's signature fails, so it can call the renter's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover is called directly (137); neither isValidSignature selector is in the runtime code (no1271, no1271legacy).
- Ruled out: Direct call: breedGenesisLeaders needs both tokens held by caller (breedgen); breedUsingMarketplace needs renter's signature (recover).
- Ruled out: The renter as sender: no caller gate; msg.sender holds one token and renter the other (ownercheck), pays the fee and gets the new cub (fee, mint); caller 0x00000000000000000000000000000000000000aa reaches the renter check with guards overridden (reaches). If renter holds both tokens, breedGenesisLeaders does the same unsigned (breedgen).
- Ruled out: A stored key: the comparison is with renter (recover), not signerAddress, which setAddresses writes (setaddr).
- Ruled out: Not rechecked later: the signature is checked in the same call (recover).
- Ruled out: No fixed gas: ecrecover gets all remaining gas (ecrecover).
- Ruled out: A closed path: breeding is off and counter 100 at maxTokenSupply 100 (active, max, counter, total); owner EOA nonce 1452 (owner, ownercode, ownernonce) can toggle breeding and cap (flip, setvars, onlyowner), so dormant, not closed.
- Ruled out: Funds: contract holds 0 ETH (eth); caller pays the fee to renter and burns the mint cost (fee, burn).
- Ruled out: Not an implementation or copy: own code runs here directly (code); no copies or dependents listed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
