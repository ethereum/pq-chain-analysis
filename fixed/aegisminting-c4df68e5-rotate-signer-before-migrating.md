---
id: aegisminting-c4df68e5-rotate-signer-before-migrating
format: 2
title: YUSD mints and redeems stop if the order signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The trusted signer is stored and replaceable; a sender's tight gas limit is a separate issue.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  name: AegisMinting
  code: verified
  code_url: https://etherscan.io/address/0xc4df68e592245ca5202fe8b7c438d2b799820fc2#code
  copies: 7
  family: 64a75ea6dffdd89dbaa0ecea39a2cc13
  upgradeable: 'no'
  admin: '0x4fe78ef65bd8edded480efab030ba680646503c8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 210
impact: liveness
action: Set a new trusted signer with setTrustedSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/lib/OrderLib.sol
  line: 66
  has: address signer = ECDSA.recover(orderHash, signature);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/lib/OrderLib.sol
  line: 69
  has: if (signer != expectedSigner) revert InvalidSignature();
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: mintcall
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 271
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: mint checks the order against the config's trusted signer
  for:
  - evidence-1
  - what
- id: redeemcall
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 310
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: requestRedeem checks the order against the config's trusted signer
  for:
  - evidence-1
  - what
- id: userpays
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 275
  has: safeTransferFrom(order.userWallet, address(this), order.collateralAmount)
  says: a mint takes the user's collateral
  for:
  - whose
- id: userlocks
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 327
  has: yusd.safeTransferFrom(order.userWallet, address(this), order.yusdAmount);
  says: a redeem request locks the user's YUSD
  for:
  - whose
- id: cfg
  call: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  fn: aegisConfig()(address)
  is: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  says: the config contract this address reads the signer from
  for:
  - evidence-2
  - what
- id: signer
  call: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  fn: trustedSigner()(address)
  is: '0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e'
  says: the trusted signer at the block
  for:
  - what
- id: signercode
  code: '0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: setter
  source: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  file: contracts/AegisConfig.sol
  lines:
  - 75
  - 78
  has: function setTrustedSigner(address signer) external onlyOwner
  says: the config's owner can replace the trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cfgowner
  call: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  fn: owner()(address)
  is: '0x4fe78ef65bd8edded480efab030ba680646503c8'
  says: the config's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x4fe78ef65bd8edded480efab030ba680646503c8'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a multisig with a threshold of three
  for:
  - evidence-2
- id: mintpause
  call: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  fn: mintPaused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - notes
- id: redeempause
  call: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  fn: redeemPaused()(bool)
  is: false
  says: redeeming is not paused at the block
  for:
  - notes
- id: swapcfg
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 545
  has: function setAegisConfigAddress(IAegisConfig _config) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the default admin can point this contract at another config
  for:
  - notes
- id: admin
  call: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  fn: defaultAdmin()(address)
  is: '0x4fe78ef65bd8edded480efab030ba680646503c8'
  says: the default admin is the same multisig
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4df68e5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks unless the signer''s account takes real code'' is false; the
    real mint 0x8a8e... fails OutOfGas under EIP-8151 with nobody migrating (sender''s tight gas limit). Say only
    that the signer key needs rotating before it migrates, and file the gas-limit break separately as PQ-18. (the
    card was edited after this answer)'
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AegisMinting (verified): mint and redeem orders need an ECDSA signature from the trusted signer
    stored in config 0x90cc…db00; its owner, a live 3-of-5 Safe, replaces it with setTrustedSigner. PQ-17, INFORMATIONAL
    (re-rated from LOW), confirmed. Justification narrowed after the refuter (the sender''s tight gas limit is the
    separate sender-gas-limits row).'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint/requestRedeem verify against aegisConfig.trustedSigner() via ECDSA with no ERC-1271 (OrderLib.sol:66-69); setTrustedSigner is onlyOwner, owner is a 3-threshold Safe; node reads match."
  claims: "517839b31b505f888ff937bc79dc1696232f356650533fe807fb9dd11cbd47e1"
related: []
---

## What happens

Minting and redeeming YUSD here needs an order signed with ECDSA by one trusted signer, kept in a separate config contract. If that signer's account takes real code, every order fails until its owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mint and requestRedeem](https://etherscan.io/address/0xc4df68e592245ca5202fe8b7c438d2b799820fc2#code) recover the order signature with ECDSA and require the config's trusted signer.
- The [config](https://etherscan.io/address/0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00#code) lets its owner, a multisig with a threshold of three, replace the signer with setTrustedSigner.

## Reviewer notes

### Mechanism

mint (AegisMinting.sol line 271), requestRedeem (line 310) and depositIncome (line 461) call OrderLib.verify with aegisConfig.trustedSigner(). verify (OrderLib.sol lines 59-73) recovers the EIP-712 order hash with OpenZeppelin ECDSA.recover, which reverts on a failed recovery, and reverts InvalidSignature unless the recovered address equals that signer. At block 26,438,999 aegisConfig is 0x90cc...db00, its trustedSigner is 0xb28c...008e, an account with no code, and mint and redeem are not paused. AegisConfig.setTrustedSigner (lines 75-78, onlyOwner) replaces the signer; its owner is the Safe 0x4fe7...03c8 (threshold 3), which is also this contract's default admin and can point it at another config with setAegisConfigAddress (line 545). Pending redeem requests are approved, rejected or withdrawn without a signature, so they are not stranded.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify (OrderLib.sol lines 59-73) has none.
- Ruled out: a direct path without the signer: mint and requestRedeem have no other body, and no function lets a user mint or open a redeem request without a signed order (mintForCrossChain, lines 422-430, is for the cross-chain operator only).
- Ruled out: a closed path: mintPaused and redeemPaused are false at the block, and the signer is set.
- Ruled out: the replay of depositIncome 0x8a8eddc3666bb885c4489d17113e566cd0de30d17d628641fede4a108f67c905 fails under the change alone on its sender's gas limit; that is the separate sender-gas-limits row and is not folded in here. Its signer-code run is not cited, since its calls were not read.
- Ruled out: six other addresses run this code; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
