---
id: claimablenftvault-aac01e44-fixed-signer
format: 2
title: ClaimableNftVault claim vouchers stop if the owner's account takes real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the owner's account takes real code; the NFTs held then lock and claimants cannot
  claim.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  name: ClaimableNftVault
  code: verified
  code_url: https://etherscan.io/address/0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x40a309618da704aa8c3e56a569aed4dd01cab006'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Claim the 3 NFTs out with self-signed vouchers before the owner's account takes real code; an EIP-7702 delegation
  is safe.
evidence_level: source
checks:
- id: immutable
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  line: 12
  has: address public immutable owner;
  says: the owner is an immutable address fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  line: 25
  has: owner = msg.sender;
  says: the constructor sets the owner once, to the deployer
  for:
  - action
  - evidence-2
  - what
- id: claim-recover
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  lines:
  - 46
  - 47
  has: address recovered = message.toEthSignedMessageHash().recover(signature); require(recovered == owner, "Invalid
    signature");
  says: claim recovers the voucher's signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-msg
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  line: 43
  has: bytes32 message = keccak256(abi.encodePacked(address(this),block.chainid,collection,tokenId,nonce));
  says: the voucher is bound to this vault, chain, collection, token and nonce
  for:
  - what
- id: claim-transfer
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  line: 51
  has: IERC721(collection).transferFrom(address(this), msg.sender, tokenId);
  says: a passing claim transfers the NFT from the vault to the caller
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
  - whose
- id: claim-path
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  lines:
  - 46
  - 51
  has: address recovered = message.toEthSignedMessageHash().recover(signature); require(recovered == owner, "Invalid
    signature"); usedClaims[message] = true; IERC721(collection).transferFrom(address(this), msg.sender, tokenId);
  says: after the signer check the claim marks the voucher used and sends the NFT to the caller, with no call to
    the owner
  for:
  - justification
  - what
  - whose
- id: claim-guard
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  lines:
  - 41
  - 44
  has: require(approvedCollections[collection], "Collection not supported"); bytes32 message = keccak256(abi.encodePacked(address(this),block.chainid,collection,tokenId,nonce));
    require(!usedClaims[message], "Claim already used");
  says: a claim needs an approved collection and a voucher not used before
  for:
  - notes
- id: recover-empty
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - what
- id: recover-call
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 91
  - 95
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error, bytes32 errorArg) = tryRecover(hash, signature); _throwError(error, errorArg); return recovered;
    }
  says: recover passes the error from tryRecover to _throwError
  for:
  - what
- id: recover-revert
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: an invalid recovery reverts the call with ECDSAInvalidSignature
  for:
  - what
- id: owner-call
  call: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  fn: owner()(address)
  is: '0x40a309618da704aa8c3e56a569aed4dd01cab006'
  says: owner() returns 0x40a3...b006 at the block
  for:
  - what
- id: owner-code
  code: '0x40a309618da704aa8c3e56a569aed4dd01cab006'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x40a309618da704aa8c3e56a569aed4dd01cab006'
  is: 31
  says: the owner account has sent 31 transactions
  for:
  - action
  - evidence-2
- id: no1271
  selector: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - notes
- id: add-collection
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  lines:
  - 31
  - 33
  has: function addCollection(address collection) external onlyOwner { approvedCollections[collection] = true; }
  says: the owner can approve collections for claims
  for:
  - notes
- id: withdraw
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: src/contracts/ClaimableNftVault.sol
  lines:
  - 56
  - 62
  has: 'function withdraw() external onlyOwner { uint256 balance = address(this).balance; require(balance > 0, "No
    ETH to withdraw"); (bool success, ) = payable(owner).call{value: balance}(""); require(success, "Withdraw failed");
    }'
  says: withdraw sends the vault's ETH to the owner only
  for:
  - evidence-3
