---
id: operatorvault-c94423d6-rotate-signer-before-migrating
format: 2
title: Textile vault signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the admins can replace either key before that
  happens.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  name: OperatorVault
  project: textile
  code: verified
  code_url: https://etherscan.io/address/0xc94423d6a7673b8635401024f76928ce1f7ef9e3#code
  copies: 3
  family: 8fddb234fe024b989e9c8df5d9501515
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Replace both signer keys before either signer's account takes real code; the risk signer's replacement activates
  after a one-day delay.
evidence_level: source
checks:
- id: recover
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/libraries/VaultLib.sol
  lines:
  - 194
  - 197
  has: (address recovered, ECDSA.RecoverError recoveryError,) = ECDSA.tryRecover(hash, signature); return recoveryError
    == ECDSA.RecoverError.NoError && recovered == signer;
  says: each signer signature is recovered with ECDSA and the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: no-contract-sig
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/libraries/VaultLib.sol
  line: 193
  has: Contract-signature validation is not performed for these two signer roles.
  says: the two signer roles are never asked through ERC-1271, only through the recovered address
  for:
  - evidence-1
  - what
- id: envelope
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/libraries/VaultPolicy.sol
  lines:
  - 496
  - 497
  has: if (!VaultLib.isSigner(src.strategySigner(), hash, operatorSig)) return VaultLib.ERC1271_FAIL; if (!VaultLib.isSigner(src.riskSigner(),
    hash, riskSig)) return VaultLib.ERC1271_FAIL;
  says: an order is rejected unless both the stored strategy signer and the stored risk signer recover
  for:
  - evidence-2
  - what
- id: attestation
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/libraries/VaultPolicy.sol
  lines:
  - 673
  - 676
  has: '!VaultLib.isSigner(src.strategySigner(), digest, strategySignature)'
  says: a NAV attestation is rejected unless both stored signers recover from it
  for:
  - evidence-2
  - what
- id: isvalid
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines:
  - 536
  - 541
  has: return VaultPolicy.validateEnvelope(hash, signature, address(this));
  says: the vault's ERC-1271 answer for an order comes from the envelope check
  for:
  - what
