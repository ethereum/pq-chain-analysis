---
id: nft-37193170-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path uses ecrecover with no ERC-1271 selector; setApprovalForAll takes no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0x37193170b7f6a04b751b4ff3a5fdf94501e46461#code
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
- id: exec-head
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  has: function executeMetaTransaction(
  says: header line of executeMetaTransaction
  line: 32
  for:
  - what
- id: exec-body
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the whole executeMetaTransaction body calls verify with the user address and the signature parts
  lines:
  - 32
  - 66
  for:
  - what
- id: verify-head
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  has: function verify(
  says: header line of verify
  line: 86
  for:
  - evidence-1
- id: recover
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  has: ecrecover(
  says: verify recovers the signer with ecrecover
  lines:
  - 86
  - 102
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  has: signer ==
  says: verify returns whether the user address equals the recovered address
  line: 95
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: twin-head
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: function setApprovalForAll(address operator, bool approved)
  says: header line of setApprovalForAll
  line: 136
  for:
  - evidence-2
  - what
- id: twin-act
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll sets the approval without a signature argument
  lines:
  - 136
  - 138
  for:
  - evidence-2
  - justification
  - what
- id: name-src
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/NFT.sol
  has: contract NFT is
  says: the contract declaration line
  line: 25
  for:
  - name
- id: signed-ok
  call: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  data: '0x0c53c51c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000a0b1dddb10f3d291b2d81f2d5efd31b8f9e224433bc650874d5ba228f167344cc932a24b71e081655953874e7e3f75912583406be7abaef3469f5173f551e98cf8000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a call to executeMetaTransaction with a valid signature by a throwaway key returns an empty bytes value
  for:
  - what
- id: signed-bad
  call: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  data: '0x0c53c51c000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000a0b1dddb10f3d291b2d81f2d5efd31b8f9e224433bc650874d5ba228f167344cc932a24b71e081655953874e7e3f75912583406be7abaef3469f5173f551e98cf8000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: the same call with another user address reverts
  for:
  - what
- id: self-call
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction calls its own address with the function data followed by the user address
  for:
  - what
- id: ctx-sender
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/meta-transactions/ContextMixin.sol
  lines:
  - 11
  - 20
  has: if (msg.sender == address(this)) {
  says: when the caller is the contract itself, the sender is read from the end of the calldata
  for:
  - what
- id: msgsender-override
  source: '0x37193170b7f6a04b751b4ff3a5fdf94501e46461'
  file: contracts/NFT.sol
  lines:
  - 194
  - 196
  has: function _msgSender() internal view override returns (address sender) {
  says: the contract's _msgSender returns the value of ContextMixin.msgSender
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
- who: r-0x37193170, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed path uses ecrecover with no ERC-1271 selector; setApprovalForAll
    takes no signature.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction->verify (NativeMetaTransaction.sol:86-102) compares the user with ecrecover, selector 1626ba7e absent; setApprovalForAll (ERC721.sol:136-138) is the unsigned twin."
  claims: "e0d9dcc4cd898e1093c28f28cf5e9b7350a9a4077ad9ceeb6bb328f80d08d22a"
related: []
---

## What happens

executeMetaTransaction compares the result of ecrecover with the user's address. The code lacks the ERC-1271 isValidSignature selector. A relayed call gives setApprovalForAll the user's address as sender; it is also a direct call. A valid signature call returns; with another user address it reverts.

## Evidence

- [verify](https://etherscan.io/address/0x37193170b7f6a04b751b4ff3a5fdf94501e46461#code) compares the user address with the ecrecover result.
- [setApprovalForAll](https://etherscan.io/address/0x37193170b7f6a04b751b4ff3a5fdf94501e46461#code) is declared as a direct call.

## Reviewer notes

### Mechanism

exec-head, exec-body, verify-head, recover and compare show the signed path; no-1271 shows the selector is absent; twin-head and twin-act show the direct call; self-call, ctx-sender and msgsender-override show the sender it gets; signed-ok and signed-bad show a valid signature call returns and another user address reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the runtime code has no isValidSignature selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
