---
id: ghostcastle-d34d2f95-fixed-signer
format: 2
title: GhostCastle mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer's account takes real code; holders submit its signatures and cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  name: GhostCastle
  code: verified
  code_url: https://etherscan.io/address/0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account an EOA, or deploy a new contract with a new signer, before it takes real code.
evidence_level: source
checks:
- id: mint-fn
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  lines:
  - 40
  - 53
  has: function mint(uint256 wggTokenId, bytes memory sign) external
  says: mint is the public function that takes the signature
  for:
  - evidence-1
  - what
- id: signer
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  line: 24
  has: address private constant SIGNER = 0x0Ac584A240fbae9e6403c569A7cE29fC5C4d8912;
  says: the signer is a constant fixed in the code
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: recover
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  line: 47
  has: 'require(digest.recover(sign) == SIGNER, "mint: Invalid signer");'
  says: mint recovers the signature with ECDSA and requires it to equal the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  line: 46
  has: bytes32 digest = keccak256(abi.encodePacked(wggTokenId));
  says: the signed digest covers only the token id
  for:
  - evidence-1
- id: caller-owner
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  line: 44
  has: 'require(_weirdoGhostGang.ownerOf(wggTokenId) == msg.sender, "mint: This token is not yours");'
  says: the caller must own the WeirdoGhostGang NFT for that token id
  for:
  - evidence-1
  - justification
  - what
- id: caller-eoa
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  line: 41
  has: 'require(Address.isContract(msg.sender) == false, "mint: Prohibit contract calls");'
  says: the caller must hold no code
  for:
  - justification
  - what
- id: mint-to
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  line: 51
  has: _mint(msg.sender, tokenId, 1, "0");
  says: a valid signature mints the token to the caller
  for:
  - justification
  - what
  - whose
- id: counter-inc
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  line: 49
  has: _mintedCounter.increment();
  says: each mint increments the minted counter
  for:
  - evidence-2
- id: cap-line
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: contracts/GhostCastle.sol
  line: 43
  has: 'require(_mintedCounter.current() + 1 <= TOTAL_SUPPLY, "mint: Mint would exceed max supply");'
  says: mint stops when the minted counter would pass the supply cap
  for:
  - what
- id: ecdsa-zero
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: if (signer == address(0)) {
  says: a recovery that returns no address is rejected as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'an empty recovery makes mint revert with ECDSA: invalid signature'
  for:
  - what
- id: ecdsa-gas
  bytecode: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  has: 600060018787878760405160008152602001604052604051612a109493929190614bee565b6020604051602081039080840390855afa15
  says: the recovery calls the precompile with GAS, all remaining gas, and checks success
  for:
  - what
- id: signer-bytecode
  bytecode: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  has: 730ac584a240fbae9e6403c569a7ce29fc5c4d8912
  says: the runtime code embeds the constant signer address
  for:
  - action
  - evidence-3
- id: signer-code
  code: '0x0ac584a240fbae9e6403c569a7ce29fc5c4d8912'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x0ac584a240fbae9e6403c569a7ce29fc5c4d8912'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: minted
  call: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  fn: mintedCount()(uint256)
  is: 2195
  says: 2,195 tokens are minted at the block
  for:
  - evidence-2
  - what
- id: total
  call: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  fn: totalSupply()(uint256)
  is: 5555
  says: the supply cap is 5,555 tokens
  for:
  - evidence-2
  - what
- id: nft-slot
  storage: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  slot: '0x6'
  is: '0x0000000000000000000000009401518f4ebba857baa879d9f76e1cc8b31ed197'
  says: storage slot 6 holds the WeirdoGhostGang NFT contract
  for:
  - evidence-1
  - what
- id: nft-name
  call: '0x9401518f4ebba857baa879d9f76e1cc8b31ed197'
  fn: name()(string)
  is: Weirdo Ghost Gang
  says: the NFT contract at slot 6 is named Weirdo Ghost Gang
  for:
  - evidence-1
  - what
- id: nft-owner
  call: '0x9401518f4ebba857baa879d9f76e1cc8b31ed197'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x7206C7D6620EbD52ed29976351fC0ce09c3d5462'
  says: token 1 of the collection has an owner at the block
  for:
  - notes
- id: no-1271
  selector: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - evidence-3
- id: no-1271-legacy
  selector: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy ERC-1271 signature check
  for:
  - evidence-3
- id: mint-sel
  selector: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  fn: mint(uint256,bytes)
  says: the runtime code exposes the mint(uint256,bytes) function
  for:
  - notes
- id: no-upgrade
  selector: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) selector
  for:
  - action
  - evidence-3
- id: eip1967-impl
  storage: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - action
  - evidence-3
- id: eip1967-admin
  storage: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is zero at the block
  for:
  - notes
