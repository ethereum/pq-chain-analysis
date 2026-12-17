---
id: albacodestore-a596abad-rotate-signer-before-migrating
format: 2
title: Alba code store refuses collection uploads if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the upload signer's account takes real code; the manager can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  name: AlbaCodeStore
  code: verified
  code_url: https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code
  proxy_of: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  copies: 1
  upgradeable: 'yes'
  admin: '0x56049b75b125550c048d00a4cb2ece2220e52803'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the upload signer with changeSigners before that signer's account takes real code.
evidence_level: source
checks:
- id: msg
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 148
  - 151
  has: uploadSigners.requireValidSignature(message, signature);
  says: the upload message binds uuid, sender and chain id and must be signed by a key in uploadSigners
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: lib/ethier/contracts/crypto/SignatureChecker.sol
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the signature is recovered with ECDSA only and the recovered address must be in the stored set
  for:
  - evidence-1
  - justification
  - what
- id: gate1
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  line: 128
  has: validateUploadSignature(uuid, signature);
  says: addCollectionScript requires the upload signature
  for:
  - evidence-1
- id: gate2
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  line: 143
  has: validateUploadSignature(uuid, signature);
  says: addCollectionByChunks requires the upload signature
  for:
  - evidence-1
- id: rotate
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 189
  - 199
  has: uploadSigners.add(addSigners[idx]);
  says: changeSigners, callable by MANAGER_ROLE, removes and adds upload signers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: manager
  call: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - 0
  is: '0x86EFA9310E6f91Bf2E97D7BdF29b0378eb173dFf'
  says: the MANAGER_ROLE is held by 0x86efa931…3dff
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mgrlive
  nonce: '0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff'
  is: 175
  says: the manager is an account that has sent 175 transactions
  for:
  - action
  - evidence-3
  - what
- id: setlen
  storage: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the upload signer set holds one key
  for:
  - what
- id: signer
  storage: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x0000000000000000000000001111d837c42338293bd456ee096506d155a60621'
  says: the one upload signer is 0x1111d837…0621
  for:
  - what
- id: signercode
  code: '0x1111d837c42338293bd456ee096506d155a60621'
  is: empty
  says: the upload signer has no code at the block
  for:
  - what
- id: bufwrite
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 133
  - 134
  has: collectionBufferSizes[uuid] = wrappedBufferSize;
  says: the signed upload creates the file and records the collection's buffer size
  for:
  - evidence-1
  - what
- id: uploadtx
  tx: '0x2c9d0c09d52a5090e22f22362d28461d22e039e8271a07195a64b848ace5059c'
  to: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  ok: true
  says: a signed addCollectionScript call to this proxy succeeded
  for:
  - evidence-2
- id: bufsize
  call: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  fn: getCollectionBufferSize(bytes16)(uint256)
  args:
  - '0x9ff2278e0a5c495f88b12298ba9345eb'
  is: 13396
  says: that upload's uuid has buffer size 13,396
  for:
  - evidence-2
- id: renderer
  storage: '0x95a405d36e572a35bf00dad4adb7bff4d2df56ad'
  slot: '0x6'
  is: '0x000000000000000000000000f2e13a0ad647dc4f41ec1f419c13ff44da81bc18'
  says: the collection's delegate names renderer 0xf2e13a0a
  for:
  - evidence-2
- id: rendreads
  selector: '0xf2e13a0ad647dc4f41ec1f419c13ff44da81bc18'
  fn: getCollectionBufferSize(bytes16)
  says: the renderer calls getCollectionBufferSize
  for:
  - evidence-2
- id: htmlbreaks
  call: '0x23cc6a57d66770ac39b3a68d3752919317bcd493'
  fn: tokenHTML(uint256)(string)
  args:
  - 1
  override:
    '0xa596abad907afd1424c83bfb4475e9aa4bce3d24':
      stateDiff:
        '0x24275f5408aee37b47fad5687e29f3a75627dfc08cce22d0b95ee4027b9a3e97': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'DynamicBuffer: Appending out of bounds'
  says: with that buffer size at 0, as an unsigned createFile leaves it, tokenHTML reverts
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a596abad-c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AlbaCodeStore EIP-1967 proxy (added for implementation 0x29457895): the signed upload, checked
    by ECDSA against the one stored upload signer (no ERC-1271 path), is the only path that records a collection''s
    buffer size, which the renderer needs (zeroed, tokenHTML reverts); the FileStore''s unsigned createFile never
    sets it. The live manager replaces the signer with changeSigners. Re-rated LOW to INFORMATIONAL (migration notice).
    History: the first refuter (uploads work unsigned) led the author to a removal; a second refuter disproved it
    with the renderer check; the author restored the card with that evidence; a fresh refuter (r-a596abad-c) agreed
    with no objections. For the lead: confirm that gating a collection''s on-chain art counts as a user action in
    scope.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA upload signer gates the only buffer-size writers, renderer reverts at 0, manager changeSigners live. PQ-17 INFORMATIONAL fits."
  claims: "5cac11c7b1b1c0ffc35e874b48a85cb43fb901276440f55603ba8646042b1e56"
related: []
---

## What happens

This code store records a collection's script and the buffer size its on-chain art needs only with an ECDSA signature over the uuid and uploader from its one stored upload signer. If that key's account takes real code, uploads fail until the manager replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [validateUploadSignature](https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code) gates both upload functions, the only writers of the collection buffer size.
- [A signed upload](https://etherscan.io/tx/0x2c9d0c09d52a5090e22f22362d28461d22e039e8271a07195a64b848ace5059c) set a buffer size of 13,396; with it at 0, that collection's tokenHTML reverts.
- [changeSigners](https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code) lets the manager remove and add upload signers.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy running AlbaCodeStore. addCollectionScript (117-135) and addCollectionByChunks (137-146) call validateUploadSignature (148-151): signers.contains(ECDSA.recover(eth_sign(uuid, msg.sender, chainid))) (SignatureChecker 78), ecrecover only, no ERC-1271. They are the only writers of collectionBufferSizes. Collection 0x23cc6a57 (uuid 0x9ff2278e..., delegate 0x95a405d3) renders tokenHTML through renderer 0xf2e13a0a, which calls getCollectionBufferSize; with the size at 0 tokenHTML reverts (DynamicBuffer: Appending out of bounds). The FileStore's public createFile stores a file but leaves the size at 0, so it is not the same act. The one upload signer 0x1111d837...0621 has no code and nonce 0; changeSigners is onlyRole(MANAGER_ROLE), held by EOA 0x86efa931...3dff (nonce 175). The path is live: the set is non-empty and no pause guards it. Proxy admin 0x56049b75...2803 is an EOA and can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: SignatureChecker.validSignature uses ECDSA.recover only (line 78).
- Ruled out: a direct unsigned upload: the collection FileStore's public createFile stores a file without a signature, but only the two signed functions write collectionBufferSizes; with it at 0, collection 0x23cc6a57's tokenHTML reverts, so the direct call does not give a collection working on-chain art.
- Ruled out: an unused implementation: the proxy is initialized and holds its own roles and signer set; a signed upload to it succeeded (tx 0x2c9d0c09...).
- Ruled out: a key that is already a contract or unset: the one upload signer has no code and nonce 0 at the block; a key that never sent a transaction is presumed live.
- Ruled out: a rated issue: nothing fails under EIP-8151 with nobody migrating; ECDSA.recover forwards all gas. The proxy holds 0 ETH and no priced tokens, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
