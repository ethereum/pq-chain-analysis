---
id: oracle-aebb154e-signed-shortcut-lost
format: 2
title: Signed meta-transactions are recovered with ecrecover for the signer
status: confirmed
severity: INFORMATIONAL
justification: The signed path recovers with ecrecover; the same act has a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  name: Oracle
  code: verified
  code_url: https://etherscan.io/address/0xaebb154e912036e5dd036caf1bdc63c85c5a37f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe05eb8fcd5203aa6cceebc4bd5e926f1e76dc405'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/Oracle.sol
  has: contract Oracle is IERC165, ERC721Tradable {
  says: the contract declaration line
  line: 13
  for:
  - name
- id: exec-head
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: function executeMetaTransaction(
  says: the signed function's header
  line: 33
  for:
  - what
- id: exec-body
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the signed function requires verify to return true
  lines:
  - 33
  - 67
  for:
  - what
- id: self-call
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the signed function calls the contract itself
  line: 61
  for:
  - what
- id: append-user
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: abi.encodePacked(functionSignature, userAddress)
  says: the call data ends with userAddress
  line: 62
  for:
  - what
- id: verify-head
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: function verify(
  says: the verify function's header
  line: 89
  for:
  - evidence-1
- id: ecrecover
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: ecrecover(
  says: verify recovers the signature with ecrecover
  lines:
  - 89
  - 105
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: signer ==
  says: the recovered address is compared with the signer argument
  line: 98
  for:
  - evidence-1
  - justification
  - what
- id: msgsender-head
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/ERC721Tradable.sol
  has: function _msgSender() internal view override returns (address sender) {
  says: the _msgSender override header
  line: 65
  for:
  - what
- id: msgsender-body
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/ERC721Tradable.sol
  has: return ContextMixin.msgSender();
  says: the override returns the mixin's reading
  line: 66
  for:
  - what
- id: mixin-self
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: contracts/common/meta-transactions/ContentMixin.sol
  has: if (msg.sender == address(this)) {
  says: the mixin reads the appended address when the caller is the contract itself
  line: 11
  for:
  - what
- id: twin-head
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: the direct function's header
  line: 136
  for:
  - evidence-2
  - justification
  - what
- id: twin-act
  source: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: the direct function sets the approval for _msgSender()
  line: 137
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  absent: true
  says: the byte sequence 1626ba7e does not occur in the runtime code
  has: 1626ba7e
  for:
  - notes
- id: valid-sig
  call: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xd63A2A19ee0F862781e71a2C1b1fdc4332f87330'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001'
  - '0xe32f268fc750cc9828c12e93dcf63ae1fe08b878bab752b8f690868f3b6d5ac1'
  - '0x06ff33ddba37c3ec3d4081bd7ff22a7f6a23e9194b0f891ee95c625b40058311'
  - 27
  says: a call with a test key's valid signature returns
  is: 0x
  for:
  - what
- id: changed-arg
  call: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xd63A2A19ee0F862781e71a2C1b1fdc4332f87330'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001'
  - '0xe32f268fc750cc9828c12e93dcf63ae1fe08b878bab752b8f690868f3b6d5ac1'
  - '0x06ff33ddba37c3ec3d4081bd7ff22a7f6a23e9194b0f891ee95c625b40058311'
  - 27
  says: the same call with a changed argument reverts with the contract's message
  reverts_with: Signer and signature do not match
  for:
  - what
- id: supply
  call: '0xaebb154e912036e5dd036caf1bdc63c85c5a37f4'
  fn: totalSupply()(uint256)
  is: '15'
  says: totalSupply reads 15
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xaebb154e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: remark: action is empty; a reader may want it to say to use setApprovalForAll directly or keep the
    signer an EOA before migrating'
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed path recovers with ecrecover; the same act has a direct call.;
    the refuter was agree, with these remarks the reader accepted as wording or stated limits: remark: action is
    empty; a reader may want it to say to use setApprovalForAll directly or keep the signer an EOA before migrating.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: signed half (exec-head/body, self-call, append-user, verify ecrecover+compare, _msgSender/mixin reading appended address) and direct twin (ERC721.setApprovalForAll acts for _msgSender(), not overridden in contracts/). Liveness is shown by valid-sig returning and changed-arg reverting with the contract's message; no-1271 backs the 1271 note."
  claims: "5466491df476b814cabd7ba153b55bf3e4d6e5ed2e4e21a5adaa7448f0ec0cd8"
related: []
---

## What happens

executeMetaTransaction recovers the signer with ecrecover and requires userAddress to match. It then calls itself with userAddress appended; _msgSender reads it. A valid test-key signature returns; a changed argument reverts. setApprovalForAll is declared for a holder's direct call.

## Evidence

- [verify](https://etherscan.io/address/0xaebb154e912036e5dd036caf1bdc63c85c5a37f4#code) recovers the signature with ecrecover and compares it with the signer.
- [setApprovalForAll](https://etherscan.io/address/0xaebb154e912036e5dd036caf1bdc63c85c5a37f4#code) acts for _msgSender() on a direct call.

## Reviewer notes

### Mechanism

exec-head and exec-body: executeMetaTransaction requires verify to return true. verify-head, ecrecover, compare: verify recovers with ecrecover and compares with the signer argument. self-call, append-user, mixin-self, msgsender-body: the call to the contract itself carries userAddress last, which the _msgSender override reads. twin-head, twin-act: setApprovalForAll acts for _msgSender(). no-1271 shows the selector is absent. This card judges executeMetaTransaction only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the ERC-1271 selector does not occur in the runtime code.
- Ruled out: valid-sig, changed-arg: the signed function returns for a valid signature and reverts for a changed argument.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