- id: claim-caller
  call: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x8d9fa7bb00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041466f2d78d2fde67c23c8d39bc9001e0afc04beed75916a11922a7415a49d03877e58bb941fc830b0a456da8f01b5ca985b85f88c9da940c4d58ea22338e9ab001c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb':
      stateDiff:
        '0xd6f751104ddfead9549c96fabdbd4d2fc6876c8cd9a49ea4a821de938f71a011': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a claim from another address with the collection approved in a hypothetical state reaches the owner check
    and reverts Invalid signature
  for:
  - what
  - whose
- id: ecrecover-src
  source: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ecrecover is called by the Solidity builtin with no fixed gas argument
  for:
  - notes
- id: vault-code
  code: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  is: contract
  bytes: 4634
  says: the address runs 4,634 bytes of contract code, not a delegation
  for:
  - notes
- id: held-nfts
  call: '0xadc28cac9c1d53cc7457b11cc9423903dc09dddc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  is: 3
  says: the vault holds 3 NFTs of this collection at the block
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: collection-approved
  call: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  fn: approvedCollections(address)(bool)
  args:
  - '0xadc28cac9c1d53cc7457b11cc9423903dc09dddc'
  is: true
  says: the collection whose NFTs the vault holds is approved for claims
  for:
  - evidence-3
  - what
  - whose
- id: collection-name
  call: '0xadc28cac9c1d53cc7457b11cc9423903dc09dddc'
  fn: name()(string)
  is: Sketchy Ape Book Club
  says: the collection holding the 3 NFTs is Sketchy Ape Book Club
  for:
  - evidence-3
  - what
- id: vault-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  is: 0
  says: the vault holds 0 ETH at the block
  for:
  - notes
- id: last-claim-tx
  tx: '0x0dba82c126df9f0a9a931dd3017886923727760c6fb88881911430dc28490f7c'
  to: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  ok: true
  says: the last claim transaction succeeded at block 22659071
  for:
  - notes
- id: last-claim-log
  logs: '0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb'
  topic: '0xf7a40077ff7a04c7e61f6f26fb13774259ddf1b6bce9ecf26a8276cdd3992683'
  from: 22659071
  to: 22659071
  count: 1
  has: 98a620c0e6e50251c409e760ccd2b7254e0b52be
  says: one Claimed event was emitted at block 22659071, for claimer 0x98a6...52be
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aac01e44, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the vault holds 3 NFTs of the approved Sketchy Ape Book Club collection at the block;
    claim is the only exit and needs the owner''s ECDSA signature, so if the owner''s account takes real code unprepared
    those 3 NFTs lock; impact should be funds-locked, not liveness, and What happens should state the held NFTs.;
    action: deploying a new vault with a replaceable signer does not move the 3 NFTs out of the old vault; the action
    should tell the owner to claim the 3 NFTs out with self-signed vouc (the card was edited after this answer)'
- who: reader-198, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ClaimableNftVault (verified, not a proxy): claim transfers an NFT from the vault to the caller on
    an ECDSA voucher from the immutable owner set in the constructor (no setter or upgrade). The vault holds 3 Sketchy
    Ape Book Club NFTs (approved collection) and 0 ETH at the block; claim is the only NFT exit, so if the owner''s
    account takes real code unprepared those 3 NFTs lock: PQ-17 fixed-signer, INFORMATIONAL, impact funds-locked,
    unfixed: third-party, whose users. Refuter objected to impact (liveness) and action (deploy a new vault): reader
    agreed, set impact funds-locked, rewrote action to claim the 3 NFTs out with self-signed vouchers before the
    move or keep the owner''s account free of real code, added the held-NFTs and collection checks and the held-NFTs
    sentence to What happens and Evidence. Corrected draft accepted.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: claim needs the immutable owner's ECDSA voucher; the vault holds 3 approved-collection NFTs and 0 ETH, so if the owner's account takes real code unprepared they lock."
  claims: "80a927b5e7b7c4f26998539f930dd1fb164d83f9e27ca0f8f68476f30a7d6c60"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "b5ecdfce1ac7e7c6a51eaacbe8a9aeea71d2f4be499216e9289f895239cf3bf2"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and header facts re-ran ok, no other card covers this issue; the owner is immutable and the owner claiming them out is the signer acting, not a fix: CRITICAL by R3/R4."
  claims: "b5ecdfce1ac7e7c6a51eaacbe8a9aeea71d2f4be499216e9289f895239cf3bf2"
