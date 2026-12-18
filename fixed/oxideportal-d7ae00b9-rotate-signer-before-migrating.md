---
id: oxideportal-d7ae00b9-rotate-signer-before-migrating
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
  address: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  name: OxidePortal
  code: verified
  code_url: https://etherscan.io/address/0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f#code
  copies: 2
  family: 72ed69165be309c5f0c5c961f4107147
value:
  usd: 1007
  whose: users
  basis: held
activity:
  txs_90d: 96
impact: liveness
action: Have another registered TEE key re-sign any payouts a migrating key signed, and register new keys from an
  approved enclave first.
evidence_level: source
checks:
- id: rec
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 633
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: a withdrawal's TEE signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 634
  has: _assertTeeActive(signer);
  says: the recovered signer must be an active TEE
  for:
  - evidence-1
  - what
- id: assert
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 596
  has: require($teeBindings[_tee].pcr0Hash != bytes32(0), Errors.OxidePortal__UnregisteredTEE());
  says: an active TEE is one with a stored binding
  for:
  - evidence-1
  - justification
  - what
- id: wd
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 254
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: withdraw needs a TEE signature
  for:
  - what
- id: rf1
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 362
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refundFrozenNotes recovers a TEE signature
  for:
  - what
- id: rf2
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 408
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refundFrozenDeposit recovers a TEE signature
  for:
  - what
- id: rf3
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 460
  has: _validateUnprocessedDepositRefundTeeSignature(publicInputs, _args.teeSignature);
  says: refundUnprocessedDeposit needs a TEE signature
  for:
  - what
- id: tips
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 536
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: prover tip claims need the withdrawal's TEE signature
  for:
  - what
- id: reg
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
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
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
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
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/lib/TEERegistrationLib.sol
  line: 171
  has: '_bindings[_tee] = TEEBinding({pcr0Hash: _pcr0Hash, keys: _keys});'
  says: registration stores the new key's binding
  for:
  - action
  - evidence-2
