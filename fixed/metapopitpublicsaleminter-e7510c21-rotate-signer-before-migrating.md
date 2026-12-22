---
id: metapopitpublicsaleminter-e7510c21-rotate-signer-before-migrating
format: 2
title: MetaPopit minter's signing key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the authorizer key's account takes real code, and the admin can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  name: MetaPopitPublicSaleMinter
  code: verified
  code_url: https://etherscan.io/address/0xe7510c211e829f4182220f508a4ece1b0433df3d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the authorizer role to a new key and revoke the old one before moving the authorizer key's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  file: contracts/libraries/NftMintingStation.sol
  line: 91
  has: ECDSA.tryRecover(hash, signature);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  file: contracts/libraries/NftMintingStation.sol
  line: 92
  has: hasRole(AUTHORIZER_ROLE, recovered)
  says: the recovered address must hold the authorizer role
  for:
  - evidence-1
  - justification
  - what
- id: mintreq
  source: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  file: contracts/MetaPopitPublicSaleMinter.sol
  line: 115
  has: require(isAuthorized(_hashMintPayload(_quantity, value, _msgSender()), _signature), "Not signed by authorizer");
  says: mint requires an authorizer's signature over quantity, price and buyer
  for:
  - evidence-1
  - what
- id: backend
  source: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  file: contracts/MetaPopitPublicSaleMinter.sol
  line: 99
  has: backend signature
  says: the source calls the signature the team's backend signature
  for:
  - action
- id: authkey
  call: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0'
  - '0x243e2aa7ceaedb7cd6f0713aa543cd1ec969759f'
  is: true
  says: 0x243e2aa7 holds the authorizer role at the block
  for:
  - what
- id: authcode
  code: '0x243e2aa7ceaedb7cd6f0713aa543cd1ec969759f'
  is: empty
  says: the authorizer key's account has no code at the block
  for:
  - what
- id: grant
  source: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 143
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x14dd327f3834be9d0f7cf44f6cf11c96ded83bd68d1a1b3926d35739e7bb88d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the authorizer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x92deb1a25a2e43867600c5db449562e68161e71d'
  is: true
  says: 0x92deb1a2 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  nonce: '0x92deb1a25a2e43867600c5db449562e68161e71d'
  min: 80
  says: the admin is an account that has sent 80 transactions
  for:
  - justification
- id: operator
  call: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x0ac3f5a5ba53c5160760ce9a93a98fe1a4951c79'
  is: true
  says: 0x0ac3f5a5 holds the operator role at the block
  for:
  - what
- id: end
  call: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  fn: endTimestamp()(uint256)
  is: 1650981600
  says: the sale ended at 1650981600, 2022-04-26
  for:
  - what
- id: toolate
  call: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  fn: mint(uint256,uint8,bytes)
  args:
  - 1
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Mint too late
  says: a mint at the block reverts because the sale window has ended
  for:
  - what
- id: status
  call: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  fn: currentStatus()(uint8)
  is: 2
  says: the status is still claim
  for:
  - what
- id: dates
  source: '0xe7510c211e829f4182220f508a4ece1b0433df3d'
  file: contracts/MetaPopitPublicSaleMinter.sol
  lines:
  - 204
  - 217
  has: endTimestamp = _endTimestamp;
  says: setMintDates, for the owner or operator, sets new sale dates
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
- who: r-e7510c21, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaPopit public-sale minter: mint requires an ECDSA signature from a holder of the authorizer
    role, held by one key without code; the default admin, a live account without code, can grant and revoke the
    role. Dormant at the block (the sale ended 2022-04-26, mint reverts Mint too late) but the admin or operator
    can reopen it with setMintDates. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL. The refuter agreed;
    no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAuthorized (NftMintingStation.sol:89-97) accepts only AUTHORIZER_ROLE signers; the live admin 0x92deb1a2 holds that role's admin role; the sale-window state read and reopen path hold"
  claims: "461c18d45dd503b0a09b016b1bf81bf09e054580d32edb2573a4022f9fbd949e"
related: []
---

## What happens

Buyers mint here with a signature, recovered with ECDSA, from a key that holds the authorizer role. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale window closed in April 2022, and the admin or operator can reopen it.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xe7510c211e829f4182220f508a4ece1b0433df3d#code) recovers the mint signature with ECDSA and accepts it if the signer holds the authorizer role.
- The [admin](https://etherscan.io/address/0x92deb1a25a2e43867600c5db449562e68161e71d) can grant that role to a new key and revoke the old one.

## Reviewer notes

### Mechanism

mint (MetaPopitPublicSaleMinter.sol line 115) requires isAuthorized on an EIP-712 hash of quantity, price and buyer. isAuthorized (NftMintingStation.sol lines 89-97) calls ECDSA.tryRecover and accepts the signature only if the recovered address holds AUTHORIZER_ROLE. At the block that role is held by 0x243e2aa7ceaedb7cd6f0713aa543cd1ec969759f, an account with no code that has never sent a transaction (the comment at line 99 calls it the backend signature). AUTHORIZER_ROLE's admin role is DEFAULT_ADMIN_ROLE, held by 0x92deb1a25a2e43867600c5db449562e68161e71d, an EOA with nonce 80, so grantRole and revokeRole (AccessControl.sol lines 130 and 143) can rotate the key. The status is still claim (2) and 5,509 tokens remain, but endTimestamp is 1650981600 (2022-04-26), so mint reverts with Mint too late; setMintDates (lines 204-217), callable by the admin or the operator 0x0ac3f5a5ba53c5160760ce9a93a98fe1a4951c79 (an EOA, nonce 51), reopens it. The collection still lists this contract as a minter (isMinter true). The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for an authorizer with code: isAuthorized (lines 89-97) only calls ECDSA.tryRecover and hasRole.
- Ruled out: the path closed for good: the sale window ended in 2022, but setMintDates can reopen it, and both the admin and the operator are live EOAs at the block.
- Ruled out: a fixed gas amount: OpenZeppelin's tryRecover calls the ecrecover builtin, which forwards the gas it needs; nothing breaks under the change with nobody migrating.
- Ruled out: a direct path for buyers: mintFree, mintReserve and mintRemaining mint without a signature, but only for the admin or operator.
- Ruled out: a proxy or copies: the contract is not a proxy, and the scan lists no proxies or copies running its code.
- Ruled out: the notContract guard (ContractGuard.sol) already refuses buyers whose accounts hold any code, an EIP-7702 delegation included; that is not an effect of the change and concerns buyers, not the signing key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
