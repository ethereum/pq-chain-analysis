---
id: erc721signatureextension-25a023e0-rotate-signer-before-migrating
format: 2
title: Paid NFT mints stop if the sale signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; its admin can grant the signer role to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  name: ERC721SignatureExtension
  code: verified
  code_url: https://etherscan.io/address/0x25a023e0076a8d7da3d098722ddd69da66401c16#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2623
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to another ECDSA key with grantRole before moving the signer's account to real code.
evidence_level: source
checks:
- id: role
  source: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  file: contracts/ERC721SignatureExtension.sol
  line: 117
  has: _checkRole(SIGNER_ROLE, _params.signer);
  says: the signer named in the offer must hold the signer role
  for:
  - evidence-1
  - what
- id: gate
  source: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  file: contracts/ERC721SignatureExtension.sol
  line: 157
  has: if (validateSignature(hash, _params.sig, _params.signer) == false) {
  says: the mint reverts unless the signature validates for that signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  file: contracts/ERC721SignatureExtension.sol
  line: 281
  has: return ECDSA.recover(ethSignedHash, _sig) == _expectedSigner;
  says: the signature is checked only by ECDSA recovery against the named signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  file: contracts/ERC721SignatureExtension.sol
  line: 161
  has: IBaseERC721Extendable(_params.baseContract).batchMintExtension(
  says: after the signature check the contract mints on the base collection
  for:
  - evidence-1
  - what
- id: shares
  source: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  file: contracts/ERC721SignatureExtension.sol
  line: 118
  has: uint256 shareSum = _params.feeShareBps;
  says: a fee share is part of every sale's split
  for:
  - whose
- id: payout
  source: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  file: contracts/ERC721SignatureExtension.sol
  line: 182
  has: 'value: (priceSum * _params.shareBps[i]) / 10000'
  says: payees receive their shares; the fee share stays in the contract
  for:
  - whose
- id: release
  source: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  file: contracts/ERC721SignatureExtension.sol
  lines:
  - 284
  - 286
  has: 'feeCustodian.call{value: address(this).balance}("");'
  says: the fee operator sends the held ETH to the operator's fee custodian
  for:
  - whose
- id: grant
  source: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 145
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the admin of a role can grant it to another account
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - justification
  - what
- id: signers
  call: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '1'
  says: the signer role has one member
  for:
  - what
- id: signer0
  call: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0'
  is: '0xebf4909ce079ceca0deda2f35104909dd9146e9b'
  says: the one signer
  for:
  - what
- id: admins
  call: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the default admin role has one member
  for:
  - what
- id: admin
  call: '0x25a023e0076a8d7da3d098722ddd69da66401c16'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xebf4909ce079ceca0deda2f35104909dd9146e9b'
  says: the admin is the same account as the signer
  for:
  - action
  - justification
  - what
- id: keycode
  code: '0xebf4909ce079ceca0deda2f35104909dd9146e9b'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: registered
  call: '0xe293247b582759495d0320ee8a87f598cc052c5b'
  data: '0x83b7db63'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025a023e0076a8d7da3d098722ddd69da66401c16'
  says: the collection it minted for still lists this contract as its extension
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25a023e0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC721SignatureExtension (verified): paid mints need an ECDSA signature from the signer-role
    key; the same account holds the admin role and can grant the signer role to another key: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. The collection still lists this extension, so the path is dormant, not
    closed; the 1.45 ETH is the operator''s fee share. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchMintPayable checks SIGNER_ROLE and ECDSA.recover == signer (lines 117, 157, 281); sole signer is sole DEFAULT_ADMIN, which administers SIGNER_ROLE"
  claims: "1d5753c04b317dc56729587dfba4e1efd412f8a91ec494da46cc57a128ee0ff4"
related: []
---

## What happens

This contract mints NFTs to buyers who pay, when the offer carries an ECDSA signature of a key with its signer role. Its one signer is also its admin. If that account moves to real code, paid mints stop until the admin grants the role to another key; an EIP-7702 delegation keeps working.

## Evidence

- [batchMintPayable](https://etherscan.io/address/0x25a023e0076a8d7da3d098722ddd69da66401c16#code) requires the signer role and recovers the offer's signer with ECDSA before minting.

## Reviewer notes

### Mechanism

batchMintPayable (lines 89-188) checks that _params.signer holds SIGNER_ROLE (line 117), hashes the offer, and calls validateSignature (line 157), which recovers the signer with ECDSA.recover over the eth-signed hash and compares it with _params.signer (line 281). On success it calls batchMintExtension on the base collection (line 161) and pays the payees their shares; the fee share stays in the contract until the fee operator sends it to the fee custodian (lines 284-287). At the block SIGNER_ROLE and DEFAULT_ADMIN_ROLE each have one member, the same account with no code; DEFAULT_ADMIN_ROLE is the admin of SIGNER_ROLE, so that account can grantRole a new signer (AccessControl line 145). The collection whose mints it signed in 2023 still lists this contract as its extension at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature is pure and only compares the ECDSA-recovered address (lines 275-282).
- Ruled out: a key already with code: the signer account has no code at the block and a nonce of 7.
- Ruled out: a closed path: the collection that the 2023 mints went to still lists this contract in getExtensions at the block, and new offers carry their own expiry.
- Ruled out: locked fees: releaseToFeeCustodian is a direct call by the fee operator role, not a signature, so a signer moving to code locks nothing; the fee operator is the same account.
- Ruled out: a permanent stop: after migrating, the admin can still call grantRole from its own account, since a direct call does not use ecrecover; the constructor's second signer no longer holds the role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
