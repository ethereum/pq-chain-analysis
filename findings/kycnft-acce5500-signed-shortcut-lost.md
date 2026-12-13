---
id: kycnft-acce5500-signed-shortcut-lost
format: 2
title: Owner's signed mint and transfer stop once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed mint and transfer stop; the owner can still mint and transfer by a direct call,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacce550000159e70908c0499a1119d04e7039c28'
  name: KycNFT
  code: verified
  code_url: https://etherscan.io/address/0xacce550000159e70908c0499a1119d04e7039c28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x89c8eec57bd474816d407fe38354b8410b567da3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 60
impact: liveness
action: Keep minting and moving tokens by direct call; if the owner account takes real code, its signed mint and
  transfer stop.
evidence_level: source
checks:
- id: owner
  call: '0xacce550000159e70908c0499a1119d04e7039c28'
  fn: owner()(address)
  is: '0x89c8eec57bd474816d407fe38354b8410b567da3'
  says: the address the signed calls require is the contract owner
  for:
  - evidence-1
- id: owner-code
  code: '0x89c8eec57bd474816d407fe38354b8410b567da3'
  is: empty
  says: the owner account holds no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x89c8eec57bd474816d407fe38354b8410b567da3'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - evidence-3
- id: modifier
  source: '0xacce550000159e70908c0499a1119d04e7039c28'
  file: contracts/KycNFT.sol
  line: 31
  has: if (owner() != ECDSA.recover(hash, signature)) revert BadSignature();
  says: the signed calls revert unless the signature recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0xacce550000159e70908c0499a1119d04e7039c28'
  file: '@1inch/solidity-utils/contracts/libraries/ECDSA.sol'
  line: 125
  has: pop(staticcall(gas(), 0x1, ptr, 0x80, 0, 0x20))
  says: the recovery calls the precompile at 0x01 and forwards all remaining gas
  for:
  - evidence-1
  - what
- id: signed-mint
  source: '0xacce550000159e70908c0499a1119d04e7039c28'
  file: contracts/KycNFT.sol
  line: 77
  has: function mint(address to, uint256 tokenId, bytes calldata signature) external onlyOwnerSignature(to, tokenId,
    signature)
  says: anyone can mint a token with the owner's signature
  for:
  - what
- id: signed-transfer
  source: '0xacce550000159e70908c0499a1119d04e7039c28'
  file: contracts/KycNFT.sol
  line: 60
  has: function transferFrom(address from, address to, uint256 tokenId, bytes calldata signature) public onlyOwnerSignature(to,
    tokenId, signature)
  says: anyone can move a token with the owner's signature
  for:
  - what
- id: direct-mint
  source: '0xacce550000159e70908c0499a1119d04e7039c28'
  file: contracts/KycNFT.sol
  line: 69
  has: function mint(address to, uint256 tokenId) external onlyOwner
  says: the owner can mint by calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xacce550000159e70908c0499a1119d04e7039c28'
  file: contracts/KycNFT.sol
  line: 49
  has: function transferFrom(address from, address to, uint256 tokenId) public override onlyOwner
  says: the owner can move a token by calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: one-per-address
  source: '0xacce550000159e70908c0499a1119d04e7039c28'
  file: contracts/KycNFT.sol
  line: 94
  has: revert OnlyOneNFTPerAddress();
  says: an address can hold only one of these tokens
  for:
  - what
- id: no-1271
  bytecode: '0xacce550000159e70908c0499a1119d04e7039c28'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 signature check
  for:
  - notes
