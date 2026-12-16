---
id: nfterc721a-b7e8ad51-signed-shortcut-lost
format: 2
title: Relayed calls recover the user's signer with ecrecover
status: confirmed
severity: INFORMATIONAL
justification: A relayed call is checked with ecrecover, the direct call is declared, and no ERC-1271 selector is
  in the code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  name: NFTERC721A
  code: verified
  code_url: https://etherscan.io/address/0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: contract NFTERC721A is
  says: the contract declaration line
  line: 3851
  for:
  - name
- id: hdr-exec
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: function executeMetaTransaction(
  says: header of the relayed-call function
  line: 387
  for:
  - what
- id: exec-body
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the function body requires verify for userAddress and then calls address(this)
  lines:
  - 387
  - 421
  for:
  - evidence-1
  - what
- id: exec-call
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the function calls the contract itself
  line: 415
  for:
  - evidence-1
  - what
- id: exec-append
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: abi.encodePacked(functionSignature, userAddress)
  says: the call data ends with userAddress
  line: 416
  for:
  - what
- id: hdr-x
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: function executeMetaTransactionWithExternalNonce(
  says: header of the second relayed-call function
  line: 423
  for:
  - what
- id: x-verify
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the second function requires verify for userAddress
  line: 438
  for:
  - what
- id: hdr-verify
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: function verify(
  says: header of verify
  line: 480
  for:
  - what
- id: ecrec
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: ecrecover(
  says: verify calls ecrecover
  lines:
  - 480
  - 496
  for:
  - evidence-2
  - justification
  - what
- id: cmp
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: signer ==
  says: verify returns whether signer equals the recovered address
  lines:
  - 488
  - 489
  for:
  - evidence-2
  - justification
  - what
- id: sender-self
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: if (msg.sender == address(this)) {
  says: the sender lookup branches on msg.sender being the contract
  line: 14
  for:
  - what
- id: sender-tail
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: mload(add(array, index))
  says: it reads the last 20 bytes of calldata
  lines:
  - 18
  - 21
  for:
  - what
- id: sender-override
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: return ContextMixin.msgSender();
  says: the contract's sender function returns that lookup
  line: 4004
  for:
  - what
- id: hdr-saf
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: function setApprovalForAll(address operator, bool approved)
  says: header of the direct call
  line: 1354
  for:
  - justification
  - what
- id: saf-act
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: _operatorApprovals[_msgSenderERC721A()][operator] = approved;
  says: the direct call writes the operator approval for the sender
  line: 1357
  for:
  - what
- id: no1271
  bytecode: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - justification
  - what
- id: hdr-paused
  source: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  file: NFTERC721A.sol
  has: function paused()
  says: header of paused
  line: 2934
  for:
  - what
- id: paused
  call: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: valid
  call: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0xbb392db8b907a0722e494f1f33a7940a82a66d030d6411b536178c9d50c54609'
  - '0x715f9381a240dbb3f1f3ea400eadef42d1516e7ad60b3a46fda114cd610fd5b4'
  - 28
  is: 0x
  says: a signature from a throwaway key is accepted
  for:
  - what
- id: changed
  call: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  - '0xbb392db8b907a0722e494f1f33a7940a82a66d030d6411b536178c9d50c54609'
  - '0x715f9381a240dbb3f1f3ea400eadef42d1516e7ad60b3a46fda114cd610fd5b4'
  - 28
  reverts_with: Signer and signature do not match
  says: the same signature with a changed argument reverts
  for:
  - what
- id: valid-x
  call: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  fn: executeMetaTransactionWithExternalNonce(address,bytes,bytes32,bytes32,uint8,uint256)(bytes)
  args:
  - '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0xbb392db8b907a0722e494f1f33a7940a82a66d030d6411b536178c9d50c54609'
  - '0x715f9381a240dbb3f1f3ea400eadef42d1516e7ad60b3a46fda114cd610fd5b4'
  - 28
  - 0
  is: 0x
  says: the second function accepts the same signature
  for:
  - what
- id: changed-x
  call: '0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc'
  fn: executeMetaTransactionWithExternalNonce(address,bytes,bytes32,bytes32,uint8,uint256)(bytes)
  args:
  - '0x1be31a94361a391bbafb2a4ccd704f57dc04d4bb'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  - '0xbb392db8b907a0722e494f1f33a7940a82a66d030d6411b536178c9d50c54609'
  - '0x715f9381a240dbb3f1f3ea400eadef42d1516e7ad60b3a46fda114cd610fd5b4'
  - 28
  - 0
  reverts_with: Signer and signature do not match
  says: the second function reverts on a changed argument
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
- who: r-0xb7e8ad51, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A relayed call is checked with ecrecover, the direct call is declared, and
    no ERC-1271 selector is in the code.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NFTERC721A.sol:480-496) requires signer == ecrecover(...) with no ERC-1271; setApprovalForAll (1354-1357) is the direct twin; a valid relayed signature passes at the block, a changed one reverts."
  claims: "48d14fe9c9ecebefd0d876ebea10b44cfb9be9cc867f322d976dff76703a8790"
related: []
---

## What happens

executeMetaTransaction requires ecrecover to return userAddress, then calls this contract with it appended. The sender lookup reads it. executeMetaTransactionWithExternalNonce calls verify too. Direct call: setApprovalForAll. paused() reads false; a valid signature passes, a changed one reverts.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc#code) requires verify for userAddress, then calls address(this).
- [verify](https://etherscan.io/address/0xb7e8ad512ee269d051a9ec993b15c59bdd8291cc#code) returns whether signer equals the ecrecover result.

## Reviewer notes

### Mechanism

exec-body, x-verify, ecrec and cmp show the signed check; exec-call and exec-append show the relayed call; sender-self, sender-tail and sender-override show where the sender comes from; hdr-saf and saf-act show the direct call; valid, changed, valid-x and changed-x show the differential.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271 reads no ERC-1271 selector in the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