- id: code-contract
  code: '0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0'
  is: contract
  bytes: 19561
  says: the address holds the contract code itself, not a delegation
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d34d2f95, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card does not say whether the signed path is live, dormant or closed; at the block
    it is open (mintedCount 2,195 below TOTAL_SUPPLY 5,555, no pause, token 1 unminted with an EOA owner, and a
    call reaches the signature check) but idle: the census''s tail table (studies/ecrecover-caller-census/results/tail.csv
    line 1787) records 2,196 recoveries for this code, the last at block 19,947,406, far below the pinned block
    26,438,999. Say the path is open but idle. (the card was edited after this answer)'
- who: reader-200, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GhostCastle 0xd34d2f95: mint takes a signature recovering to the constant SIGNER 0x0Ac584A2...8912
    (no setter, no upgrade), with guards that the caller holds no code, owns the WeirdoGhostGang NFT, and the cap
    is 5,555. Migration notice (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party): holders submit the
    signer''s signature and lose the mint if its account takes real code, while the signer loses nothing; the signer
    cannot send mint itself (it does not own the holder''s NFT and the token goes to msg.sender). Refuter objection
    accepted: the card now states the path''s state (live/open with 2,195 of 5,555 minted, though idle: the census
    tail''s last recovery is block 19,947,406) in what-1, mechanism and ruled_out. Fix: keep the signer account
    an EOA, or deploy a new contract with a new signer, before it takes real code.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: mint recovers ecrecover to the constant signer and requires the caller's NFT, cap open 2,195 of 5,555; holders lose, third-party"
  claims: "1b7ad4e46a6511c2c208ea76bdfa6f4a743c887e3e611e2a3a1b272ed26422f7"
related: []
---

## What happens

GhostCastle mints to a WeirdoGhostGang NFT holder on a signature from a signer fixed in code; the path is live, 2,195 of 5,555 minted. If the signer's account takes real code, mint reverts; a warm signer does not help and holders cannot make it vouch. An EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0#code) recovers the signature with ECDSA, requires it to equal the constant signer, and requires the caller to own the WeirdoGhostGang NFT.
- [The signer](https://etherscan.io/address/0x0Ac584A240fbae9e6403c569A7cE29fC5C4d8912) is an account without code at the block; 2,195 of 5,555 tokens are minted.
- [The contract](https://etherscan.io/address/0xd34d2f953cfdbd16a62c764f6d60fcd57506cbe0#code) has no ERC-1271 path, and the signer is a constant that no function replaces.

## Reviewer notes

### Mechanism

mint(uint256 wggTokenId, bytes sign) is at GhostCastle.sol lines 40-53. Guards: caller holds no code (41), token id not minted (42), _mintedCounter + 1 <= TOTAL_SUPPLY = 5555 (43, 19), and _weirdoGhostGang.ownerOf(wggTokenId) == msg.sender (44). _weirdoGhostGang is set only in the constructor (32); slot 6 holds 0x9401518f4ebba857baa879d9f76e1cc8b31ed197 (Weirdo Ghost Gang). digest = keccak256(abi.encodePacked(wggTokenId)) (46); digest.recover(sign), OpenZeppelin ECDSA 4.5.0 (47), must equal SIGNER, a private constant 0x0Ac584A240fbae9e6403c569A7cE29fC5C4d8912 (24). ECDSA.recover reverts when ecrecover returns address(0) (ECDSA.sol 169-172, 26-27). On success it increments _mintedCounter (49), mints tokenId 1 + random() % 3 to msg.sender (51) and sets mintedToken[wggTokenId] = true (52). At the block mintedCount() is 2195 of 5555, the signer has no code and nonce 0, so the path is open though idle (census tail: last recovery block 19,947,406, a lead). SIGNER is a constant with no setter and no upgrade path (no proxy; EIP-1967 slots zero; no upgradeTo). Under EIP-8151, real code at SIGNER makes ecrecover return zero and mint revert; holders submit the signature and the signer cannot send mint itself (it does not own the holder's NFT, would fail line 41, and the token goes to msg.sender), so unfixed: third-party. An EIP-7702 delegation at the signer still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: mint calls ECDSA.recover only; neither isValidSignature selector is in the runtime.
- Ruled out: a way to replace the signer: SIGNER is a constant (24); not a proxy (EIP-1967 slots zero, no upgradeTo selector); no function writes it.
- Ruled out: a closed path: mintedCount is 2,195 against a cap of 5,555; mint has no pause or window, and the signer has no code; the path is open though idle (census tail: last recovery block 19,947,406).
- Ruled out: an empty answer taken as a match: OpenZeppelin's recover reverts when ecrecover returns zero (ECDSA.sol 169-172, 26-27).
- Ruled out: a fixed gas amount: the precompile gets GAS, all remaining gas (bytecode), so the price change does not stop mint.
- Ruled out: a signature another party already relied on: the holder submits the signature in the same call that mints.
- Ruled out: a direct call without the signature: mint requires digest.recover(sign) == SIGNER; the constructor mints token 0 once (line 33).
- Ruled out: an EIP-7702 delegation at the signer: it still recovers; only real code stops mint.
- Ruled out: other copies: the dossier lists none; this address alone runs the code.
- Ruled out: coverage by the amended text: holders who lose are not the signer; the signer cannot send mint itself (the caller must own the NFT and hold no code), so a warm signer or a vouch does not help.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
