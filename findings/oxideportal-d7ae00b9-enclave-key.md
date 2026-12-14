---
id: oxideportal-d7ae00b9-enclave-key
format: 2
title: Frozen Oxide portal pays out on an enclave's ECDSA key beside a BN254 proof
status: confirmed
severity: MEDIUM
justification: A forged enclave key and a forged BN254 refund proof pay out users' sUSDS; neither check can change, so users must exit.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f"
  name: "OxidePortal"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1009
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the enclave co-sign every depositor's refund now, so the frozen portal holds nothing a forged key and proof can take.
evidence_level: source
checks:
- id: rec
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 633
  has: address signer = ECDSA.recover(finalDigest, _teeSignature);
  says: a withdrawal's TEE signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: act
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 634
  has: _assertTeeActive(signer);
  says: the recovered signer must be an active TEE
  for:
  - what
  - evidence-1
- id: assert
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 596
  has: require($teeBindings[_tee].pcr0Hash != bytes32(0), Errors.OxidePortal__UnregisteredTEE());
  says: an active TEE is one with a stored binding
  for:
  - what
  - evidence-1
- id: wd
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 254
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: withdraw needs a TEE signature
  for:
  - what
  - evidence-2
- id: rf1
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 362
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refundFrozenNotes recovers a TEE signature
  for:
  - what
  - evidence-2
  - action
- id: rf2
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 408
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: refundFrozenDeposit recovers a TEE signature
  for:
  - what
  - evidence-2
  - action
- id: rf3
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 460
  has: _validateUnprocessedDepositRefundTeeSignature(publicInputs, _args.teeSignature);
  says: refundUnprocessedDeposit needs a TEE signature
  for:
  - what
  - evidence-2
  - action
- id: tips
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 536
  has: _validateWithdrawalTeeSignature(archiveRoot, _args.withdrawalId, messageHash, _args.teeSignature);
  says: prover tip claims need the withdrawal's TEE signature
  for:
  - notes
