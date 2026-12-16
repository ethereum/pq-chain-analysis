---
id: marketpayment-a0bf64aa-rotate-signer-before-migrating
format: 2
title: MarketPayment signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant and uninitialized, anyone can initialize it; its signer must be replaced before that account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  name: MarketPayment
  code: verified
  code_url: https://etherscan.io/address/0xa0bf64aa454a68b1c22b317a4c6582962c0976a7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Initialize with a trusted signer, then replace that signer before its account takes real code.
evidence_level: source
checks:
- id: inherits
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: contracts/payments/MarketPayment.sol
  lines:
  - 21
  - 26
  has: contract MarketPayment is Initializable,
  says: Initializable is the first base contract, so its flags sit in slot 0
  for:
  - notes
- id: initializable
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  lines:
  - 39
  - 44
  has: bool private _initialized;
  says: Initializable declares _initialized as its first state variable
  for:
  - notes
- id: slot0
  storage: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  slot: '0x0'
  is: '0x0'
  says: slot 0 is zero, so _initialized is false and the initializer never ran
  for:
  - evidence-3
  - justification
  - what
- id: init-fn
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: contracts/payments/MarketPayment.sol
  lines:
  - 50
  - 62
  has: public initializer
  says: __MarketPayment_init is an open initializer guarded only by the initializer modifier
  for:
  - action
- id: init-signer
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: contracts/payments/MarketPayment.sol
  line: 60
  has: _setupRole(SIGNER_ROLE, signer);
  says: the signer role is granted inside the initializer to the signer passed in
  for:
  - evidence-2
  - evidence-3
  - what
- id: init-admin
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: contracts/payments/MarketPayment.sol
  line: 61
  has: _setupRole(DEFAULT_ADMIN_ROLE, _msgSender());
  says: the initializer grants DEFAULT_ADMIN_ROLE to its caller
  for:
  - evidence-2
  - evidence-3
  - what
- id: init-open
  call: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  data: '0x3e7014ef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003'
  from: '0x0000000000000000000000000000000000000009'
  is: 0x
  says: an arbitrary caller can still call __MarketPayment_init, which would set a signer and make the caller admin
  for:
  - evidence-2
  - justification
  - what
- id: verify-src
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: contracts/payments/MarketPayment.sol
  lines:
  - 156
  - 163
  has: hasRole(SIGNER_ROLE, ECDSAUpgradeable.recover(digest, signature));
  says: pay() accepts a signature when the recovered address holds SIGNER_ROLE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay-check
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: contracts/payments/MarketPayment.sol
  lines:
  - 64
  - 68
  has: "require(\n            _verify(_hash(data), data.signature),"
  says: pay() requires _verify to pass before moving any asset
  for:
  - notes
- id: ecdsa
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered through the ecrecover precompile, which EIP-8151 makes return nothing for an
    account with real code
  for:
  - evidence-1
  - what
