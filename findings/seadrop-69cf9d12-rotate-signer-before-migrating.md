---
id: seadrop-69cf9d12-rotate-signer-before-migrating
format: 2
title: SeaDrop whitelist mints stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the key first with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  name: SeaDrop
  code: verified
  code_url: https://etherscan.io/address/0x69cf9d12ab24deb2b99a602e59822d498d86ed83#code
  copies: 2
  family: 22f44199cf649a9ca896e1448058377c
  upgradeable: 'no'
  admin: '0xf6f43cb5ed768c69b82f30f03f174828ebff2fea'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer key through setSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: whitelist
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: src/SeaDrop.sol
  lines:
  - 666
  - 671
  has: if (msgHash.recover(signature) != _signer)
  says: each whitelist signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: private
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: src/SeaDrop.sol
  line: 219
  has: _checkWhitelistAddress(signature, nftContract, nftRecipient, _PRIVATE_DROP_STAGE_INDEX);
  says: mintPrivate checks the whitelist signature before minting
  for:
  - evidence-1
  - what
- id: airdrop
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: src/SeaDrop.sol
  line: 268
  has: _checkWhitelistAddress(signature, nftContract, nftRecipient, _AIR_DROP_STAGE_INDEX);
  says: airdrop checks the whitelist signature before minting
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 151
  - 155
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: an ecrecover that returns nothing is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: an invalid signature makes the check revert
  for:
  - what
- id: recoverfn
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 88
  - 92
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered; }
  says: recover throws the error tryRecover returns
  for:
  - what
- id: setsigner
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: src/SeaDrop.sol
  lines:
  - 677
  - 684
  has: function setSigner(address signer) external onlyOwner override { if (signer == address(0)) { revert CreatorPayoutAddressCannotBeZeroAddress();
    } _signer = signer; emit SignerUpdated(signer); }
  says: setSigner, restricted to the owner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  fn: owner()(address)
  is: '0xf6f43cb5ed768c69b82f30f03f174828ebff2fea'
  says: the owner at the block is 0xf6f43cb5ed768c69b82f30f03f174828ebff2fea
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xf6f43cb5ed768c69b82f30f03f174828ebff2fea'
  is: empty
  says: the owner is an EOA with no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xf6f43cb5ed768c69b82f30f03f174828ebff2fea'
  min: 1
  says: the owner has sent transactions, so its account is live
  for:
  - action
  - evidence-2
  - justification
- id: nonowner
  call: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  fn: setSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner cannot call setSigner
  for:
  - notes
- id: signer
  call: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  fn: getSigner()(address)
  is: '0xced21f078452f8e81b0d22b2a2bb49cfa2ade99f'
  says: the stored whitelist signer at the block is 0xced21f078452f8e81b0d22b2a2bb49cfa2ade99f
  for:
  - evidence-3
  - what
- id: signercode
  code: '0xced21f078452f8e81b0d22b2a2bb49cfa2ade99f'
  is: empty
  says: the stored signer is an EOA with no code at the block
  for:
  - evidence-3
  - what
- id: erc1271
  selector: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - notes
- id: seadrops
  call: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  fn: getERC721SeaDrops()(address[])
  is: []
  says: no collection has been created through initialize
  for:
  - notes
