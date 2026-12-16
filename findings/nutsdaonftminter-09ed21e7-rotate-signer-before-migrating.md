---
id: nutsdaonftminter-09ed21e7-rotate-signer-before-migrating
format: 2
title: Mint authorizer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code stops signing; another key can be granted the role first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  name: NutsDAONFTMinter
  code: verified
  code_url: https://etherscan.io/address/0x09ed21e7580eb6162cf51aa521732b1b734b8f5b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the authorizer role to a new key before the holder's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  file: contracts/NutsDAONFTMinter.sol
  line: 14
  has: contract NutsDAONFTMinter is
  says: the contract is declared with this name
  for:
  - name
- id: ecdsa
  source: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  file: contracts/libraries/EIP712Authorizer.sol
  lines:
  - 20
  - 27
  has: ECDSA.tryRecover(hash, signature)
  says: isAuthorized recovers with ECDSA and accepts only a recovered account holding the authorizer role, with
    no other branch
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: onlyRole(getRoleAdmin(role))
  says: grantRole is callable by an account holding the role's admin role
  for:
  - action
  - justification
- id: role-admin
  call: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the authorizer role's admin role reads the zero role id
  for:
  - action
- id: grant-log
  logs: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0'
  - '0x00000000000000000000000099d0acec59a51ff76d87e498b6cb92f8c7119ac3'
  from: 16289726
  to: 16289726
  count: 1
  says: in that block one RoleGranted for the authorizer role names this holder
  for:
  - evidence-2
  - what
- id: holder-role
  call: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0'
  - '0x99d0acec59a51ff76d87e498b6cb92f8c7119ac3'
  is: true
  says: that holder has the authorizer role at the block
  for:
  - justification
  - what
- id: holder-code
  code: '0x99d0acec59a51ff76d87e498b6cb92f8c7119ac3'
  is: empty
  says: the holder's account has no code
  for:
  - what
- id: holder-nonce
  nonce: '0x99d0acec59a51ff76d87e498b6cb92f8c7119ac3'
  is: 42
  says: the holder's account has sent 42 transactions
  for:
  - what
- id: supply-req
  source: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  file: contracts/NutsDAONFTMinter.sol
  line: 57
  has: require(availableSupply > 0, "No more supply");
  says: the mint requires available supply above zero
  for:
  - what
- id: supply
  call: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  fn: availableSupply()(uint256)
  args: []
  is: '0'
  says: available supply reads 0
  for:
  - what
- id: coll
  call: '0x09ed21e7580eb6162cf51aa521732b1b734b8f5b'
  fn: nftCollection()(address)
  args: []
  is: '0x1744444ca11967be0d6b09685fcc3a435de72910'
  says: the minter's collection address
  for:
  - what
- id: coll-total
  call: '0x1744444ca11967be0d6b09685fcc3a435de72910'
  fn: totalSupply()(uint256)
  args: []
  is: '10000'
  says: the collection's total supply reads 10000
  for:
  - what
- id: coll-max
  call: '0x1744444ca11967be0d6b09685fcc3a435de72910'
  fn: maxSupply()(uint256)
  args: []
  is: '10000'
  says: the collection's max supply reads 10000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x09ed21e7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: what-1 applies only to private rounds (round.isPrivate); the card does not say so, but its
    sentence stays true'
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A holder whose account takes real code stops signing; another key can be
    granted the role first.; the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: minor: what-1 applies only to private rounds (round.isPrivate); the card does not say so, but its sentence
    stays true.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EIP712Authorizer.sol:20-27 uses ECDSA.tryRecover plus hasRole(AUTHORIZER_ROLE) with no other branch; holder read via grant-log/hasRole; availableSupply 0 read and stated."
  claims: "5e1c5e03608b2185d8942e795a1aff1b8d870137c11fea1bbe1887c0880366e9"
related: []
---

## What happens

The mint accepts a signature only when ECDSA recovers a holder of the authorizer role. One grantee read holds the role; if its account takes real code, its signatures stop counting. The collection reads totalSupply 10000 of maxSupply 10000, so the mint has nothing left to mint at the block.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x09ed21e7580eb6162cf51aa521732b1b734b8f5b#code) recovers the signature with ECDSA and checks the authorizer role.
- [Role grant](https://etherscan.io/tx/0x658fe35a31363c0e8dd1f694aaa83d8b831bf9401b7b4c400acc99ad562b0c47) to the holder read.

## Reviewer notes

### Mechanism

ecdsa shows the signed mint path recovers with ECDSA and checks the authorizer role. grant-log, holder-role, holder-code and holder-nonce read one holder of that role. grant and role-admin show how the role is granted. supply and supply-req give the supply read and what the source requires. coll, coll-total and coll-max read the collection's supply values.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for signers with real code: ecdsa covers the whole of isAuthorized and has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
