---
id: beyondnft1155v2-3a6504fe-rotate-signer-before-migrating
format: 2
title: NFT minting stops if the operator key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the operator's account moves to real code; the live admin can grant the operator role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a6504feb012cdff702019dd1f03d8cf99c029d9'
  name: BeyondNFT1155V2
  code: verified
  code_url: https://etherscan.io/address/0xc770358e810d0c79f5c3a2f21231e1bedab8537c#code
  proxy_of: '0xc770358e810d0c79f5c3a2f21231e1bedab8537c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x45540ee805e2b38ac24d5c8552c7502c392a0738'
value:
  usd: 153
  basis: held
activity: {}
impact: liveness
action: Grant OPERATOR_ROLE to a new key and revoke the old one before the operator's account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0xc770358e810d0c79f5c3a2f21231e1bedab8537c'
  file: /var/www/html/blockchain/beyondNFT/contract-mainet-simplified/contracts/BeyondNFT1155V2.sol
  lines:
  - 45
  - 50
  has: requireOperatorSignature(
  says: mint requires an operator signature over the minter's request
  for:
  - evidence-1
  - what
- id: require
  source: '0xc770358e810d0c79f5c3a2f21231e1bedab8537c'
  file: /var/www/html/blockchain/beyondNFT/contract-mainet-simplified/contracts/Access/OwnerOperatorControlWithSignature.sol
  line: 16
  has: require(isOperator(recoverSigner(message, v, r, s)), 'Wrong Signature');
  says: the recovered address must hold the operator role
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc770358e810d0c79f5c3a2f21231e1bedab8537c'
  file: /var/www/html/blockchain/beyondNFT/contract-mainet-simplified/contracts/Access/OwnerOperatorControlWithSignature.sol
  lines:
  - 30
  - 41
  has: ecrecover(
  says: the signer is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0xc770358e810d0c79f5c3a2f21231e1bedab8537c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 143
  - 147
  has: function grantRole(bytes32 role, address account) public virtual {
  says: a holder of a role's admin role can grant that role
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xc770358e810d0c79f5c3a2f21231e1bedab8537c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 158
  - 162
  has: function revokeRole(bytes32 role, address account) public virtual {
  says: a holder of a role's admin role can revoke that role
  for:
  - action
- id: roleadmin
  call: '0x3a6504feb012cdff702019dd1f03d8cf99c029d9'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of OPERATOR_ROLE is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: adminmember
  call: '0x3a6504feb012cdff702019dd1f03d8cf99c029d9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x7fd0d89ce6d57aa9b385b9c1426585aa87a37b8d'
  says: DEFAULT_ADMIN_ROLE is held by 0x7fd0d89c
  for:
  - action
  - evidence-2
  - justification
- id: admincount
  call: '0x3a6504feb012cdff702019dd1f03d8cf99c029d9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: DEFAULT_ADMIN_ROLE has one member
  for:
  - notes
- id: adminnonce
  nonce: '0x7fd0d89ce6d57aa9b385b9c1426585aa87a37b8d'
  is: 53
  says: the admin account has sent 53 transactions
  for:
  - evidence-2
  - justification
- id: admincode
  code: '0x7fd0d89ce6d57aa9b385b9c1426585aa87a37b8d'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: opmember
  call: '0x3a6504feb012cdff702019dd1f03d8cf99c029d9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0'
  is: '0x5bfda3ca33f78b7b6ee31a3843133efc316688ce'
  says: OPERATOR_ROLE is held by 0x5bfda3ca
  for:
  - action
  - what
- id: opcount
  call: '0x3a6504feb012cdff702019dd1f03d8cf99c029d9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '1'
  says: OPERATOR_ROLE has one member
  for:
  - notes
- id: opcode
  code: '0x5bfda3ca33f78b7b6ee31a3843133efc316688ce'
  is: empty
  says: the operator account has no code at the block
  for:
  - what
- id: proxyowner
  call: '0x45540ee805e2b38ac24d5c8552c7502c392a0738'
  fn: owner()(address)
  is: '0x7fd0d89ce6d57aa9b385b9c1426585aa87a37b8d'
  says: the proxy admin contract is owned by the same account
  for:
  - notes
- id: twin
  code: '0x327f29bde5d8a03ff3335f8c6d53844e5e196641'
  is: contract
  bytes: 16283
  says: the removed implementation still holds code of the same size
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a6504fe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BeyondNFT 1155 proxy running 0xc770358e (verified, byte-identical to the removed 0x327f29bd): mint
    accepts only an ecrecover signature from the one operator 0x5bfda3ca (no code), no ERC-1271; the live admin
    EOA (53 txs, DEFAULT_ADMIN_ROLE) can grant OPERATOR_ROLE to a new key and owns the proxy''s upgrader. 0.085
    ETH; whose not established. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BeyondNFT 1155 proxy running 0xc770358e (verified, byte-identical to the removed 0x327f29bd): mint accepts only an ecrecover signature from the one operator 0x5bfda3ca (no code), no ERC-1271; the l..."
  claims: "0ce055c6803bb90532a3061ded14fc600cada67609951a237fea9b315a6b43b2"
related: []
---

## What happens

This NFT collection mints a new token only when the operator signs the minter's request, recovered with ECDSA. If the operator's account takes real code, every mint fails; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xc770358e810d0c79f5c3a2f21231e1bedab8537c#code) requires a signature that recovers to an address holding the operator role.
- [grantRole](https://etherscan.io/address/0xc770358e810d0c79f5c3a2f21231e1bedab8537c#code) lets the admin role, held by one live account, name a new operator.

## Reviewer notes

### Mechanism

mint (BeyondNFT1155V2.sol, lines 32-58) checks only that the id is not yet minted, then calls requireOperatorSignature on prepareMessage(sender, id, supply, uri). requireOperatorSignature (OwnerOperatorControlWithSignature.sol, line 16) requires isOperator(recoverSigner(...)), and recoverSigner (lines 20-41) calls ecrecover on the eth_sign hash, with no ERC-1271 branch. isOperator reads OPERATOR_ROLE in AccessControl. At the block OPERATOR_ROLE has one member, 0x5bfda3ca33f78b7b6ee31a3843133efc316688ce, an account without code (nonce 2). The admin of OPERATOR_ROLE is DEFAULT_ADMIN_ROLE, whose one member is 0x7fd0d89ce6d57aa9b385b9c1426585aa87a37b8d, an account without code (nonce 53); grantRole and revokeRole (AccessControlUpgradeable.sol, lines 143-160) let it replace the operator. The same account owns the proxy admin contract 0x45540ee8, which can upgrade the proxy. No other function mints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: recoverSigner calls ecrecover only (lines 20-41).
- Ruled out: a direct mint by the admin or operator without a signature: no other function calls _mint in BeyondNFT1155V2.sol; mint is the only minting path.
- Ruled out: a closed path: mint has no pause, phase or cap; it only refuses an id already minted (line 42), and the operator role is held at the block.
- Ruled out: another copy in use: implementation 0x327f29bde5d8a03ff3335f8c6d53844e5e196641 has the same code hash 0xd32dfa4a... as 0xc770358e at the block; it is implementation code and its row was removed. No other proxy of this code is known to this review.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