related: []
---

## What happens

The vault sends a claimant an NFT on a voucher signed by its owner. The owner is fixed at deployment; nothing replaces it. It holds 3 Sketchy Ape Book Club NFTs; claims revert and they lock if the owner's account takes real code. An EIP-7702 delegation works; claimants cannot make it vouch.

## Evidence

- [claim](https://etherscan.io/address/0xaac01e44a0ea0c1159c4f20b465fdd0602fc55fb#code) recovers the voucher signer with ECDSA, requires it to equal the immutable owner, and sends the NFT to the caller.
- [The owner account](https://etherscan.io/address/0x40a309618da704aa8c3e56a569aed4dd01cab006) has no real code at the block and has sent 31 transactions; only the constructor sets it.
- The vault holds [3 Sketchy Ape Book Club NFTs](https://etherscan.io/address/0xadc28cac9c1d53cc7457b11cc9423903dc09dddc) at the block, an approved collection; claim is the only NFT exit.

## Reviewer notes

### Mechanism

ClaimableNftVault is verified source, not a proxy (no DELEGATECALL or upgrade selector), with no ERC-1271 selector. owner is address public immutable owner (ClaimableNftVault.sol line 12), set once in the constructor to msg.sender (line 25); nothing else writes it. claim (lines 35-54) requires an approved collection (approvedCollections, set by addCollection), builds the message (line 43), rejects a used message (line 44), recovers the signer with OpenZeppelin ECDSA (line 46), requires recovered == owner (line 47), marks the message used (line 49) and transfers the NFT from this contract to msg.sender (line 51). The claim calls no account of the owner; the claimant sends it and gets the NFT. OpenZeppelin ECDSA treats an empty recovery as InvalidSignature (ECDSA.sol lines 148-151) . Under EIP-8151, once the owner's account has real code, ecrecover returns nothing unless it vouches in the same transaction; a claimant sending claim cannot make the owner's account run, so the voucher fails (third-party). At the block owner() is 0x40A309618da704aA8C3e56A569aed4DD01cAB006: no code, nonce 31. At the block the vault holds 3 NFTs of the approved Sketchy Ape Book Club collection (0xadc28cac9c1d53cc7457b11cc9423903dc09dddc) and 0 ETH; claim is the only NFT exit (withdraw sends only ETH to the owner), so if the owner's account takes real code unprepared they lock. The owner can claim them out with self-signed vouchers first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: claim calls ECDSA.recover only (line 46), and the runtime code has no isValidSignature(bytes32,bytes) selector (no1271).
- Ruled out: a setter or upgrade for the owner: immutable (line 12), set only in the constructor (line 25), not a proxy; upgradeable no.
- Ruled out: a fixed gas amount: claim calls the Solidity built-in ecrecover through ECDSA.recover (ECDSA.sol line 148), which forwards all gas.
- Ruled out: a path closed for good: the owner has no code and nonce 31 (owner-code, owner-nonce), so it can still sign; addCollection (lines 31-33) lets the owner approve collections.
- Ruled out: a payout without a signature: withdraw (lines 56-62) is onlyOwner and sends the vault's ETH to the owner, not to claimants.
- Ruled out: a voucher re-checked later: the voucher is used only in the claim that transfers the NFT.
- Ruled out: the owner's account vouching in a claimant's transaction: claim calls no account of the owner (claim-path); the owner sending its own claim receives the NFT itself (claim-transfer).
- Ruled out: the NFTs not at stake: the vault holds 3 NFTs of the approved collection at the block (held-nfts, collection-approved, collection-name); claim is the only NFT exit (claim-transfer, withdraw).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