- id: reg
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  lines:
  - 165
  - 179
  has: (, key, index) = TEERegistrationLib.registerTee(
  says: registerTee, open to any caller, registers a TEE key
  for:
  - evidence-3
  - notes
- id: regpcr
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/lib/TEERegistrationLib.sol
  line: 139
  has: require(_approvedPcr0[pcr0Hash], Errors.TEERegistration__UnapprovedTEEPcr0(pcr0Hash));
  says: the attested enclave image must be approved
  for:
  - evidence-3
  - notes
- id: record
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/lib/TEERegistrationLib.sol
  line: 171
  has: '_bindings[_tee] = TEEBinding({pcr0Hash: _pcr0Hash, keys: _keys});'
  says: registration stores the new key's binding
  for:
  - notes
- id: approve
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 130
  has: function approveTeePcr0(bytes32 _pcr0Hash) external override(IOxidePortal) onlyOwner {
  says: only the owner approves enclave images
  for:
  - evidence-3
  - justification
- id: owner
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address
  for:
  - evidence-3
  - justification
- id: binding
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  data: '0x2073951000000000000000000000000005406f53174ec1bfe5c94af253cdd62a4adf2f29'
  is: '0xbfdd552587f517a9f18ef6ed588e3bd57a21ac2070fda39ac4612558df3e72c83d9be7477cb8405c68389b96ed1a882fd48e531f00c2b82c3a12c4bbd2b1cb860c74a175a8a7077eccb887978de7d289d0a9576c0138e9b8ce3e6b79529215d39d16a10286a2bc28ce474529d6277578c6a61059dffea4554f5326de35fc0c930227163cdd81974d87fecfa76272f40f3e5ec3d63166766d963c98808d9c12f5'
  says: the key seen, 0x05406f53...2f29, has a binding with that image
  for:
  - what
  - notes
- id: frozen
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: $frozen()(bool)
  is: true
  says: the portal is frozen at the block
  for:
  - what
  - notes
- id: dep
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 220
  has: UNDERLYING.safeTransferFrom(msg.sender, address(this), _amount);
  says: the portal's tokens come from users' deposits
  for:
  - whose
  - evidence-2
- id: bal
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  is: '901950825026466602840'
  says: the portal holds 901.95 sUSDS
  for:
  - what
  - evidence-2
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
  - notes
- id: k1
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: isTeeActive(address)(bool)
  args:
  - '0x367ed02480809f5020234181b61d9069a08974dd'
  is: true
  says: a second TEE key is registered
  for:
  - what
  - notes
- id: k2
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: isTeeActive(address)(bool)
  args:
  - '0x5f03984126adfdb72b2823b553988ccebe1f781e'
  is: true
  says: a third TEE key is registered
  for:
  - what
  - notes
- id: noupgrade-src
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 28
  has: contract OxidePortal is Caps, Ownable, ReentrancyGuardTransient, IOxidePortal {
  says: the portal inherits no upgrade mechanism
  for:
  - upgradeable
  - evidence-3
  - justification
- id: noupgrade
  selector: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - evidence-3
- id: noupgrade2
  selector: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: upgradeTo(address)
  absent: true
  says: nor upgradeTo
  for:
  - upgradeable
  - evidence-3
- id: outbox
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 256
  has: OUTBOX.consume(message, Epoch.wrap(_args.epochNumber), _args.numCheckpointsInEpoch, _args.leafIndex, _args.path);
  says: a withdrawal also consumes a rollup message from a proven epoch, so the enclave signature alone does not pay it
  for:
  - what
  - evidence-2
- id: proven
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 251
  has: require(_args.checkpointNumber <= ROLLUP.getProvenCheckpointNumber(), Errors.OxidePortal__UnprovenCheckpoint());
  says: a withdrawal's checkpoint must be proven on the rollup
  for:
  - notes
- id: rp1
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 366
  has: FROZEN_NOTES_REFUND_VERIFIER.verify(_args.proof, publicInputs),
  says: refundFrozenNotes also needs a proof its verifier accepts
  for:
  - what
  - evidence-2
  - justification
- id: rp2
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 412
  has: FROZEN_DEPOSIT_REFUND_VERIFIER.verify(_args.proof, publicInputs),
  says: refundFrozenDeposit also needs a proof its verifier accepts
  for:
  - what
  - evidence-2
  - justification
- id: rp3
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  line: 456
  has: UNPROCESSED_DEPOSIT_REFUND_VERIFIER.verify(_args.proof, publicInputs),
  says: refundUnprocessedDeposit also needs a proof its verifier accepts
  for:
  - what
  - evidence-2
  - justification
- id: vimm
  source: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  file: src/core/OxidePortal.sol
  lines:
  - 40
  - 42
  has: IVerifier public immutable UNPROCESSED_DEPOSIT_REFUND_VERIFIER;
  says: the three refund verifiers are immutables of the portal
  for:
  - evidence-3
  - justification
- id: v1
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: FROZEN_NOTES_REFUND_VERIFIER()(address)
  is: '0xd24a49321878ab82e46992ab853a11903882abf2'
  says: the frozen-notes refund verifier
  for:
  - what
  - evidence-2
- id: v2
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: FROZEN_DEPOSIT_REFUND_VERIFIER()(address)
  is: '0x2e0c30821b9fccf1cdb47f4e3a3a993593344522'
  says: the frozen-deposit refund verifier
  for:
  - what
  - evidence-2
- id: v3
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: UNPROCESSED_DEPOSIT_REFUND_VERIFIER()(address)
  is: '0x8accba3958cef8e30b255c70a4c16cd2d14fb787'
  says: the unprocessed-deposit refund verifier
  for:
  - what
  - evidence-2
- id: bn1
  bytecode: '0xd24a49321878ab82e46992ab853a11903882abf2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the frozen-notes refund verifier embeds the BN254 base field modulus, so its proof is a BN254 SNARK
  for:
  - what
  - evidence-2
  - justification
- id: bn2
  bytecode: '0x2e0c30821b9fccf1cdb47f4e3a3a993593344522'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the frozen-deposit refund verifier embeds the BN254 base field modulus
  for:
  - what
  - evidence-2
  - justification
- id: bn3
  bytecode: '0x8accba3958cef8e30b255c70a4c16cd2d14fb787'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the unprocessed-deposit refund verifier embeds the BN254 base field modulus
  for:
  - what
  - evidence-2
  - justification
- id: rollup
  call: '0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f'
  fn: ROLLUP()(address)
  is: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  says: the portal reads proven checkpoints from this rollup
  for:
  - notes
- id: epoch-verifier
  call: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  fn: getEpochProofVerifier()(address)
  is: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  says: the rollup checks its epoch proofs with this verifier
  for:
  - notes
- id: epoch-bn254
  bytecode: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  has: 30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001
  says: the epoch proof verifier embeds the BN254 scalar field modulus
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks rec, wd, rf1-rf3, digest, k1-k2 settle that ECDSA enclave signatures gate payouts; owner zero-address and absent upgrade selectors settle that the check cannot change"
  claims: "8d10bc68af79cf22be855b2a19d251bcb1439c83b838c2f461a6d116883209a5"
- who: "skylenet:T-01a26434-a006-72e5-a497-9f8b01cb5e7d, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: outbox (256) and rp1-rp3 (366, 412, 456) show each payout needs a second factor; bn1-bn3 and epoch-bn254 show it is BN254; owner zero, no upgrade and vimm show neither check changes"
  claims: "2cc67e780a7085a92b4f393b9589819eb590a15689fceb76fe0be245d83886be"
related: []
---

## What happens

This frozen portal holds users' sUSDS. Each refund needs an ECDSA signature from a registered enclave key and a BN254 proof, and a withdrawal the key and a proven rollup message. One forged key pays nothing alone, but a quantum attacker who also forges a refund proof can take what the portal holds.

## Evidence

- [_validateWithdrawalTeeSignature](https://etherscan.io/address/0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f#code) recovers the signature with ECDSA and accepts any registered enclave key.
- [Each refund](https://etherscan.io/address/0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f#code) also needs a proof from a [BN254 verifier](https://etherscan.io/address/0x2e0c30821b9fccf1cdb47f4e3a3a993593344522#code), and withdraw a proven rollup message; it holds 901.95 sUSDS users deposited.
- The [owner](https://etherscan.io/address/0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f#readContract) is the zero address, the portal has no upgrade, and its refund verifiers are fixed, so neither check can change.

## Reviewer notes

### Mechanism

The enclave key is one of two factors on every payout. withdraw (232-269) requires a proven checkpoint (251), a registered enclave's ECDSA signature through _validateWithdrawalTeeSignature (624-635; the digest names no signer, so any of three keys), then OUTBOX.consume of the L2-to-L1 message for a proven epoch (256). refundFrozenNotes, refundFrozenDeposit and refundUnprocessedDeposit recover an enclave signature (362, 408, 460) and each also requires its refund verifier to accept a proof (366, 412, 456). The three refund verifiers are immutables (40-42) and each embeds the BN254 base field modulus, so a quantum computer forges their proofs with any amount, executor and fresh nullifier; with one derived enclave key that drains the portal through the refunds, which are open while it is frozen, one transaction cap at a time. The rollup's epoch verifier (ROLLUP 0x91ff8bbd, getEpochProofVerifier 0x098f47c0) is BN254 too; the refunds alone settle the rating, so that path was not followed further. registerTee admits keys of an approved image; approveTeePcr0 is onlyOwner, and the owner is zero.

Rating (exposure rubric): step 1, a CRQC holder who forges an enclave key and a refund proof takes the users' sUSDS; step 2, nothing can change either check (owner zero, no upgrade, verifiers immutable), so the fix is the users leaving: each refund needs the enclave operator's co-signature and the depositor's own proof; step 3, MEDIUM, a fix where several parties act. Not LOW: the second factor falls to the same attacker. Not CRITICAL: the users can all still exit.

### Checks

- eth_getCode at block 26,600,000: 23,147 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- the verified source inherits no upgrade mechanism and the code has neither upgrade selector, so upgradeable is no
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xd7ae00b91ba0b8e0240b22cd75fe447d177c260f: verified, name OxidePortal
- value at block 26,600,000: 0.00 ETH + 1 priced token = $1,009
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Refund verifiers 0xd24a4932, 0x2e0c3082 and 0x8accba39 read at block 26,600,000; each also embeds the BN254 scalar field modulus.
- The enclave attestation is itself a pre-quantum certificate chain; it only admits keys and is not rated here.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings.
- 2026-12-11: corrected (task #1803, after #1694): one enclave key alone pays nothing; withdraw also consumes the rollup outbox and each refund needs a BN254 proof. MEDIUM kept, decided again at step 2: every depositor refunds with the enclave's co-signature, not the enclave alone (the old reason).
