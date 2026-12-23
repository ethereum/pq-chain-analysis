---
id: nfterc721a-9f25599c-signed-shortcut-lost
format: 2
title: Signed meta-transaction path recovers the user with ecrecover
status: confirmed
severity: INFORMATIONAL
justification: A signed relayed call needs ecrecover to return the user; the user's own setApprovalForAll call has
  no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  name: NFTERC721A
  code: verified
  code_url: https://etherscan.io/address/0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: contract NFTERC721A is
  says: the contract declaration line
  line: 3765
  for:
  - name
- id: h1
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: function executeMetaTransaction(
  says: header of the first signed function
  line: 387
  for:
  - what
- id: body1
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: address(this).call(
  says: 'whole first function: verify, then a call to its own address'
  lines:
  - 387
  - 421
  for:
  - what
- id: ver1
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: first function requires verify(userAddress, ...)
  line: 401
  for:
  - what
- id: data1
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: abi.encodePacked(functionSignature, userAddress)
  says: first function calls itself with the user's address appended
  line: 416
  for:
  - what
- id: h2
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: function executeMetaTransactionWithExternalNonce(
  says: header of the second signed function
  line: 423
  for:
  - what
- id: body2
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: address(this).call(
  says: 'whole second function: verify, then a call to its own address'
  lines:
  - 423
  - 459
  for:
  - what
- id: ver2
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: second function requires verify(userAddress, ...)
  line: 438
  for:
  - what
- id: data2
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: abi.encodePacked(functionSignature, userAddress)
  says: second function calls itself with the user's address appended
  line: 453
  for:
  - what
- id: verh
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: function verify(
  says: header of verify
  line: 480
  for:
  - evidence-1
- id: cmp
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: signer ==
  says: verify compares the given signer with the recovered address
  line: 489
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: ecrecover(
  says: verify's whole body holds the ecrecover call
  lines:
  - 480
  - 497
  for:
  - evidence-1
  - justification
  - what
- id: ctx
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: if (msg.sender == address(this)) {
  says: msgSender reads the last 20 bytes of calldata when the caller is the contract itself
  line: 14
  for:
  - what
- id: ovh
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: function _msgSenderERC721A()
  says: header of the _msgSenderERC721A override
  line: 3910
  for:
  - what
- id: ov
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: return ContextMixin.msgSender();
  says: the override returns ContextMixin.msgSender()
  line: 3917
  for:
  - what
- id: twinh
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: header of the direct function
  line: 1354
  for:
  - evidence-2
  - what
- id: twin
  source: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  file: NFTERC721A.sol
  has: _operatorApprovals[_msgSenderERC721A()][operator] = approved;
  says: the direct function sets the approval for the caller as read by _msgSenderERC721A
  line: 1357
  for:
  - evidence-2
  - justification
  - what
- id: noerc1271
  bytecode: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - what
- id: paused
  call: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: nonce
  call: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  fn: getNonce(address)(uint256)
  args:
  - '0xa3c86412E00854A2E1f8f1F86b98726a5812d713'
  is: 0
  says: the throwaway key's nonce reads 0
  for:
  - notes
- id: ok1
  call: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xa3c86412E00854A2E1f8f1F86b98726a5812d713'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001'
  - '0x965418ec858379d8592e902f9956664f4ee1f5d0a745355d6782c71052dda50a'
  - '0x1510ce184949893ff76eddd8753c8f88321ce53ac2c59887e8d2fe912c2f7fa3'
  - 27
  is: 0x
  says: a call signed by a throwaway key for setApprovalForAll(0x..b1, true) returns
  for:
  - what
- id: bad1
  call: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xa3c86412E00854A2E1f8f1F86b98726a5812d713'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001'
  - '0x965418ec858379d8592e902f9956664f4ee1f5d0a745355d6782c71052dda50a'
  - '0x1510ce184949893ff76eddd8753c8f88321ce53ac2c59887e8d2fe912c2f7fa3'
  - 27
  reverts_with: Signer and signature do not match
  says: the same call with another operator in the signed bytes reverts
  for:
  - what
- id: ok2
  call: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  fn: executeMetaTransactionWithExternalNonce(address,bytes,bytes32,bytes32,uint8,uint256)(bytes)
  args:
  - '0xa3c86412E00854A2E1f8f1F86b98726a5812d713'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001'
  - '0x965418ec858379d8592e902f9956664f4ee1f5d0a745355d6782c71052dda50a'
  - '0x1510ce184949893ff76eddd8753c8f88321ce53ac2c59887e8d2fe912c2f7fa3'
  - 27
  - 0
  is: 0x
  says: the same signature returns through the external-nonce function with nonce 0
  for:
  - what
- id: stub
  call: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x00000000000000000000000000000000000000c1'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001'
  - '0x965418ec858379d8592e902f9956664f4ee1f5d0a745355d6782c71052dda50a'
  - '0x1510ce184949893ff76eddd8753c8f88321ce53ac2c59887e8d2fe912c2f7fa3'
  - 27
  override:
    '0x00000000000000000000000000000000000000c1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: with code that returns the ERC-1271 magic value at the named user, the same signature bytes still revert
  for:
  - what
- id: nostub
  call: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x00000000000000000000000000000000000000c1'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001'
  - '0x965418ec858379d8592e902f9956664f4ee1f5d0a745355d6782c71052dda50a'
  - '0x1510ce184949893ff76eddd8753c8f88321ce53ac2c59887e8d2fe912c2f7fa3'
  - 27
  reverts_with: Signer and signature do not match
  says: the same call without that code reverts the same way
  for:
  - what
- id: direct
  call: '0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x00000000000000000000000000000000000000b1'
  - true
  from: '0xa3c86412E00854A2E1f8f1F86b98726a5812d713'
  is: ''
  says: the throwaway address calls setApprovalForAll itself, with no signature, and it returns
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9f25599c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed relayed call needs ecrecover to return the user; the user''s own
    setApprovalForAll call has no signature.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed functions call verify (NFTERC721A.sol:387-459), which compares signer with ecrecover (480-497); setApprovalForAll (1354-1357) is the direct twin; ok1/ok2 return, bad1 reverts, stub/nostub match."
  claims: "76de3293313003001f6afc4c65f4014bfe70260cd98117901f893befefd9b598"
related: []
---

## What happens

Two functions run a call as the named user once ecrecover returns that user. A throwaway key's signature is accepted; a changed call reverts; paused() reads false. Code that returns the ERC-1271 magic value at the user is not asked. The user's own setApprovalForAll call needs no signature.

## Evidence

- [verify](https://etherscan.io/address/0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7#code) compares the given signer with the ecrecover result.
- [setApprovalForAll](https://etherscan.io/address/0x9f25599cc3c7b1b66970ae0aced2ae26439cd8d7#code) sets the approval for the caller.

## Reviewer notes

### Mechanism

h1, body1, ver1, data1 and h2, body2, ver2, data2 show both functions call verify, then call their own address with the user appended; ctx, ovh and ov show the appended address becomes the caller seen by setApprovalForAll (twinh, twin). ecr and cmp show the recovery and its comparison. ok1, bad1, ok2 show a valid signature passes and a changed call reverts; paused shows the pause getter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub and nostub revert alike with the same message, and noerc1271 reads the selector absent.
- Ruled out: The direct twin: direct shows the user's own setApprovalForAll call returns with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