- id: strategy-setter
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines:
  - 564
  - 567
  has: function setStrategySigner(address next) external onlyOperatorAdmin {
  says: the operator admin replaces the strategy signer by a call
  for:
  - action
  - evidence-2
  - justification
- id: strategy-store
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/libraries/VaultPolicy.sol
  lines:
  - 511
  - 513
  has: roles.strategySigner = next;
  says: the setter writes the stored strategy signer
  for:
  - notes
- id: risk-propose
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines:
  - 569
  - 572
  has: function proposeRiskSigner(address next) external onlyRiskAdmin {
  says: only the risk admin proposes a new risk signer
  for:
  - action
  - evidence-2
  - justification
- id: risk-accept
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines:
  - 574
  - 577
  has: function acceptRiskSigner() external {
  says: anyone activates the proposed risk signer once its delay has passed
  for:
  - action
  - justification
- id: risk-store
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/libraries/VaultPolicy.sol
  lines:
  - 536
  - 540
  has: roles.riskSigner = next;
  says: accepting the proposal replaces the stored risk signer
  for:
  - notes
- id: op-admin
  call: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: operatorAdmin()(address)
  is: '0x52e54beCE20A438F12Edd057171a2D7aB442488a'
  says: the operator admin that replaces the strategy signer at the block
  for:
  - action
  - evidence-2
  - justification
- id: risk-admin
  call: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: riskAdmin()(address)
  is: '0x51727A09b55d56BF8f3CBe61f460327330aECbA4'
  says: the risk admin that proposes the risk signer at the block
  for:
  - action
  - evidence-2
  - justification
- id: delay
  call: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: riskSignerDelay()(uint256)
  is: 86400
  says: a proposed risk signer activates after 86,400 seconds, one day
  for:
  - action
- id: op-admin-nonce
  nonce: '0x52e54bece20a438f12edd057171a2d7ab442488a'
  min: 1
  says: the operator admin Safe has executed a transaction, so it is live
  for:
  - action
- id: risk-admin-nonce
  nonce: '0x51727a09b55d56bf8f3cbe61f460327330aecba4'
  min: 1
  says: the risk admin Safe has executed transactions, so it is live
  for:
  - action
- id: strategy
  call: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: strategySigner()(address)
  is: '0x798d75CDe9972811848455B1Fc9EA6c64532dAAe'
  says: the stored strategy signer at the block
  for:
  - evidence-3
- id: risk
  call: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: riskSigner()(address)
  is: '0x9bC2f7601f22fFA95bD9dDbF9Bc11d06f54B32a3'
  says: the stored risk signer at the block
  for:
  - evidence-3
- id: strategy-code
  code: '0x798d75cde9972811848455b1fc9ea6c64532daae'
  is: empty
  bytes: 0
  says: the strategy signer's account holds no code at the block
  for:
  - evidence-3
  - justification
- id: risk-code
  code: '0x9bc2f7601f22ffa95bd9ddbf9bc11d06f54b32a3'
  is: empty
  bytes: 0
  says: the risk signer's account holds no code at the block
  for:
  - evidence-3
  - justification
- id: paused
  call: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: live-tx
  tx: '0xa2d4ef3d5601bf17c78d6fac039dae760ac97405ab0960c49f76d6b9b877ca8d'
  to: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  ok: true
  says: a real transaction sent to this vault succeeded at block 26,378,888
  for:
  - evidence-3
- id: supply
  call: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: totalSupply()(uint256)
  is: 50001054830
  says: 50,001.05 shares are outstanding at the block
  for:
  - whose
- id: deposit
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines:
  - 792
  - 796
  has: '_pullExact(inCorridor ? corridorAsset : settlementAsset, owner, assets);'
  says: depositors' own assets are pulled in and recorded for their controller
  for:
  - whose
- id: corridor
  call: '0xbed7d999f1d71ac70c263f64c7c7e009d691be2e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  is: '122541773315595018875203'
  says: the vault holds 122,541.77 MYRC of its corridor asset at the block
  for:
  - whose
- id: no-permit
  selector: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the vault's code has no EIP-2612 permit selector
  for:
  - notes
- id: team
  source: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  file: contracts/v3/filler/vault/OperatorVault.sol
  line: 2
  has: Copyright (c) 2026 Textile, Inc.
  says: the verified source names Textile as the contract's author
  for:
  - project
- id: vault-name
  call: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  fn: name()(string)
  is: USDT/MYRC Textile Vault
  says: the share token's on-chain name names Textile and the two assets
  for:
  - project
- id: vault-code
  code: '0xc94423d6a7673b8635401024f76928ce1f7ef9e3'
  is: contract
  bytes: 20115
  says: this address runs 20,115 bytes of contract code, not a delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c94423d6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: OperatorVault (VaultPolicy): moved from signed-shortcut-lost to rotate-signer-before-migrating (PQ-17).
    The row''s old note described a solmate permit, but this vault has no EIP-2612 selector; its signature check
    is VaultLib.isSigner (VaultPolicy 496-497, 673-676; VaultLib 194-196), which requires the order and NAV attestations
    to carry the stored strategy and risk signers'' ECDSA signatures, with no ERC-1271 path. Both signers are live
    EOAs; setStrategySigner and proposeRiskSigner/acceptRiskSigner (riskSignerDelay 86,400 s) are callable by live
    Safes, so each key must be rotated before its account takes real code. INFORMATIONAL, liveness: permissionless
    voidDepositEpoch and settleRedeemEmergencyInKind still let depositors and redeemers out without a signer. The
    vault holds 122,541.77 MYRC plus a 20,029.64 USDT adapter position behind 50,001.05 shares, but the address
    itself holds no ETH or priced token, so value.usd stays 0. The refuter agreed with no objection; the delegatecalled
    VaultPolicy library 0x9c76d6e3 is the verified source read.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: VaultLib.isSigner recovers each signature with ECDSA and requires the stored strategy and risk signers, with no ERC-1271 path (no-contract-sig), both order envelopes and NAV attestations require both signers, the admins can replace either key (the risk one after a one-day delay), both signers have no code at the block, and the vault is in use. The loss is only for a signer whose account moves to real code, and the admins can rotate first, which is the PQ-17 notice."
  claims: "2fbdfcaf9f01bbf54a18b885c141f767fb998ec8e239be5d2e42995c2cf0b4eb"
related: []
---

## What happens

The vault accepts a limit order only when its strategy signer and risk signer both sign it with ECDSA; each recovered address is compared with a stored key. A signer whose account takes real code stops counting: orders are rejected and the price attestations that settle epochs cannot be verified.

## Evidence

- [The vault's signature check](https://etherscan.io/address/0xc94423d6a7673b8635401024f76928ce1f7ef9e3#code) recovers each signature with ECDSA and requires it to equal the stored signer; it never asks a signer contract.
- [Every order and every NAV attestation the vault checks](https://etherscan.io/address/0xc94423d6a7673b8635401024f76928ce1f7ef9e3#code) needs both stored signers; the operator admin and the risk admin can replace them.
- The vault is in use: [this transaction](https://etherscan.io/tx/0xa2d4ef3d5601bf17c78d6fac039dae760ac97405ab0960c49f76d6b9b877ca8d) called it successfully, and both stored signers hold no code at the block.

## Reviewer notes

### Mechanism

isValidSignature (OperatorVault.sol 536-542) returns 0xffffffff when paused or inside a guarded mutation, else delegatecalls VaultPolicy.validateEnvelope. That rebuilds the Permit2 witness digest, applies the order policy, then requires VaultLib.isSigner(strategySigner(), hash, operatorSig) and VaultLib.isSigner(riskSigner(), hash, riskSig) (VaultPolicy.sol 496-497); either failure returns 0xffffffff, so Permit2 refuses the fill. VaultLib.isSigner (194-197) is ECDSA.tryRecover followed by recovered == signer; the comment above says contract-signature validation is not performed for these two roles. The same keys sign NAV attestations: verifyAttestation (673-676) reverts InvalidAttestation unless both recover, reached by processDepositEpoch and settleRedeemEpoch. The keys are storage: setStrategySigner (operator admin) writes roles.strategySigner; the risk admin proposes and anyone accepts after riskSignerDelay. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so a signer that migrates before its key is replaced stops matching; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A direct call for the same act (PQ-19): no vault function authorises an order or an attestation without the two signatures; the strategy signer's direct right is to close a redemption epoch early, a different act.
- Ruled out: PQ-15: a deposit epoch whose attestation cannot verify can be voided by anyone after valuationTimeout (86,400 s) and depositors claim refunds; a closed redemption epoch settles in kind after emergencyExitTimeout (172,800 s). A signer can withhold an attestation without migrating.
- Ruled out: The family replay is not cited: tx 0xb013df85c6abff6bfa8f684376bf796896bdb8c65b2a4e73acbe6f6335e91739 calls 0x0B0D1ba689F70d3962319548e972087375F149C2 with a sibling vault 0xB14f2BC3587080DbD9b650D6c1dA30F620bAa473 and signer 0x47310f32149bf764b9c6f23c54b948f2e19e7be3, so it is evidence about that vault, not this one.
- Ruled out: The old row's permit: the vault's runtime code has no EIP-2612 permit selector; the solmate ERC20 in its source tree is imported only by a vendor struct library.
- Ruled out: Not an unused implementation or a library: this address is a deployed vault with its own roles, shares and epochs; the header's family id and 3 copies describe the linked library's code.
- Ruled out: Nothing is closed: paused() is false, both signers hold no code, and both setters are reachable by Safe contracts that have executed transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