- id: configure
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: src/SeaDrop.sol
  lines:
  - 577
  - 583
  has: function updatePrivateDrop(PrivateDrop calldata privateDrop) external override onlyINonFungibleSeaDropToken
    { _privateDrops[msg.sender] = privateDrop;
  says: a token contract can configure its own private drop
  for:
  - notes
- id: configure2
  source: '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  file: src/SeaDrop.sol
  lines:
  - 604
  - 610
  has: function updateAirDrop(AirDrop calldata airDrop) external override onlyINonFungibleSeaDropToken { _airDrops[msg.sender]
    = airDrop;
  says: a token contract can configure its own airdrop
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x69cf9d12ab24deb2b99a602e59822d498d86ed83'
  is: 0
  says: the address holds no ETH at the block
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
- who: r-69cf9d12, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SeaDrop 0x69cf9d12: private mints and airdrops require an ECDSA signature recovering to the stored
    whitelist signer 0xCEd21F... (an EOA with no code at the block), replaceable by setSigner (onlyOwner; owner
    0xF6F43... is an EOA with nonce 64). No ERC-1271 path; the signed path can be used by any INonFungibleSeaDropToken
    that configures a private drop. INFORMATIONAL PQ-17 migration notice. Refuter agreed; no corrections.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Whitelist check confirmed: _checkWhitelistAddress (SeaDrop.sol:666-671) requires ECDSA.recover == _signer, signer 0xCEd21F\u2026 is an EOA, setSigner is onlyOwner (owner 0xF6F43\u2026, nonce 64)."
  claims: "f25c83ba9d84abe209921a7f7d8119329409431cbf78e49de6a0c35205ff3a82"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Whitelist check confirmed: _checkWhitelistAddress (SeaDrop.sol:666-671) requires ECDSA.recover == _signer, signer 0xCEd21F\u2026 is an EOA, setSigner is onlyOwner (owner 0xF6F43\u2026, nonce 64)."
  claims: "f25c83ba9d84abe209921a7f7d8119329409431cbf78e49de6a0c35205ff3a82"
related: []
---

## What happens

SeaDrop's private mints and airdrops require an ECDSA signature that recovers to its stored whitelist signer. If that signer's account takes real code, recovery fails and those mints revert until the owner replaces the key with setSigner; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x69cf9d12ab24deb2b99a602e59822d498d86ed83#code) recovers each whitelist signature with ECDSA and requires it to equal the stored signer.
- The owner can replace the signer through [setSigner](https://etherscan.io/address/0x69cf9d12ab24deb2b99a602e59822d498d86ed83#code); the [owner](https://etherscan.io/address/0xf6f43cb5ed768c69b82f30f03f174828ebff2fea) is an EOA that has sent transactions.
- The stored signer at the block is [0xCEd21F078452F8e81B0d22b2a2Bb49cFa2Ade99F](https://etherscan.io/address/0xCEd21F078452F8e81B0d22b2a2Bb49cFa2Ade99F), an EOA with no code.

## Reviewer notes

### Mechanism

mintPrivate (SeaDrop.sol line 219) and airdrop (line 268) both call _checkWhitelistAddress (lines 666-671), which hashes address(this), the token, the recipient and the stage and requires ECDSA.recover(signature) == _signer; otherwise it reverts MinterNotWhitelist. OpenZeppelin ECDSA.recover calls ecrecover and reverts with 'ECDSA: invalid signature' when ecrecover returns address(0) (ECDSA.sol lines 88-92, 151-155, 26-27). The signer is stored in _signer (line 75), set to owner() in the constructor (line 128), and replaced only by the owner through setSigner (lines 677-684), which rejects the zero address. At block 26,438,999 getSigner() is 0xCEd21F078452F8e81B0d22b2a2Bb49cFa2Ade99F (an EOA with no code) and owner() is 0xF6F43CB5Ed768c69B82F30f03F174828EbFf2FEa (an EOA with nonce 64). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the whitelist signer stops working once its account takes real code; the owner can call setSigner to replace it first.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the runtime code has no isValidSignature selector and the source has no call to one, so a signer contract is never asked.
- Ruled out: Path not closed: the signer is set (0xCEd21F…, an EOA) and setSigner is callable by the owner (0xF6F43…, an EOA with nonce 64). getERC721SeaDrops() is empty, so initialize never created a collection, but any contract implementing INonFungibleSeaDropToken can configure its own private drop or airdrop with updatePrivateDrop or updateAirDrop.
- Ruled out: No replay: the dossier's scan tables are empty, so no real transaction is cited; the source calls ecrecover through ECDSA.recover with no fixed gas amount.
- Ruled out: Value: the address holds 0 ETH at the block and the tool reads $0; whose is left empty because value is 0.
- Ruled out: Copies: 2 addresses run this code; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
