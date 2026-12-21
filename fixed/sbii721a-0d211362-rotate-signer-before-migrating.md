---
id: sbii721a-0d211362-rotate-signer-before-migrating
format: 2
title: NFT sale's signed mints stop if its minter account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minter account takes real code; the admin can give the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d21136236c0731378286be2ea3611a19280dd56'
  name: SBII721A
  code: verified
  code_url: https://etherscan.io/address/0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d#code
  proxy_of: '0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d'
  copies: 7
  family: 00804a30e378112a0097711ae5d4c32f
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key and revoke the old one before the minter account moves to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x0d21136236c0731378286be2ea3611a19280dd56'
  has: 363d3d373d3d3d363d737ed9a8f7ac8d915b18a1866a49fe01b6da2da00d5af4
  says: the address is an EIP-1167 clone of the SBII721A implementation
  for:
  - what
- id: verify
  source: '0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d'
  file: SBII721A.sol
  lines:
  - 3840
  - 3847
  has: hasRole(MINTER_ROLE, ECDSA.recover(_toSignedHash(data), signature));
  says: a voucher counts only if its ECDSA signer holds the minter role; no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d'
  file: SBII721A.sol
  lines:
  - 3785
  - 3799
  has: require(_verifySig(data, signature));
  says: the signed mint checks the voucher, then takes the payment and mints
  for:
  - evidence-1
  - what
- id: lazysell
  source: '0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d'
  file: SBII721A.sol
  line: 3785
  has: require(config.allowLazySell, "na");
  says: the signed mint needs the lazy-sell switch on
  for:
  - evidence-1
  - what
- id: config
  call: '0x0d21136236c0731378286be2ea3611a19280dd56'
  fn: config()(bool,bool,bool,bool,bool,bool,bool,uint64)
  is:
  - true
  - true
  - true
  - true
  - false
  - false
  - false
  - 0
  says: conf updates allowed, privilege on, lazy sell off, no supply cap
  for:
  - evidence-2
  - what
- id: updconf
  source: '0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d'
  file: SBII721A.sol
  lines:
  - 4058
  - 4073
  has: config.allowLazySell = _allowLazySell;
  says: the admin can turn lazy sell back on while config updates are allowed
  for:
  - evidence-2
  - what
- id: grant
  source: '0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d'
  file: SBII721A.sol
  line: 3217
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant the minter role to another key
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d'
  file: SBII721A.sol
  line: 3230
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke the old minter key
  for:
  - action
- id: roleadmin
  call: '0x0d21136236c0731378286be2ea3611a19280dd56'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the minter role
  for:
  - action
  - justification
- id: admins
  call: '0x0d21136236c0731378286be2ea3611a19280dd56'
  fn: listRoleWallet(bytes32)(address[])
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - '0x53a41265e10f66c987fb2e55a48939e1c50f3ea4'
  says: one account holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minters
  call: '0x0d21136236c0731378286be2ea3611a19280dd56'
  fn: listRoleWallet(bytes32)(address[])
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is:
  - '0x53a41265e10f66c987fb2e55a48939e1c50f3ea4'
  says: the same account holds the minter role
  for:
  - evidence-2
  - justification
- id: keycode
  code: '0x53a41265e10f66c987fb2e55a48939e1c50f3ea4'
  is: empty
  says: the admin and minter account has no code
  for:
  - action
  - evidence-2
- id: keynonce
  nonce: '0x53a41265e10f66c987fb2e55a48939e1c50f3ea4'
  is: 419
  says: the admin and minter account has a nonce of 419
  for:
  - evidence-2
- id: withdraw
  source: '0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d'
  file: SBII721A.sol
  lines:
  - 4076
  - 4086
  has: payable(reviver).transfer(address(this).balance);
  says: sale proceeds go to the beneficiary or, when unset, to the admin
  for:
  - whose
- id: benef
  call: '0x0d21136236c0731378286be2ea3611a19280dd56'
  fn: beneficiary()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no beneficiary is set, so the admin withdraws
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d21136236c0731378286be2ea3611a19280dd56'
  is: 0
  says: the address holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0d211362, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SBII721A clone: minter-role ECDSA vouchers, admin can grant a new minter; PQ-17 INFORMATIONAL,
    dormant. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: This clone of verified SBII721A accepts vouchers only through OZ 4.5 ECDSA.recover by the minter role. Sales are off but the admin can re-enable them, so the path is dormant, and the live admin can grant the role to a new key. PQ-17 INFORMATIONAL fits."
  claims: "f6a953984dae6204f2e8e56d83ae810e3ed61b1cc9d8b61526407f51fd8a62b2"
related: []
---

## What happens

This NFT collection sells mints against vouchers signed with ECDSA by an account holding the minter role. Voucher sales are switched off at the block; the admin can switch them on. If the minter account takes real code, its vouchers stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [signed mint](https://etherscan.io/address/0x7ed9a8f7ac8d915b18a1866a49fe01b6da2da00d#code) needs voucher sales on and a voucher whose ECDSA signer holds the minter role.
- One [account](https://etherscan.io/address/0x53a41265e10f66c987fb2e55a48939e1c50f3ea4) holds the admin and minter roles; it can grant the minter role and turn voucher sales back on.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of SBII721A. mint(wallet, amount, tokenID, nonce, pricePerUnit, denominatedAsset, signature) (lines 3766-3800) hashes the order with this address and the chain id, requires config.allowLazySell and config.allowPrivilege, then _verifySig (lines 3840-3847) recovers the eth-signed hash with OpenZeppelin 4.5.0 ECDSA.recover and requires hasRole(MINTER_ROLE, recovered). It then burns the nonce, requires wallet == msg.sender when wallet is set, takes the payment and mints. ECDSA only: SignatureChecker is compiled into the file but never called. Guards at block 26,438,999: allowLazySell false, allowPrivilege true, allowConfUpdate true, maxSupply 0 (no cap). updateConfig (lines 4058-4074, DEFAULT_ADMIN_ROLE, requires allowConfUpdate) can set allowLazySell again, so the path is dormant, not closed. The minter and admin role sets each hold one address, 0x53a4...3ea4, an account with no code and a nonce of 419. grantRole and revokeRole (admin of MINTER_ROLE is DEFAULT_ADMIN_ROLE) replace the minter; they check msg.sender, so the admin can still rotate after its own account takes code.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for a minter with real code: _verifySig calls ECDSA.recover only (line 3846); SignatureChecker.isValidSignatureNow is never called.
- Ruled out: a closed path: allowLazySell is false at the block, but updateConfig can set it while allowConfUpdate is true and the admin is an account with no code and a nonce of 419.
- Ruled out: a direct path for the same act: mintNext (lines 3641-3645) lets the minter mint directly, but without the buyer's payment, so it is not the same sale; the card keeps the stored-key notice rather than the signed-shortcut one.
- Ruled out: a rated issue: the recovery goes through Solidity's ecrecover with all gas forwarded, and the buyer redeems the voucher in the same call that checks it, so nothing breaks with nobody migrating.
- Ruled out: other copies of this code: not read; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