- id: transfer
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: contracts/payments/MarketPayment.sol
  lines:
  - 76
  - 81
  has: IERC20TransferProxy(erc20transferProxy).erc20safeTransferFrom(
  says: pay() moves users' assets from asset.from to asset.to, so the assets an order moves are users'
  for:
  - whose
- id: pay-reverts
  call: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  fn: pay((string,string,((bytes4,bytes),uint256,address,address)[],((bytes4,bytes),uint256,address,address)[],bytes))
  args:
  - - ''
    - ''
    - []
    - []
    - '0x468f7f7bc7c8324db3a57c69420c5e2f4c20de16ab850f7df92748caf29176c17cf3c1ca79b16b098737dc710bc908bd15ee10a4782036900e49d6a14caa6d1a1c'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: Signature invalid or unauthorized
  says: pay() reverts for a valid signature from an account that holds no role, so no signed path succeeds while
    uninitialized
  for:
  - notes
- id: grant-role
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 139
  - 141
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant the signer role to a new account
  for:
  - notes
- id: revoke-role
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 152
  - 154
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke the signer role
  for:
  - notes
- id: rotate
  source: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 139
  - 154
  has: function grantRole(bytes32 role, address account)
  says: the admin replaces the signer through grantRole and revokeRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE (0x00)
  for:
  - notes
- id: has-role
  call: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: false
  says: the account recovered from the test order does not hold SIGNER_ROLE
  for:
  - notes
- id: is-contract
  code: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  is: contract
  bytes: 7490
  says: the address holds 7,490 bytes of contract code, not a delegation
  for:
  - notes
- id: eip1967-impl
  storage: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty, so it is not an EIP-1967 proxy
  for:
  - notes
- id: eip1967-admin
  storage: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: eip1967-beacon
  storage: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0'
  says: the EIP-1967 beacon slot is empty
  for:
  - notes
- id: no-upgrade-to
  selector: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - notes
- id: no-upgrade-call
  selector: '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0bf64aa454a68b1c22b317a4c6582962c0976a7'
  is: '0'
  says: the address holds 0 ETH at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a0bf64aa, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): MarketPayment trusts an ECDSA signer holding
    SIGNER_ROLE in pay(). At block 26,438,999 slot 0 is zero and __MarketPayment_init succeeds from any caller,
    granting SIGNER_ROLE to the signer passed and DEFAULT_ADMIN_ROLE to the caller, so the path is dormant (anyone
    can set it up), not closed; the admin can rotate the signer with grantRole/revokeRole. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: pay() recovers ECDSA and checks SIGNER_ROLE; slot 0 is zero and __MarketPayment_init succeeds from any sender, so the path is dormant and the admin can rotate the signer."
  claims: "d5996e81fcf2b156639d120ff70a5d36b7b44c094de4c76b92c4c94fb2e16cd8"
related: []
---

## What happens

MarketPayment accepts orders when pay() recovers the signer with ECDSA and finds SIGNER_ROLE. It is uninitialized: anyone can call the initializer to set a signer and become admin. An admin can replace the signer; a signer whose account takes real code is rejected, an EIP-7702 delegation works.

## Evidence

- The [verified source](https://etherscan.io/address/0xa0bf64aa454a68b1c22b317a4c6582962c0976a7#code) has pay() recover the signer with ECDSA and check it holds SIGNER_ROLE.
- The [initializer](https://etherscan.io/address/0xa0bf64aa454a68b1c22b317a4c6582962c0976a7#code) is open: anyone can set a signer and become admin, and the admin can grant or revoke the signer role.
- At block 26,438,999 it [holds 0 ETH](https://etherscan.io/address/0xa0bf64aa454a68b1c22b317a4c6582962c0976a7) and is uninitialized, so no signer or admin was ever set.

## Reviewer notes

### Mechanism

pay() (MarketPayment.sol lines 64-68) requires _verify(_hash(data), data.signature). _verify (lines 156-163) returns hasRole(SIGNER_ROLE, ECDSAUpgradeable.recover(digest, signature)); recover calls the ecrecover precompile (ECDSAUpgradeable.sol line 173). SIGNER_ROLE is first granted in __MarketPayment_init (line 60), which also grants DEFAULT_ADMIN_ROLE to its caller (line 61). Initializable's _initialized is slot 0 and is zero, and __MarketPayment_init succeeds from an arbitrary sender (init-open), so the contract is uninitialized and dormant, and anyone can initialize it to set a signer and become admin. After initialization the admin can replace the signer with grantRole or revokeRole (AccessControlUpgradeable.sol lines 139-141 and 152-154); SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE (role-admin). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a signer whose account takes real code fails _verify; the admin rotates it first. pay() moves assets from asset.from to asset.to through the transfer proxies (lines 76-81). The address is not a proxy (EIP-1967 slots empty, no upgrade selectors) and holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no other signed path: _verify is the only call to recover in MarketPayment.sol and pay() is its only caller (lines 64-68, 156-163).
- Ruled out: not a proxy and no upgrade path: EIP-1967 implementation, admin and beacon slots are empty and upgradeTo and upgradeToAndCall selectors are absent.
- Ruled out: the initializer already ran: no, slot 0 is zero and __MarketPayment_init succeeds from an arbitrary sender, so the path is dormant, not closed.
- Ruled out: the row's 90-day call count is 0 and the dossier's scan, use and copies blocks are empty, so no transaction or copy uses this address; the card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
