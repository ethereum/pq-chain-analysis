---
id: relayervault-6e89f02f-rotate-signer-before-migrating
format: 2
title: Relayer vault stops paying out if its signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the payout signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  name: RelayerVault
  code: verified
  code_url: https://etherscan.io/address/0x6e89f02fe0612baca35a1db9b6fb0f4741a05937#code
  copies: 2
  family: 0328e7e2fa092e96b9ba692334236ca0
  upgradeable: 'no'
  admin: '0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94'
value:
  usd: 56
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the payout signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  file: src/RelayerVault/RelayerVault.sol
  line: 106
  has: require(ECDSA.recover(digest, signature) == signer, "invalid signature");
  says: requestFunds recovers the payout signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: onlyrelayer
  source: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  file: src/RelayerVault/RelayerVault.sol
  line: 37
  has: require(isRelayer[msg.sender], "not relayer");
  says: only whitelisted relayers can request funds
  for:
  - what
- id: setsigner
  source: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  file: src/RelayerVault/RelayerVault.sol
  lines:
  - 72
  - 74
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sweep
  source: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  file: src/RelayerVault/RelayerVault.sol
  lines:
  - 139
  - 141
  has: function sweep(address token, address to, uint256 amount)
  says: the owner can sweep any ETH or token to any address without a signature
  for:
  - what
  - whose
- id: owner
  call: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  fn: owner()(address)
  is: '0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94'
  says: the owner that can call setSigner and sweep
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-live
  nonce: '0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94'
  min: 122
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: signer
  call: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  fn: signer()(address)
  is: '0xaa64fa67856f2c89d6456595bc21418237f78024'
  says: the stored payout signer at the block
  for:
  - what
- id: signer-code
  code: '0xaa64fa67856f2c89d6456595bc21418237f78024'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: paused
  call: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - notes
- id: relayer
  call: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  fn: isRelayer(address)(bool)
  args:
  - '0x772350b5b3f0f71f07b4dce8a1a7c7b72a89c394'
  is: 'true'
  says: the relayer of the example payout is still whitelisted
  for:
  - notes
- id: payout-tx
  tx: '0x5d524feaa8319523ca1d59b7f559e9a84474a9d74f21658cdfbc543ee03af75e'
  to: '0x6e89f02fe0612baca35a1db9b6fb0f4741a05937'
  ok: true
  says: a relayer's signed payout succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6e89f02f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RelayerVault pays whitelisted relayers only on an ECDSA payout signed by one stored signer; the
    owner (122 txs) replaces it with setSigner and can sweep funds without a signature. PQ-17 migration notice,
    INFORMATIONAL (re-rated from LOW); funds the operator''s. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requestFunds requires ECDSA.recover == stored signer (RelayerVault.sol:106); setSigner (72-76) and sweep are onlyOwner; owner live (nonce 122), signer an EOA, not paused"
  claims: "5cf82af8d66dc938a74e78746f1b24297a34008c78c09bf019d1611dbfa5a33a"
related: []
---

## What happens

This vault pays whitelisted relayers when one stored signer key signs the payout with ECDSA. If that signer's account moves to real code, payouts stop; an EIP-7702 delegation keeps working. The owner can set a new signer, and can sweep the funds without a signature.

## Evidence

- [requestFunds](https://etherscan.io/address/0x6e89f02fe0612baca35a1db9b6fb0f4741a05937#code) recovers the signature with ECDSA and requires it to be the stored signer.
- [setSigner](https://etherscan.io/address/0x6e89f02fe0612baca35a1db9b6fb0f4741a05937#code) lets the owner replace the signer at any time.

## Reviewer notes

### Mechanism

requestFunds (lines 85-119) is callable only by an address with isRelayer set (line 93, modifier at line 37), when not paused. It builds an EIP-712 Payout digest of payoutId, the caller, token, amount and deadline, and requires ECDSA.recover(digest, signature) == signer (line 106), then pays the caller in ETH or the token. signer is a storage slot set in the constructor and by setSigner (lines 72-76, onlyOwner). At the block the owner is the EOA 0x78a6...5e94 (nonce 122, no pending owner), the signer is 0xaa64...8024 (no code, nonce 0, never sent a transaction, so presumed live), and the vault is not paused. The owner can also sweep any ETH or token to any address (lines 139-156) without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: requestFunds calls only ECDSA.recover and compares with signer (line 106).
- Ruled out: a rated finding for vouchers others relied on: each payout signature carries a deadline (line 100), and the owner can pay a relayer directly with sweep (lines 139-156) or set a new signer, so a relayer is not left with a voucher nothing else can honour.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with a staticcall forwarding all gas, and no replay of this code fails under the change (the dossier lists none).
- Ruled out: a closed path: the vault is not paused, the signer is set, and relayer 0x772350b5b3f0f71f07b4dce8a1a7c7b72a89c394, which made a successful payout in transaction 0x5d524feaa8319523ca1d59b7f559e9a84474a9d74f21658cdfbc543ee03af75e, is still a relayer.
- Ruled out: the other address running this code is a separate copy with its own owner and signer; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
