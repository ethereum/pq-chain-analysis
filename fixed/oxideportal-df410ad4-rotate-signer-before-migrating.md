---
id: oxideportal-df410ad4-rotate-signer-before-migrating
format: 2
title: Frozen portal's payouts stop if its TEE keys' accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a TEE key's account takes real code; an enclave of an approved image can register
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  name: OxidePortal
  code: verified
  code_url: https://etherscan.io/address/0xdf410ad448a0f7165181fbdb32f8896f4a0d9449#code
  copies: 1
value:
  usd: 12983
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have another registered TEE key re-sign any payouts a migrating key signed, and register new keys from an
  approved enclave first.
evidence_level: source
checks:
- id: rec
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 633
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: a withdrawal's TEE signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 634
  has: _assertTeeActive(signer);
  says: the recovered signer must be an active TEE
  for:
  - evidence-1
  - what
- id: assert
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 596
  has: require($teeBindings[_tee].pcr0Hash != bytes32(0), Errors.OxidePortal__UnregisteredTEE());
  says: an active TEE is one with a stored binding
  for:
  - evidence-1
  - justification
  - what
- id: wd
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 254
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: withdraw needs a TEE signature
  for:
  - what
- id: rf1
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 362
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refundFrozenNotes recovers a TEE signature
  for:
  - what
- id: rf2
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 408
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refundFrozenDeposit recovers a TEE signature
  for:
  - what
- id: rf3
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 460
  has: _validateUnprocessedDepositRefundTeeSignature(publicInputs, _args.teeSignature);
  says: refundUnprocessedDeposit needs a TEE signature
  for:
  - what
- id: tips
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 536
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: prover tip claims need the withdrawal's TEE signature
  for:
  - what
