---
id: kuhubfee-9a7647d4-rotate-signer-before-migrating
format: 2
title: KuhubFee stops approving swaps if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the admin can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  name: KuhubFee
  code: verified
  code_url: https://etherscan.io/address/0x9a7647d4e078ad53956de5ef9e89b597d51e39a2#code
  copies: 4
  family: bbbe3f36b3837a7738747ac104a461e2
  admin: '0x43b0b400b0fae2b75b7e12b57dca557e09ad19fa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: src/KuhubFee.sol
  line: 15
  has: contract KuhubFee is KuhubCommon {
  says: the verified contract is KuhubFee
  for:
  - notes
- id: caller
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: src/KuhubFee.sol
  lines:
  - 172
  - 175
  has: onlyRole(SIGNER_OPERATOR_ROLE)
  says: checkIsSigner may be called only by a holder of the signer-operator role, and not while paused
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: src/KuhubFee.sol
  line: 186
  has: address recoveredSigner = ethSignedMessageHash.recover(_signature);
  says: checkIsSigner recovers the signer of the hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: src/KuhubFee.sol
  lines:
  - 189
  - 191
  has: if (recoveredSigner != signer) {
  says: the recovered address must be the stored signer, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: src/KuhubFee.sol
  lines:
  - 115
  - 120
  has: signer = _signer;
  says: setSigner, default admin only, replaces the stored signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: zero
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 193
  has: if (signer == address(0)) {
  says: OpenZeppelin's ECDSA treats a zero recovery as an invalid signature
  for:
  - justification
  - what
- id: zero-revert
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 124
  - 128
  has: _throwError(error, errorArg);
  says: ECDSA.recover throws on an invalid signature
  for:
  - justification
  - what
- id: zero-throw
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature()
  for:
  - what
- id: router-swap
  source: '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  file: src/KuhubRouter.sol
  line: 137
  has: IKuhubFee(kuhubFee).checkIsSigner(dataHash, signParams.signature);
  says: the router's swap asks the fee contract to check the signature
  for:
  - evidence-2
  - what
- id: router-pull
  source: '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  file: src/KuhubRouter.sol
  line: 150
  has: TransferHelper.safeTransferFrom(swapParams.sendingAssetId, msg.sender, address(this), swapParams.fromAmount);
  says: the swap takes the user's tokens only after the signature check
  for:
  - evidence-2
- id: router-guard
  source: '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  file: src/KuhubRouter.sol
  line: 115
  has: function swap(SwapDetail calldata swapDetail) public payable whenNotPaused nonReentrant {
  says: swap is open to any caller while the router is not paused
  for:
  - evidence-2
  - what
- id: router-fee
  call: '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  fn: kuhubFee()(address)
  is: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  says: the router points at this fee contract
  for:
  - evidence-2
  - what
- id: router-role
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd7191c62734237531546faee4f63764434d18167cf7e8b14ca4b1f01ea131925'
  - '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  is: true
  says: the router holds the signer-operator role here
  for:
  - evidence-1
  - what
- id: router-paused
  call: '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  fn: paused()(bool)
  is: false
  says: the router is not paused
  for:
  - evidence-2
  - what
- id: paused
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  fn: paused()(bool)
  is: false
  says: the fee contract is not paused
  for:
  - what
- id: signer
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  fn: getSigner()(address)
  is: '0x64e5fc1ee00e5de8af8c19a6cd8f0742d1858c91'
  says: the stored signer is 0x64e5...8c91
  for:
  - what
- id: signer-eoa
  code: '0x64e5fc1ee00e5de8af8c19a6cd8f0742d1858c91'
  is: empty
  says: 'the signer account has no code: a plain key'
  for:
  - notes
- id: admin
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  fn: defaultAdmin()(address)
  is: '0x43b0b400b0fae2b75b7e12b57dca557e09ad19fa'
  says: the default admin is 0x43b0...19fa
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-role
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x43b0b400b0fae2b75b7e12b57dca557e09ad19fa'
  is: true
  says: the admin holds the default admin role
  for:
  - action
  - evidence-3
  - what
- id: admin-eoa
  code: '0x43b0b400b0fae2b75b7e12b57dca557e09ad19fa'
  is: empty
  says: 'the admin account has no code: a plain key'
  for:
  - action
  - evidence-3
  - justification
- id: admin-nonce
  nonce: '0x43b0b400b0fae2b75b7e12b57dca557e09ad19fa'
  min: 1
  says: the admin key has sent transactions
  for:
  - action
- id: sim-ok
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  data: '0x2cf8867111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004193fd88ee10a1cf03d6839faf7832a5d6fd50f4f0981610eac5bb83446b6214c05aadfe4053b60434dfb10203b7014c2d76ad27782fef8d6fdf314cb93376d4121b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  override:
    '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with the signer set to a test key, the router's check of that key's signature succeeds
  for:
  - what
- id: sim-wrong
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  data: '0x2cf8867111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004193fd88ee10a1cf03d6839faf7832a5d6fd50f4f0981610eac5bb83446b6214c05aadfe4053b60434dfb10203b7014c2d76ad27782fef8d6fdf314cb93376d4121b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  reverts_with: '0xbbfe1a31'
  says: the same signature against the stored signer reverts with InvalidMsgSig()
  for:
  - evidence-1
  - what
- id: sim-zero
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  data: '0x2cf88671111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658'
  reverts_with: '0xf645eedf'
  says: a signature that recovers zero reverts with ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: sim-other
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  data: '0x2cf8867111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004193fd88ee10a1cf03d6839faf7832a5d6fd50f4f0981610eac5bb83446b6214c05aadfe4053b60434dfb10203b7014c2d76ad27782fef8d6fdf314cb93376d4121b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0xe2517d3f0000000000000000000000003333333333333333333333333333333333333333d7191c62734237531546faee4f63764434d18167cf7e8b14ca4b1f01ea131925'
  says: another caller is refused the check
  for:
  - evidence-1
- id: sim-rotate
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  data: '0x6c19e7830000000000000000000000004444444444444444444444444444444444444444'
  from: '0x43b0b400b0fae2b75b7e12b57dca557e09ad19fa'
  is: 0x
  says: setSigner called by the admin succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sim-rotate-other
  call: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  data: '0x6c19e7830000000000000000000000004444444444444444444444444444444444444444'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0xe2517d3f00000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000'
  says: setSigner from another account reverts with AccessControlUnauthorizedAccount
  for:
  - action
  - evidence-3
- id: no-1271
  bytecode: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the runtime code
  for:
  - what
- id: all-gas
  source: '0x9a7647d4e078ad53956de5ef9e89b597d51e39a2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, with no gas amount set in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9a7647d4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KuhubFee 0x9a7647d4 (verified, deployed block 25,226,675). KuhubRouter 0x5b1caf11 calls checkIsSigner
    from swap before it takes the user''s tokens. The router holds SIGNER_OPERATOR_ROLE, its kuhubFee() returns
    this contract, and neither contract is paused at block 26,438,999. checkIsSigner recovers the swap hash with
    OpenZeppelin 5.6 ECDSA.recover and reverts unless the result is the stored signer 0x64e5 (a plain key). Under
    EIP-8151 a zero recovery reverts with ECDSAInvalidSignature (simulated), so swaps through this router would
    revert. The default admin 0x43b0 (a plain key, nonce 173) can call setSigner (simulated); another caller is
    refused. There is no ERC-1271 path and no fixed gas amount. Live by its guards. Rated INFORMATIONAL as a PQ-17
    migration notice (rotate the signer before migrating). whose is null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish the live ECDSA-only swap gate, zero-recovery revert, and working admin signer rotation; no duplicate finding exists."
  claims: "332ab52166d212357131fe37bd9da859a5877adbb0aeb172219578b6ba186b08"
related: []
---

## What happens

KuhubFee checks for the Kuhub router that its stored signer key signed each swap with ECDSA; neither is paused, and the router reverts the swap otherwise. If that key's account takes real code, every swap reverts; an EIP-7702 delegation keeps working. The admin can replace the key.

## Evidence

- [checkIsSigner](https://etherscan.io/address/0x9a7647d4e078ad53956de5ef9e89b597d51e39a2#code) recovers the signature with ECDSA and reverts unless it is the stored signer; callers need a role the router holds.
- [The router's swap](https://etherscan.io/address/0x5b1caf11cc1d5fd6cd0c2a93f972e4a207244658#code) calls checkIsSigner before taking the user's tokens; it points at this contract and is not paused.
- [The admin](https://etherscan.io/address/0x43b0b400b0fae2b75b7e12b57dca557e09ad19fa), a plain key, can replace the signer with setSigner; another caller is refused.

## Reviewer notes

### Mechanism

KuhubRouter.swap (0x5b1caf11..., lines 115-150) hashes the nonce hash, receive asset, user wallet and minimum amount and calls checkIsSigner on its kuhubFee, which is this contract at the block. checkIsSigner (lines 172-192) requires the caller to hold SIGNER_OPERATOR_ROLE (the router holds it) and the contract not paused, binds the hash to the chain id and this address, applies the EIP-191 prefix, marks it used, recovers it with OpenZeppelin 5.6 ECDSA.recover and reverts InvalidMsgSig unless the result is the stored signer (0x64e5..., a plain key). Under EIP-8151 a signer with real code recovers zero; ECDSA.recover then reverts with ECDSAInvalidSignature() (simulated with a zero-recovering signature from the router), so swap reverts before it takes the user's tokens. setSigner (lines 115-120, DEFAULT_ADMIN_ROLE) replaces the key; the default admin 0x43b0... is a plain key and the call succeeds from it at the block. A valid signature by a test key passes once the signer slot (5) is overridden to that key.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a break with nobody migrating: the recovery uses Solidity's ecrecover with no gas amount set in the code.
- Ruled out: a signature another party relies on later: the swap signature is checked in the same call that swaps.
- Ruled out: a direct path for the same act: only the signer-operator role may call checkIsSigner, and the router's swap always passes it a signature; the router's admin can point the router at another fee contract with setKuhubFee, which is a change of contract, not the same act.
- Ruled out: a closed path: neither the fee contract nor the router is paused at the block, and the router holds the role and points here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
