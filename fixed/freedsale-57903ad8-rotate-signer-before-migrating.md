---
id: freedsale-57903ad8-rotate-signer-before-migrating
format: 2
title: Sale purchases stop if its signer keys move to real code before rotating
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  name: FreedSale
  code: verified
  code_url: https://etherscan.io/address/0x304c597a6f308792183cb9cb30697d302df8edad#code
  proxy_of: '0x304c597a6f308792183cb9cb30697d302df8edad'
  copies: 1
  upgradeable: 'yes'
  admin: '0x011574647955e57b0891e811156cb0f63dc0c7c3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving a signer's account to real code.
evidence_level: source
checks:
- id: rec-buy
  source: '0x304c597a6f308792183cb9cb30697d302df8edad'
  file: src/FreedSale.sol
  lines:
  - 1191
  - 1193
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSignature();
  says: buy's signature check recovers the signer with ECDSA and requires the signer role
  for:
  - evidence-1
  - justification
  - what
- id: rec-nft
  source: '0x304c597a6f308792183cb9cb30697d302df8edad'
  file: src/FreedSale.sol
  lines:
  - 796
  - 797
  has: address signer = ECDSA.recover(hash, params.signature);
  says: buyNft recovers the signer with ECDSA and requires the signer role
  for:
  - evidence-1
  - what
- id: rec-nftp
  source: '0x304c597a6f308792183cb9cb30697d302df8edad'
  file: src/FreedSale.sol
  lines:
  - 878
  - 882
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSignature();
  says: buyNftWithPermit recovers the KYC signature with ECDSA and requires the signer role
  for:
  - evidence-1
  - what
- id: rec-tokp
  source: '0x304c597a6f308792183cb9cb30697d302df8edad'
  file: src/FreedSale.sol
  lines:
  - 968
  - 973
  has: ECDSA.recover(_hashTypedDataV4(structHash), params.kycSignature)
  says: buyTokenWithPermit recovers the KYC signature with ECDSA and requires the signer role
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x304c597a6f308792183cb9cb30697d302df8edad'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recover is a plain ecrecover, with no ERC-1271 branch
  for:
  - what
- id: grant
  source: '0x304c597a6f308792183cb9cb30697d302df8edad'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x304c597a6f308792183cb9cb30697d302df8edad'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 157
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role from an old key
  for:
  - action
  - evidence-2
- id: role-admin
  call: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is the default admin role
  for:
  - evidence-2
  - justification
- id: owner
  call: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  fn: owner()(address)
  is: '0x011574647955e57b0891e811156cb0f63dc0c7c3'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-admin
  call: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x011574647955e57b0891e811156cb0f63dc0c7c3'
  is: true
  says: the owner holds the default admin role, which grants and revokes the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-signer
  call: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x011574647955e57b0891e811156cb0f63dc0c7c3'
  is: true
  says: the owner also holds the signer role
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x011574647955e57b0891e811156cb0f63dc0c7c3'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: paused
  call: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  fn: paused()(bool)
  is: false
  says: purchases are not paused
  for:
  - what
- id: state
  call: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  fn: currentPhaseId()(uint8)
  is: 1
  says: phase 1 is active
  for:
  - what
- id: init
  storage: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the proxy is initialised at version 2
  for:
  - notes
- id: sold
  call: '0x57903ad8c36b1cc6d4811339635f6bcf064df483'
  fn: nftSold()(uint256)
  is: 13
  says: 13 NFTs were sold through this proxy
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
- who: r-57903ad8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: FreedSale proxy purchases need a SIGNER_ROLE ECDSA signature; the admin can grant
    and revoke the role. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "ac65aeb5b2d71b37d20071f6439ed732c451b99541347d15dddcbef99ce11bf2"
related: []
---

## What happens

This sale lets buyers pay for tokens or NFTs only with an ECDSA signature from a holder of its signer role. At the block it is open, in phase 1. If the signer keys move to real code unreplaced, every purchase fails until the admin grants the role anew; an EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0x304c597a6f308792183cb9cb30697d302df8edad#code) and the three other purchase functions recover the signature with ECDSA and require the signer role.
- The [owner](https://etherscan.io/address/0x011574647955e57b0891e811156cb0f63dc0c7c3) holds the admin and signer roles; the admin role grants and revokes the signer role.

## Reviewer notes

### Mechanism

The proxy runs FreedSale through its EIP-1967 slot, initialised at version 2. buy (via _verifySignature), buyNft, buyNftWithPermit and buyTokenWithPermit each hash the buyer's purchase terms with EIP-712, recover the signer with OpenZeppelin ECDSA.recover (a plain ecrecover) and revert InvalidSignature unless hasRole(SIGNER_ROLE, signer). The role's admin is DEFAULT_ADMIN_ROLE; grantRole and revokeRole (AccessControlUpgradeable, onlyRole(getRoleAdmin(role))) replace a signer. The owner 0x0115...c7c3 holds DEFAULT_ADMIN_ROLE and SIGNER_ROLE; its account holds an EIP-7702 delegation, which still recovers under the change. Guards on the signed path at the block: whenNotPaused holds (paused false); currentPhaseId is 1 with price 10,000; USDC and USDT are supported payment tokens; the AML oracle is unset; deadlines and nonces come from the signed terms. Other holders of SIGNER_ROLE are not listed: AccessControl keeps no enumeration and the RoleGranted logs were not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the four purchase functions call only ECDSA.recover and hasRole (lines 796-797, 878-882, 968-973, 1191-1193).
- Ruled out: a purchase without the signer's signature: every buy path checks the signer role; createCustomDistribution is an admin grant, not a purchase.
- Ruled out: the address being unused implementation code: it is the proxy, initialised at version 2, with an owner, 13 NFTs sold and 130,000 (6 decimals) raised.
- Ruled out: a gas limit fixed in code: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: the buyer's own Permit2 signature in the two permit functions is Permit2's check, not this contract's; buy and buyNft take a direct approval instead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