- id: reg
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  lines:
  - 165
  - 179
  has: (, key, index) = TEERegistrationLib.registerTee(
  says: registerTee, open to any caller, registers a TEE key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: regpcr
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/lib/TEERegistrationLib.sol
  line: 139
  has: require(_approvedPcr0[pcr0Hash], Errors.TEERegistration__UnapprovedTEEPcr0(pcr0Hash));
  says: the attested enclave image must be approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: record
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/lib/TEERegistrationLib.sol
  line: 171
  has: '_bindings[_tee] = TEEBinding({pcr0Hash: _pcr0Hash, keys: _keys});'
  says: registration stores the new key's binding
  for:
  - action
  - evidence-2
- id: approve
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 130
  has: function approveTeePcr0(bytes32 _pcr0Hash) external override(IOxidePortal) onlyOwner {
  says: only the owner approves enclave images
  for:
  - action
  - evidence-2
- id: dep
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  line: 220
  has: UNDERLYING.safeTransferFrom(msg.sender, address(this), _amount);
  says: the portal's tokens come from users' deposits
  for:
  - whose
- id: digest
  source: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  file: src/core/OxidePortal.sol
  lines:
  - 630
  - 632
  has: abi.encodePacked(OxideConstants.TEE_SIG_DOMAIN_WITHDRAWAL_FINALIZED, _archiveRoot, _withdrawalId, _messageHash)
  says: the signed digest names no signer, so any registered key can sign the same payout
  for:
  - action
  - what
- id: owner
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address
  for:
  - action
  - evidence-2
- id: approved
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: $approvedTeePcr0(bytes32)(bool)
  args:
  - '0x9c846102f8ac909695f7176cec0f60380ac770286bb9eec459d6152f6e676988'
  is: true
  says: the image both keys attest, 0x9c846102...6988, stays approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: binding
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  data: '0x20739510000000000000000000000000dfd008642f54acd44a2a03438a86a25f55c4d3bc'
  is: '0x9c846102f8ac909695f7176cec0f60380ac770286bb9eec459d6152f6e6769885b189ee1d3a44a3eb1a8a037a16c64e1674eb27f0261b59670174f3c6f7eaf634c5992f896254af9f735e89cf04aa1d032e97aa885dd9cd3ecef317dbed30b611a9bc5d5d78e098d729e40d75f6819c79813d1b18d028e1df4d3c61df87791f492995e434c3405c98e0b8f6f300915365b984cb450f0730cf4cdbfc858d4a6ce'
  says: key 0xdfd00864...d3bc has a binding with that image
  for:
  - evidence-1
- id: k1
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: isTeeActive(address)(bool)
  args:
  - '0xdfd008642f54acd44a2a03438a86a25f55c4d3bc'
  is: true
  says: key 0xdfd00864...d3bc is an active TEE
  for:
  - evidence-1
  - what
- id: k2
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: isTeeActive(address)(bool)
  args:
  - '0xefc45b71e9432a6149a7d52f11a125a19e3a11dc'
  is: true
  says: key 0xefc45b71...11dc is an active TEE
  for:
  - what
- id: k1code
  code: '0xdfd008642f54acd44a2a03438a86a25f55c4d3bc'
  is: empty
  says: the first key's account has no code
  for:
  - what
- id: k2code
  code: '0xefc45b71e9432a6149a7d52f11a125a19e3a11dc'
  is: empty
  says: the second key's account has no code
  for:
  - what
- id: k1nonce
  nonce: '0xdfd008642f54acd44a2a03438a86a25f55c4d3bc'
  is: 0
  says: the first key has nonce 0
  for:
  - notes
- id: k2nonce
  nonce: '0xefc45b71e9432a6149a7d52f11a125a19e3a11dc'
  is: 0
  says: the second key has nonce 0
  for:
  - notes
- id: added
  logs: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  topic: '0xe61ba07bd40d42f0e9f2baead279a2b153491c3f838d0da350df657b7c2fe46b'
  from: 26051097
  to: 26053096
  count: 2
  says: two TEEAdded registrations follow deployment (blocks 26,051,439 and 26,051,448)
  for:
  - what
- id: deployed
  code: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  at: 26051096
  is: empty
  says: the portal had no code before block 26,051,097
  for:
  - what
- id: frozen
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: $frozen()(bool)
  is: true
  says: the portal is frozen at the block
  for:
  - what
- id: frozennow
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: $frozen()(bool)
  at: 26538999
  is: true
  says: and still frozen at block 26,538,999
  for:
  - what
- id: refund
  logs: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  topic: '0x0ef2e2e9f18042ca214d1bee833209f28326ffa8f4a6b0dc92172caf71bc5433'
  from: 26533000
  to: 26534999
  count: 1
  says: a WithdrawalOrRefund event at block 26,534,911, after the freeze
  for:
  - what
- id: und
  call: '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  fn: UNDERLYING()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the portal's token is 0x6b175474...1d0f
  for:
  - what
- id: sym
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: symbol()(string)
  is: DAI
  says: that token's symbol is DAI
  for:
  - what
- id: bal
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf410ad448a0f7165181fbdb32f8896f4a0d9449'
  is: '12988842417444291074664'
  says: the portal holds 12,988.84 DAI
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df410ad4, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: a sender-gas-limits row for this address is missing. Relayer withdrawals (from
    0x58738fca...9876 and 0xd05d6cf1...1baf1b via 0xe883686d...9e19) left 567 to 1,058 gas spare by eth_call bisect,
    for example 0xa23e5f0d...3fcb, which needs 198,620 of its 199,187 limit. That is less than the 3,100 EIP-8151
    adds to recover a cold TEE signer. Add a PQ-18 sender-gas-limits row on 0xdf410ad4...9449, like oxideportal-cb99c58f,
    and state that no withdrawal has run since the freeze at block'
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (OxidePortal copy holding most of the family''s value). Payouts need one
    ECDSA signature from a registered TEE key; exactly two keys (no code), either can re-sign; anyone can register
    from the approved image (owner zero). Frozen since 26,275,686; 320 refunds since, last 26,534,911; 12,988.84
    DAI (users). INFORMATIONAL PQ-17, liveness. Refuter agreed with the card and objected only that a gas row was
    missing: tight relayed withdrawals were sent to relayer 0xe883...9e19, which is added as its own sender-gas-limits
    row (AUTHOR.md 215).'
related: []
---

## What happens

This frozen portal pays withdrawals, refunds and prover tips only on a registered TEE key's ECDSA signature; it holds 12,988.84 DAI. Two keys are registered, one signature suffices; a key that takes real code stops counting and its signed payouts need re-signing. A 7702 delegation keeps working.

## Evidence

- [OxidePortal](https://etherscan.io/address/0xdf410ad448a0f7165181fbdb32f8896f4a0d9449#code) recovers each payout's TEE signature with ECDSA and requires the signer to have a registered binding.
- [registerTee](https://etherscan.io/address/0xdf410ad448a0f7165181fbdb32f8896f4a0d9449#code) adds a key from an attestation of an approved image; images are approved by the owner, which is the zero address.

## Reviewer notes

### Mechanism

Same verified source as the filed card's address 0xd7ae00b9...260f (OxidePortal.sol and TEERegistrationLib.sol identical). withdraw (232-269) and claimProverTips (via _consumeWithdrawProverClaim, 517-539) call _validateWithdrawalTeeSignature (624-635), which recovers the signer with OpenZeppelin ECDSA.recover and requires $teeBindings[signer].pcr0Hash to be set (_assertTeeActive, 595-597). refundFrozenNotes (362-363), refundFrozenDeposit (408-409) and refundUnprocessedDeposit (460, 485-493) do the same with their own domains. Here: deployed at block 26,051,097; ownership renounced to zero at block 26,051,417; two TEEAdded, for 0xdfd00864...d3bc (block 26,051,439) and 0xefc45b71...11dc (block 26,051,448), both bound to approved image 0x9c846102...6988, no code, nonce 0; a scan of every 2,000-block range from deployment to block 26,538,999 found no other TEEAdded. Frozen at block 26,275,686 (checkpoint 118,925) and still frozen at 26,538,999; no function clears the freeze. Refunds keep running: last WithdrawalOrRefund found at block 26,534,911 (a frozen-notes refund). Keys enter only through registerTee (165-180): anyone may submit a fresh AWS Nitro attestation of an approved image; approveTeePcr0 is onlyOwner and the owner is zero. The family's replay 0x17cbe1b0...2615 (sent to 0x5ece3b4e...5c1c; the study places its recovery of 0xdfd00864...d3bc in this code) passes under EIP-8151 and fails with code at the signer; it is not in this row's dossier, so not cited.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a TEE key with code: none; every path uses ECDSA.recover then the binding check (lines 362, 408, 491, 633).
- Ruled out: A path closed for good: the portal is frozen, but withdrawals up to the freeze and the three refund paths stay open and need TEE signatures; a refund was paid at block 26,534,911.
- Ruled out: A payout without a TEE signature: withdraw, the refunds and claimProverTips all check one; the owner is the zero address and the contract has no owner sweep.
- Ruled out: A fixed gas amount or a tight sender limit: ECDSA.recover calls the precompile with all remaining gas, and the study's replay reaching this code passes under EIP-8151.
- Ruled out: A signature others already relied on: either registered key can sign the same payout, since the digest names no key; payouts signed by a migrated key need re-signing by the other.
- Ruled out: The filed card oxideportal-d7ae00b9 (the other address with this code): same mechanism; this address differs in its keys (two, not three), its token (DAI, not sUSDS) and what it holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