- id: sig-accepted
  call: '0xacce550000159e70908c0499a1119d04e7039c28'
  fn: mint(address,uint256,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999999
  - '0x096666c3a9df5004c59cd9d4cd9c6cdeaa9efcc8dbcd0997c11a9ff9203e1db073cbd18e8da1f748065aae29dd997e344958f1ca40f95931206bc59cc17c7ad01c'
  override:
    '0xacce550000159e70908c0499a1119d04e7039c28':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: a mint with a signature that recovers to owner() succeeds (the call returns nothing)
  is: 0x
  for:
  - what
- id: sig-rejected
  call: '0xacce550000159e70908c0499a1119d04e7039c28'
  fn: mint(address,uint256,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999999
  - '0x096666c3a9df5004c59cd9d4cd9c6cdeaa9efcc8dbcd0997c11a9ff9203e1db073cbd18e8da1f748065aae29dd997e344958f1ca40f95931206bc59cc17c7ad01c'
  reverts_with: '0x5cd5d233'
  says: the same signature reverts when it does not recover to owner()
  for:
  - what
- id: direct-mint-owner
  call: '0xacce550000159e70908c0499a1119d04e7039c28'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999998
  from: '0x89c8eec57bd474816d407fe38354b8410b567da3'
  says: the owner mints by a direct call with no signature (the call returns nothing)
  is: 0x
  for:
  - evidence-2
  - what
- id: direct-mint-stranger
  call: '0xacce550000159e70908c0499a1119d04e7039c28'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 999998
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa7'
  says: the direct mint is the owner's alone
  for:
  - what
- id: mint-tx
  tx: '0x0f3ed45c70903a37aa6802dee29c416a0506b29931e4e0a58c3d998ae7c2ce45'
  to: '0xacce550000159e70908c0499a1119d04e7039c28'
  ok: true
  says: the owner's latest transaction to this contract succeeded
  for:
  - notes
- id: token-exists
  call: '0xacce550000159e70908c0499a1119d04e7039c28'
  fn: ownerOf(uint256)(address)
  args:
  - 1686
  is: '0x56eee3eda412b64d8bd58b65620e65dcb1d4d326'
  says: token 1686 exists and is held by a user
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-acce5500, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: KycNFT 0xacce5500, verified source read at the block: the owner signs a message anyone can submit
    to mint or move a token (onlyOwnerSignature, KycNFT.sol 28-33, guards mint at 77 and transferFrom at 60), and
    each of those two acts also has a direct owner-only twin (lines 69 and 49). The row''s old root issue, rotate
    a stored signer, does not fit: nothing is lost but the relay, because the owner keeps the same acts by direct
    call, so this is the signed-shortcut notice (PQ-19), INFORMATIONAL, impact liveness. The owner 0x89C8eeC57bD474816d407fe38354B8410B567Da3
    has no code and nonce 939, so the signed path is live; if the owner''s account takes real code the signed mint
    and transfer revert BadSignature while the direct calls keep working. No fixed gas amount (the 1inch ECDSA library
    forwards all gas to the precompile), no ERC-1271 path, and the address holds $0. One fresh refuter read the
    card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The modifier recovers with ECDSA and requires owner() (KycNFT.sol:31); the owner's onlyOwner mint and transferFrom give the same acts directly, so PQ-19 fits."
  claims: "480171077c60f465713693f120c4eb1d952d520506f610281580f9cd22229ac7"
related: []
---

## What happens

KycNFT mints one access token per address. Its owner mints or moves a token by calling directly, and can sign a message anyone can submit to do the same. If the owner's account takes real code, that signature stops counting and the signed calls revert, while the direct calls keep working.

## Evidence

- [The signature check](https://etherscan.io/address/0xacce550000159e70908c0499a1119d04e7039c28#code) recovers the signer with ECDSA and requires the contract owner's address.
- [mint and transferFrom](https://etherscan.io/address/0xacce550000159e70908c0499a1119d04e7039c28#code) also let the owner do the same by a direct call, with no signature.
- [The owner account](https://etherscan.io/address/0x89C8eeC57bD474816d407fe38354B8410B567Da3) holds no code and has sent transactions, so it signs with an ECDSA key today.

## Reviewer notes

### Mechanism

onlyOwnerSignature (KycNFT.sol 28-33) builds message = abi.encodePacked(address(this), block.chainid, to, nonces[tokenId]++, tokenId), hashes it under the Ethereum signed-message prefix, and reverts BadSignature() unless owner() equals ECDSA.recover(hash, signature). The 1inch library's recover(bytes32,bytes) (ECDSA.sol 97-130) calls precompile 0x01 with all remaining gas and reads the returned word, so no gas amount is fixed and there is no ERC-1271 fallback. The modifier guards mint(to,tokenId,signature) (line 77) and transferFrom(from,to,tokenId,signature) (line 60); each has a direct owner-only twin (lines 69 and 49). At the block owner() is 0x89C8eeC57bD474816d407fe38354B8410B567Da3, an account with no code and nonce 939.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: none, the library forwards all remaining gas to the precompile, so no signature fails on activation day.
- Ruled out: An ERC-1271 path that would keep a contract owner's signature counting: the runtime code holds no final isValidSignature selector (0x1626ba7e absent).
- Ruled out: A stored key the holder must rotate (the row's old root issue): the owner can do the same two acts by direct call (mint and transferFrom, both onlyOwner), so nothing is lost but the relay; that is the signed-shortcut notice, not the rotate one.
- Ruled out: A dead or renounced owner: owner() returns 0x89C8eeC57bD474816d407fe38354B8410B567Da3, an account with no code and nonce 939, so a live key can use the signed path.
- Ruled out: Not in use: 60 calls in the 90 days to the block, the last at block 26,404,642; the owner's latest transaction to it minted a token and succeeded, and token 1686 exists.
- Ruled out: A real transaction failing at its sender's gas limit: the dossier's family table lists no replay for this contract, and its recent calls are the owner's direct mint and a burn, which do not recover a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
