---
id: bsd-37e8806e-signed-shortcut-lost
format: 2
title: Signed relay calls stop for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: verify matches the ecrecover result against the signer; approve is a direct call from the token owner.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  name: BSD
  code: verified
  code_url: https://etherscan.io/address/0x37e8806e5100fe6eabb0afb647d1dffb65a56963#code
  copies: 1
  upgradeable: 'no'
  admin: '0x534e5042a7634ab8c8720c3d6312a9f7c8890b8e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: src-name
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: BSD.sol
  line: 25
  has: contract BSD is ERC721Tradable, IERC2981 {
  says: the contract is named BSD
  for:
  - name
- id: src-verify-call
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: NativeMetaTransaction.sol
  line: 46
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires verify with the user address and the signature parts
  for:
  - evidence-1
  - justification
  - what
- id: src-verify-hdr
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: NativeMetaTransaction.sol
  line: 88
  has: function verify(
  says: the verify function header
  for:
  - evidence-1
  - what
- id: src-msgsender-hdr
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: ERC721Tradable.sol
  line: 94
  has: function _msgSender()
  says: the _msgSender override header
  for:
  - what
- id: src-msgsender-act
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: ERC721Tradable.sol
  line: 100
  has: return ContextMixin.msgSender();
  says: _msgSender returns the mixin's msgSender result
  for:
  - what
- id: src-mixin-branch
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: ContentMixin.sol
  lines:
  - 11
  - 13
  has: if (msg.sender == address(this)) { bytes memory array = msg.data; uint256 index = msg.data.length;
  says: when the caller is this contract the mixin reads msg.data
  for:
  - what
- id: src-mixin-load
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: ContentMixin.sol
  lines:
  - 16
  - 19
  has: sender := and( mload(add(array, index)),
  says: the mixin takes the sender from the last 20 bytes of msg.data
  for:
  - what
- id: src-relay-hdr
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: NativeMetaTransaction.sol
  line: 32
  has: function executeMetaTransaction(
  says: the relay function header
  for:
  - evidence-1
  - what
- id: src-selfcall
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: NativeMetaTransaction.sol
  lines:
  - 60
  - 62
  has: address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: the relay calls this contract with the user address appended
  for:
  - what
- id: src-ecrecover
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: NativeMetaTransaction.sol
  lines:
  - 88
  - 104
  has: ecrecover(
  says: verify recovers the signer with ecrecover
  for:
  - justification
  - what
- id: src-compare
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: NativeMetaTransaction.sol
  lines:
  - 96
  - 98
  has: signer == ecrecover(
  says: the recovered address is compared with the signer argument
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - what
- id: src-approve-hdr
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: ERC721.sol
  line: 112
  has: function approve(address to, uint256 tokenId) public virtual override {
  says: approve is declared as a public function
  for:
  - evidence-2
  - justification
  - what
- id: src-approve-act
  source: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  file: ERC721.sol
  line: 121
  has: _approve(to, tokenId);
  says: approve calls _approve
  for:
  - evidence-2
  - what
- id: owner-of-1
  call: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x416454A70596102B11835764af16065E2a989AFa'
  says: token 1 has this owner
  for:
  - justification
  - what
- id: direct-approve
  call: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  fn: approve(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x416454A70596102B11835764af16065E2a989AFa'
  is: ''
  says: approve called by the owner of token 1 does not revert
  for:
  - justification
  - what
- id: relay-valid
  call: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x18160ddd'
  - '0xf1c988cbdf15294cb4c386ea1785390b7e4cfa1430d6fc2a0a537d8b6e4f7eda'
  - '0x6e603802917f6dc6a6d8f18364ce9a9eb920d0b339e5841ed88c833318488f13'
  - 27
  is: '0x000000000000000000000000000000000000000000000000000000000000003b'
  says: a signature by a test key over a totalSupply call runs and returns 59
  for:
  - what
- id: relay-changed
  call: '0x37e8806e5100fe6eabb0afb647d1dffb65a56963'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x18160ddd'
  - '0xf1c988cbdf15294cb4c386ea1785390b7e4cfa1430d6fc2a0a537d8b6e4f7eda'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  reverts_with: Signer and signature do not match
  says: the same call with a changed sigS reverts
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
- who: r-0x37e8806e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: the ''Why this severity'' line says what the code does, not why INFORMATIONAL (minor)'
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: verify matches the ecrecover result against the signer; approve is a direct
    call from the token owner.; the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: wording: the ''Why this severity'' line says what the code does, not why INFORMATIONAL (minor).'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:88-104) requires signer == ecrecover(...) for executeMetaTransaction; approve (ERC721.sol:112-121) is the direct twin; relay-valid/relay-changed read the path live at the block."
  claims: "2ac018b358d08a4cef43caebee0b21497d37575eefdcb27e0978c422b459048b"
related: []
---

## What happens

executeMetaTransaction requires verify, which compares the ecrecover result with the signer. It calls this contract with that address appended; _msgSender reads it from calldata. The ERC-1271 selector is absent; approve is also a direct call. A test signature runs it; a changed sigS reverts.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x37e8806e5100fe6eabb0afb647d1dffb65a56963#code) requires verify(userAddress, ...), which compares the ecrecover result with the signer.
- [approve](https://etherscan.io/address/0x37e8806e5100fe6eabb0afb647d1dffb65a56963#code) is declared in the verified source and calls _approve.

## Reviewer notes

### Mechanism

src-relay-hdr and src-verify-call show executeMetaTransaction requiring verify with userAddress; src-verify-hdr, src-ecrecover and src-compare show verify comparing the ecrecover result with the signer argument. src-selfcall shows the call to this contract with userAddress appended; src-msgsender-hdr, src-msgsender-act, src-mixin-branch and src-mixin-load show _msgSender reading a trailing address from calldata when the caller is this contract. no-1271 shows the ERC-1271 selector absent from the code. src-approve-hdr and src-approve-act show the direct approve; direct-approve shows it accepted from the token owner read by owner-of-1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 reads the selector absent from the bytecode.
- Ruled out: Whether a particular signer used the relay is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
