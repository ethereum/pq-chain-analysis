---
id: cyanvaultv2-f0b03f2d-rotate-signer-before-migrating
format: 2
title: Cyan vault stops auto-liquidations if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the vault's admin can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0b03f2dfa90aa35c8a0df8d28f946bb8105d234'
  name: CyanVaultV2
  project: cyan
  code: verified
  code_url: https://etherscan.io/address/0x2da9e72d1c1b6856af3c9570161d450277a3db02#code
  proxy_of: '0x2da9e72d1c1b6856af3c9570161d450277a3db02'
  copies: 1
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the auto-liquidation signer with updateCyanSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2da9e72d1c1b6856af3c9570161d450277a3db02'
  file: contracts/main/CyanVaultV2.sol
  line: 530
  has: require(signedHash.recover(info.signature) == cyanSigner, "Invalid Signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x2da9e72d1c1b6856af3c9570161d450277a3db02'
  file: contracts/main/CyanVaultV2.sol
  lines:
  - 272
  - 278
  has: onlyRole(CYAN_ROLE)
  says: auto-liquidation needs the auto-liquidation flag, an unpaused vault, CYAN_ROLE and the signer's signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2da9e72d1c1b6856af3c9570161d450277a3db02'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is plain ecrecover, with no ERC-1271 path
  for:
  - what
- id: rotate
  source: '0x2da9e72d1c1b6856af3c9570161d450277a3db02'
  file: contracts/main/CyanVaultV2.sol
  lines:
  - 506
  - 510
  has: function updateCyanSigner(address signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0xf0b03f2dfa90aa35c8a0df8d28f946bb8105d234'
  slot: 316
  is: '0x00000000000000000000004477332adc9545c48a4e5a10e1a202cf224fae9301'
  says: cyanSigner is 0x4477…ae93 and autoLiquidationEnabled is set, packed in one slot
  for:
  - what
- id: signer-code
  code: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: 0
  says: the signer has never sent a transaction; presumed live
  for:
  - notes
- id: auto
  call: '0xf0b03f2dfa90aa35c8a0df8d28f946bb8105d234'
  fn: autoLiquidationEnabled()(bool)
  is: true
  says: auto-liquidation is enabled
  for:
  - what
- id: paused
  call: '0xf0b03f2dfa90aa35c8a0df8d28f946bb8105d234'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: supply
  call: '0x4b752cfaa96e3d77d18d5a8475f0040013639342'
  fn: totalSupply()(uint256)
  is: 0
  says: the vault's token has no supply
  for:
  - what
- id: vault-token
  call: '0xf0b03f2dfa90aa35c8a0df8d28f946bb8105d234'
  fn: _cyanVaultTokenAddress()(address)
  is: '0x4b752cfaa96e3d77d18d5a8475f0040013639342'
  says: the vault's token address
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf0b03f2dfa90aa35c8a0df8d28f946bb8105d234'
  is: 0
  says: the vault holds no units of its currency token
  for:
  - notes
- id: admin-role
  call: '0xf0b03f2dfa90aa35c8a0df8d28f946bb8105d234'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  is: true
  says: the Safe 0x59d0…31f9 holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs two signatures
  for:
  - action
  - evidence-2
- id: safe-owners
  call: '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  fn: getOwners()(address[])
  is:
  - '0x3dc20a7287d2058b4346a68e8542a474a1a03afa'
  - '0xfb0068dde76d02efd2c8beadab88a6d7161acf6d'
  - '0xb4d610ac13a4145c58533d85b27704259b551b87'
  says: the admin Safe has three owners
  for:
  - evidence-2
- id: cyan-role
  call: '0xf0b03f2dfa90aa35c8a0df8d28f946bb8105d234'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x321163fcbab3bac890d4fb1f03b22c5c6bd95bc472ee55584937974a1db03356'
  - '0x49945151409185d2df87c4af797a4f909d224b07'
  is: true
  says: 0x4994…4b07 holds CYAN_ROLE, which may call the auto-liquidation functions
  for:
  - notes
- id: cyan-role-nonce
  nonce: '0x49945151409185d2df87c4af797a4f909d224b07'
  min: 793
  says: the CYAN_ROLE holder is a live sender
  for:
  - notes
- id: team
  source: '0x2da9e72d1c1b6856af3c9570161d450277a3db02'
  file: contracts/main/CyanVaultV2.sol
  line: 20
  has: /// @title Cyan Vault - Cyan's staking solution
  says: the verified source names Cyan as its team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f0b03f2d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: CyanVaultV2 proxy auto-liquidations need the stored cyanSigner''s ECDSA signature;
    the admin Safe can updateCyanSigner. Copies 0x4e6ed024, 0x3229a12f, 0xfce56eea listed on the task. LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "958557398871811b4cd2d467aabe854e7cf53a7ace305163cbc0880ec0594965"
related: []
---

## What happens

This Cyan vault lets its operators auto-liquidate a payment plan when a stored signer signs with ECDSA. If the signer's account takes real code, auto-liquidation stops; an EIP-7702 delegation keeps working. The vault is unpaused, auto-liquidation is on, and its vault token has no supply.

## Evidence

- The [verified code](https://etherscan.io/address/0x2da9e72d1c1b6856af3c9570161d450277a3db02#code) requires the recovered signer to equal the stored signer before each auto-liquidation.
- updateCyanSigner replaces the signer; the [admin](https://etherscan.io/address/0x59d0cf44afc131db06420b1cf1583286ae7631f9) holding that role is a 2-of-3 Safe.

## Reviewer notes

### Mechanism

autoLiquidatePlan, autoLiquidateByEarlyUnwindOpensea and autoLiquidateByEarlyUnwindCyan (lines 272-323) are guarded by onlyAutoLiquidated (autoLiquidationEnabled), whenNotPaused and onlyRole(CYAN_ROLE), then call verifyAutoLiquidationSignature (lines 517-531): a deadline check, a hash of plan id, ape plan ids, price, expiry and chain id with the eth_sign prefix, and ECDSA recover compared with cyanSigner (line 530). On success the vault calls the payment plan's liquidate or early unwind. cyanSigner is set in initializeV3 and replaced by updateCyanSigner (lines 506-510, DEFAULT_ADMIN_ROLE). At the block: cyanSigner (slot 316, packed with autoLiquidationEnabled = true) is 0x4477…ae93, an account with no code and nonce 0; paused() is false; DEFAULT_ADMIN_ROLE is held by Safe 1.3.0 0x59d0…31f9 (threshold 2 of 3 EOA owners); CYAN_ROLE is held by 0x4994…4b07 (nonce 793) and 0x5f8c…04dd (a contract). The proxy's EIP-1967 admin is a ProxyAdmin owned by EOA 0xdf57…e50c (nonce 981), which can also upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the vault uses OpenZeppelin ECDSA recover only, which calls ecrecover (ECDSAUpgradeable line 152); none in lines 517-531.
- Ruled out: a dead path: autoLiquidationEnabled is true, the vault is not paused, the CYAN_ROLE holder 0x4994…4b07 has sent 793 transactions, and the signer key is presumed live (nonce 0, no code).
- Ruled out: a dead setter: DEFAULT_ADMIN_ROLE is held at the block by a Safe whose three owners are EOAs; updateCyanSigner needs only that role.
- Ruled out: a rated issue: the signature is fresh per liquidation and checked at once; no party holds an earlier signature that a later recheck could void, and the recovery forwards all gas (no fixed amount).
- Ruled out: holdings: USDC (its currency, slot 311) balance 0 and ETH 0; the vault token supply is 0. ERC-721 or ERC-1155 holdings were not listed (no transfer index read).
- Ruled out: copies: the same implementation runs behind proxies 0x4e6ed024, 0x3229a12f and 0xfce56eea; each has its own state and is not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
