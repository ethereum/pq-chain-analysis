---
id: tenpercentnft-5b6f8486-fixed-signer
format: 2
title: Minters lose whitelist minting if the fixed owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner key's account takes real code; minters send the call and cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  name: TenPercentNFT
  code: verified
  code_url: https://etherscan.io/address/0x5b6f8486511b0f2bbe977d17547364ef2d3807c9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner account free of real code while whitelist minting is wanted, or deploy a new contract with
  a replaceable key.
evidence_level: source
checks:
- id: hash
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  lines:
  - 2230
  - 2232
  has: abi.encodePacked(owners[0], msg.sender,indexWL)
  says: the signed message includes owners[0], the caller's address and the whitelist index
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  line: 2233
  has: address signer = messagehash.toEthSignedMessageHash().recover(
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  line: 2237
  has: if (owner == signer) {
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: empty-rec
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  lines:
  - 429
  - 432
  has: if (signer == address(0)) {
  says: an ecrecover that returns no address is treated as an invalid signature
  for:
  - justification
  - what
- id: revert
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  line: 299
  has: 'revert("ECDSA: invalid signature");'
  says: the library reverts when the recovery yields no address
  for:
  - justification
  - what
- id: mintwl
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  line: 1972
  has: require(isWhiteList(_signature) == true
  says: the whitelist mint requires the signature check to pass
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  line: 1975
  has: _safeNFTMint(msg.sender);
  says: a passing whitelist check mints a token to the caller
  for:
  - what
- id: ctor
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  line: 1901
  has: owner = msg.sender;
  says: the owner key is set once, in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  lines:
  - 1864
  - 1867
  has: 'require(owner == msg.sender, "Ownable: caller is not the owner");'
  says: the owner acts directly through a caller check that keeps working with code
  for:
  - notes
- id: mintto
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  line: 2016
  has: function MintToAddress(address to) external onlyOwner{
  says: the owner can mint to any address without a signature
  for:
  - notes
- id: pause
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  line: 1873
  has: function AllPauseToggle() external onlyOwner{
  says: the owner can toggle the pause without a signature
  for:
  - notes
- id: owner-slot
  storage: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  slot: '0x25'
  is: '0x000000000000000000000000f4772e35c39afe6997489c5f6c8c9b957664b0f1'
  says: the stored owner at the block is 0xf4772e35c39afe6997489c5f6c8c9b957664b0f1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: allpause
  call: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: allPause()(bool)
  is: 'false'
  says: the contract is unpaused at the block
  for:
  - evidence-3
  - what
- id: costwl
  call: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: costWL()(uint256)
  is: '0'
  says: the whitelist mint price is zero at the block
  for:
  - evidence-3
- id: indexwl
  call: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: indexWL()(uint256)
  is: '8'
  says: the whitelist index is 8 at the block
  for:
  - evidence-3
- id: minted
  call: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: tokenCount()(uint256)
  is: '23'
  says: 23 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: maxsupply
  call: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: maxSupply()(uint256)
  is: '1111'
  says: the token cap is 1,111 at the block
  for:
  - evidence-3
  - what
- id: available
  call: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: availableTokenCount()(uint256)
  is: '1088'
  says: 1,088 of the 1,111 tokens are unminted at the block
  for:
  - notes
- id: signer-code
  code: '0xf4772e35c39afe6997489c5f6c8c9b957664b0f1'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0xf4772e35c39afe6997489c5f6c8c9b957664b0f1'
  is: '17'
  says: 'the owner account has sent 17 transactions: a live key'
  for:
  - action
  - evidence-2
  - justification
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: no-setowner
  selector: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: setOwner(address)
  absent: true
  says: the runtime has no setOwner(address) selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-transferowner
  selector: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: transferOwnership(address)
  absent: true
  says: the runtime has no transferOwnership(address) selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-setsigner
  selector: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: setSigner(address)
  absent: true
  says: the runtime has no setSigner(address) selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip1967
  storage: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is zero: this is not a proxy'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no-1271-legacy
  selector: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime has no legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for real code, keeps a 7702 delegation, and vouches only if the account's code
    ran first
  for:
  - justification
  - what
- id: mintwl-body
  source: '0x5b6f8486511b0f2bbe977d17547364ef2d3807c9'
  file: TenPercentNFT.sol
  lines:
  - 1971
  - 1979
  has: function MintWhiteList(bytes memory _signature) external payable ensureAvailabilityFor(1) Paused{
  says: MintWhiteList is external and takes only the signature; it mints to msg.sender and makes no call to the
    signer
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b6f8486, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: TenPercentNFT: isWhiteList (TenPercentNFT.sol 2225-2244) hashes owners[0], msg.sender and indexWL
    with keccak256 (2230-2232), applies toEthSignedMessageHash and recovers with OpenZeppelin ECDSA.recover (2233),
    returning true only when the result equals the private owner in storage slot 37 (0xf4772e35c39afe6997489c5f6c8c9b957664b0f1
    at the block). MintWhiteList (1971-1979) requires isWhiteList(_signature) and mints one token to msg.sender;
    it takes only the signature and makes no call to the owner. owner is written only in the constructor (1901,
    owner = msg.sender); no setter, not a proxy, EIP-1967 slot zero. The path is open at the block: allPause false,
    costWL 0, indexWL 8, 23 of 1,111 tokens minted, owner no code and nonce 17. A minter sends MintWhiteList directly
    and the hash binds msg.sender (2231), so the owner''s code cannot run first to vouch: PQ-17 INFORMATIONAL migration
    notice, impact liveness, unfixed no-vouch under the lead''s interim on #209. The owner can still mint to any
    address by MintToAddress (2016, onlyOwner) and toggle pause (1873, onlyOwner). Fix: keep the owner account free
    of real code while whitelist minting is wanted, or deploy a new contract with a replaceable key. Refuter r-5b6f8486
    agreed; no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isWhiteList recovers the constructor-set owner over msg.sender and indexWL; minters send MintWhiteList and cannot make it vouch (no-vouch); no setter or ERC-1271; no other card covers it."
  claims: "a9514893dbbc659507bbc1fb2b9be4c7f5ee5ab66839174d1972866b98d2d9e1"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Minters submit the whitelist signature and lose the mint; the owner key does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "0b202ab300797ab899b21b68b077649e0aac64e059de42de19e1bb812e8b4032"
related: []
---

## What happens

TenPercentNFT mints a whitelist token on an ECDSA signature recovering to its fixed owner key. Real code there makes recovery fail, so whitelist minting stops: minters lose the mint, the owner key does not lose, and cannot make it vouch. No function replaces the key; unpaused, 23 of 1,111 minted.

## Evidence

- [The verified source](https://etherscan.io/address/0x5b6f8486511b0f2bbe977d17547364ef2d3807c9#code) recovers the whitelist signature with ECDSA and requires the recovered address to equal the stored owner.
- [The owner account](https://etherscan.io/address/0xf4772e35c39afe6997489c5f6c8c9b957664b0f1) is written into storage only in the constructor, has no code at the block, and has sent 17 transactions.
- [At the block](https://etherscan.io/address/0x5b6f8486511b0f2bbe977d17547364ef2d3807c9#code) the contract is unpaused, with 23 of 1,111 tokens minted and a whitelist price of 0.

## Reviewer notes

### Mechanism

isWhiteList (TenPercentNFT.sol, lines 2225-2244) hashes owners[0], msg.sender and indexWL with keccak256, applies toEthSignedMessageHash and recovers the signer with OpenZeppelin ECDSA.recover, returning true only when the result equals the private owner in storage slot 37 (0xf4772e35c39afe6997489c5f6c8c9b957664b0f1 at the block). MintWhiteList (lines 1971-1979) requires isWhiteList(_signature) and mints one token to msg.sender; it takes only the signature and makes no call to the owner account. owner is written only in the constructor (line 1901, owner = msg.sender); no setter, not a proxy, and the EIP-1967 implementation slot is zero. The path is open at the block: allPause is false, costWL is 0, indexWL is 8, tokenCount is 23 of maxSupply 1,111; the owner account has no code and nonce 17. If the owner's account takes real code, ecrecover returns nothing and ECDSA.recover reverts with InvalidSignature, so MintWhiteList reverts. Minters lose the mint and the owner key does not lose. The amended EIP-8151 lets the owner's account vouch only where its code has run first; a minter sends MintWhiteList directly and the hash binds msg.sender (line 2231), so the owner's code cannot run first in a minter's transaction. The owner can still mint to any address by MintToAddress (line 2016, onlyOwner) and toggle the pause by AllPauseToggle (line 1873, onlyOwner), msg.sender checks that keep working with real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime; isWhiteList compares ECDSA recovery with owner (line 2237).
- Ruled out: a way to replace the key: owner is written only in the constructor (line 1901); no setOwner, transferOwnership or setSigner selector; the EIP-1967 slots are zero.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (ecrecover at line 429) and the owner has no code at the block.
- Ruled out: a closed path: allPause is false, costWL is 0, indexWL is 8 and 1,088 of 1,111 tokens are unminted at the block.
- Ruled out: a direct path: Mint() is the paid public sale and MintToAddress is onlyOwner; neither gives the free whitelist mint.
- Ruled out: the interim no-vouch reading: the minter loses the mint and the owner key does not lose; third-party holds (#3442, #3437; #4368).
- Ruled out: a vouch by the owner: MintWhiteList takes only the signature (lines 1971-1979); the contract makes no call to the owner and the hash binds msg.sender (line 2231), so the owner's code cannot run first in a minter's transaction.
- Ruled out: value: the contract holds no ETH at the block; what stops is the whitelist mint path, not funds.
- Ruled out: copies: none in the dossier; this address alone runs the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