- id: approve
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 130
  has: function approveTeePcr0(bytes32 _pcr0Hash) external override(IOxidePortal) onlyOwner {
  says: only the owner approves enclave images
  for:
  - action
  - evidence-2
- id: owner
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address
  for:
  - action
  - evidence-2
- id: approved
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: $approvedTeePcr0(bytes32)(bool)
  args:
  - '0xbfdd552587f517a9f18ef6ed588e3bd57a21ac2070fda39ac4612558df3e72c8'
  is: true
  says: the image of the key seen stays approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: binding
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  data: '0x2073951000000000000000000000000005406f53174ec1bfe5c94af253cdd62a4adf2f29'
  is: '0xbfdd552587f517a9f18ef6ed588e3bd57a21ac2070fda39ac4612558df3e72c83d9be7477cb8405c68389b96ed1a882fd48e531f00c2b82c3a12c4bbd2b1cb860c74a175a8a7077eccb887978de7d289d0a9576c0138e9b8ce3e6b79529215d39d16a10286a2bc28ce474529d6277578c6a61059dffea4554f5326de35fc0c930227163cdd81974d87fecfa76272f40f3e5ec3d63166766d963c98808d9c12f5'
  says: the key seen, 0x05406f53...2f29, has a binding with that image
  for:
  - evidence-1
- id: active
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: isTeeActive(address)(bool)
  args:
  - '0x05406f53174ec1bfe5c94af253cdd62a4adf2f29'
  is: true
  says: the key seen is an active TEE
  for:
  - evidence-1
  - what
- id: skcode
  code: '0x05406f53174ec1bfe5c94af253cdd62a4adf2f29'
  is: empty
  says: that TEE key's account has no code
  for:
  - notes
- id: sknonce
  nonce: '0x05406f53174ec1bfe5c94af253cdd62a4adf2f29'
  is: 0
  says: that TEE key has nonce 0
  for:
  - notes
- id: frozen
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: $frozen()(bool)
  is: true
  says: the portal is frozen at the block
  for:
  - what
- id: frozennow
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: $frozen()(bool)
  is: true
  at: 26538999
  says: and still frozen at block 26,538,999
  for:
  - what
- id: dep
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 220
  has: UNDERLYING.safeTransferFrom(msg.sender, address(this), _amount);
  says: the portal's tokens come from users' deposits
  for:
  - whose
- id: bal
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  is: '901950825026466602840'
  says: the portal holds 901.95 sUSDS
  for:
  - what
  - whose
- id: digest
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  lines:
  - 630
  - 632
  has: abi.encodePacked(OxideConstants.TEE_SIG_DOMAIN_WITHDRAWAL_FINALIZED, _archiveRoot, _withdrawalId, _messageHash)
  says: the signed digest names no signer, so any registered key can sign the same payout
  for:
  - what
- id: k1
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: isTeeActive(address)(bool)
  args:
  - '0x367ed02480809f5020234181b61d9069a08974dd'
  is: true
  says: a second TEE key is registered
  for:
  - what
- id: k2
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: isTeeActive(address)(bool)
  args:
  - '0x5f03984126adfdb72b2823b553988ccebe1f781e'
  is: true
  says: a third TEE key is registered
  for:
  - what
- id: k1code
  code: '0x367ed02480809f5020234181b61d9069a08974dd'
  is: empty
  says: the second key's account has no code
  for:
  - what
- id: k2code
  code: '0x5f03984126adfdb72b2823b553988ccebe1f781e'
  is: empty
  says: the third key's account has no code
  for:
  - what
- id: added3
  logs: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  topic: '0xe61ba07bd40d42f0e9f2baead279a2b153491c3f838d0da350df657b7c2fe46b'
  from: 26176000
  to: 26177999
  count: 2
  says: two of the three TEEAdded registrations (0x5f03…781e, 0x0540…2f29)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d7ae00b9, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: three TEE keys are registered and permanently bound (0x367ed024…74dd, 0x5f039841…781e,
    0x05406f53…2f29), each enough alone, and the migrated key never counts again. Replace with: ''Three TEE keys
    are registered, and a signature from any one is enough. A key whose account takes real code stops counting for
    good, and payouts it already signed must be signed again by another registered key or a new one, which an enclave
    of the approved image can register; an EIP-7702 delegation keeps working (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OxidePortal (2 addresses): withdrawals, refunds and prover tips pay only on an ECDSA signature
    from a registered TEE key; three keys registered, none with code; the digest names no signer, so another key
    can re-sign (PQ-17, not PQ-15); anyone can register a key from an approved image though the owner is zero. Frozen
    since 26,275,688, payouts still open; 901.95 sUSDS (users). LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected
    that what-2 understated the three keys and the re-signing; the reader applied the fix with the refuter''s checks
    and resubmitted ACCEPTED. Copy 0xdf41...9449 added as a row.'
related: []
---

## What happens

This frozen portal pays withdrawals, refunds and prover tips only on a registered TEE key's ECDSA signature; it holds 901.95 sUSDS. Three keys are registered, one signature suffices; a key that takes real code stops counting and its signed payouts need re-signing. A 7702 delegation keeps working.

## Evidence

- [OxidePortal](https://etherscan.io/address/0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f#code) recovers each payout's TEE signature with ECDSA and requires the signer to have a registered binding.
- [registerTee](https://etherscan.io/address/0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f#code) adds a key from an attestation of an approved image; images are approved by the owner, which is the zero address.

## Reviewer notes

### Mechanism

withdraw (OxidePortal.sol 232-269) and claimProverTips (via _consumeWithdrawProverClaim, 517-539) call _validateWithdrawalTeeSignature (624-635), which hashes the request with sha256, recovers the signer with OpenZeppelin ECDSA.recover and requires $teeBindings[signer].pcr0Hash to be set (_assertTeeActive, 595-597). refundFrozenNotes (362-363), refundFrozenDeposit (408-409) and refundUnprocessedDeposit (460, 485-493) do the same with their own domains. The portal is frozen at blocks 26,438,999 and 26,538,999 (deposits refused; withdrawals only up to the freeze checkpoint 118,925; the refund paths open only while frozen), and no function clears the freeze. Keys enter only through registerTee (165-180, TEERegistrationLib 129-184): anyone may submit a fresh (one hour) AWS Nitro attestation binding a secp256k1 key whose image hash (PCR0) is approved; bindings are never removed. approveTeePcr0 is onlyOwner, and owner() is the zero address, so only images already approved (such as 0xbfdd5525...72c8, the image of the key seen) can add keys. The key seen in the study's window, 0x05406f53174ec1bfe5c94af253cdd62a4adf2f29 (no code, nonce 0), holds a binding. The family's replay (0x17cbe1b0...2615) ran on the copy 0xdf410ad448a0f7165181fbdb32f8896f4a0d9449, not this address, so it is not cited.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 route for a TEE key with code: none; every path uses ECDSA.recover then the binding check (lines 362, 408, 491, 633).
- Ruled out: A path closed for good: the portal is frozen, but withdrawals up to the freeze and the three refund paths stay open and need TEE signatures.
- Ruled out: A payout without a TEE signature: withdraw, the refunds and claimProverTips all check one; the owner is the zero address and the contract has no owner sweep.
- Ruled out: A fixed gas amount: ECDSA.recover calls the precompile with all remaining gas; the sender-gas-limits card on copy 0xcb99c58f... is a separate root issue, not re-read here.
- Ruled out: The other address with this code, 0xdf410ad448a0f7165181fbdb32f8896f4a0d9449, holds most of the family's value and is its own row. Filed format-2 cards oxideportal-2ebfee28 and -4a29c4b0 describe other OxidePortal code with an external TEE registry; this code registers keys itself.
- Ruled out: A signature others already relied on: any registered TEE key can sign the same payout, since the digest names no key; payouts signed by a migrated key need re-signing by another.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
