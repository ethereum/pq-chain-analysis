---
id: paralismopentoken-3e9f5616-signed-shortcut-lost
format: 2
title: Meta-transaction signatures use ecrecover with no ERC-1271 branch
status: confirmed
severity: INFORMATIONAL
justification: The signed call recovers with ecrecover and has no ERC-1271 branch; the user's own approval call
  is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  name: ParalismOpenToken
  code: verified
  code_url: https://etherscan.io/address/0x3e9f561602a7a6314d8821ecb918d89e78c91742#code
  copies: 1
  upgradeable: 'no'
  admin: '0x306be37c0288a3e3dcf01ee65adec943187d5a76'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: contracts/ParalismOpenToken.sol
  line: 24
  has: contract ParalismOpenToken is
  says: the contract's declaration line
  for:
  - name
- id: exec-head
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: header of the signed function
  for:
  - evidence-1
  - what
- id: exec-body
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 67
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) );
  says: the whole signed function runs the signed call on this contract with the named user appended
  for:
  - what
- id: verify-body
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: ecrecover(
  says: the whole verify function recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 99
  has: signer == ecrecover(
  says: the recovered address is compared with the named signer
  for:
  - evidence-1
  - justification
  - what
- id: sender-mixin
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 13
  has: if (msg.sender == address(this))
  says: a call from the contract itself reads the sender from the end of the calldata
  for:
  - what
- id: direct-head
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  line: 103
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: header of the direct approval function
  for:
  - what
- id: direct-act
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  line: 104
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: the direct function sets the approval for the caller
  for:
  - justification
  - what
- id: no-1271-sel
  selector: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code holds no isValidSignature selector
  for:
  - justification
- id: no-1271-bc
  bytecode: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no 1626ba7e byte sequence
  for:
  - justification
- id: nonce
  call: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  fn: getNonce(address)(uint256)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: '0'
  says: the nonce of the throwaway signer reads 0
  for:
  - what
- id: runs
  call: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x7a21c5fabff73b43668697686a4f74d5ed5efbfcb813f592312a78243f062a2e'
  - '0x17cef372e1d7b5d2015eb1144f3bca4a44ecd32c3c99b6cc135c92676309dcf7'
  - 28
  is: 0x
  says: a call with a valid signature of the named user does not revert
  for:
  - what
- id: stub-refused
  call: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x7a21c5fabff73b43668697686a4f74d5ed5efbfcb813f592312a78243f062a2e'
  - '0x17cef372e1d7b5d2015eb1144f3bca4a44ecd32c3c99b6cc135c92676309dcf7'
  - 28
  reverts_with: Signer and signature do not match
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code at the named address that answers the ERC-1271 magic value, a signature that is not its own is
    refused
  for:
  - what
- id: nostub-refused
  call: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  - '0x7a21c5fabff73b43668697686a4f74d5ed5efbfcb813f592312a78243f062a2e'
  - '0x17cef372e1d7b5d2015eb1144f3bca4a44ecd32c3c99b6cc135c92676309dcf7'
  - 28
  reverts_with: Signer and signature do not match
  says: the same call without that code is refused the same way
  for:
  - what
- id: calls-verify
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress
  says: the signed function requires verify with the named user to pass
  for:
  - evidence-1
- id: changed-arg
  call: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  - '0x7a21c5fabff73b43668697686a4f74d5ed5efbfcb813f592312a78243f062a2e'
  - '0x17cef372e1d7b5d2015eb1144f3bca4a44ecd32c3c99b6cc135c92676309dcf7'
  - 28
  reverts_with: Signer and signature do not match
  says: the same call with a changed function argument is refused
  for:
  - what
- id: msgsender-override
  source: '0x3e9f561602a7a6314d8821ecb918d89e78c91742'
  file: contracts/ParalismOpenToken.sol
  lines:
  - 263
  - 270
  has: function _msgSender() internal override view returns (address sender) { return ContextMixin.msgSender();
    }
  says: the contract's _msgSender override returns ContextMixin.msgSender()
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
- who: r-0x3e9f5616, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed call recovers with ecrecover and has no ERC-1271 branch; the
    user''s own approval call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed. Signed half: exec-head/exec-body/calls-verify/verify-body/compare read the ecrecover comparison, and sender-mixin plus msgsender-override read how the named user becomes the sender. Direct half: direct-head/direct-act read setApprovalForAll for _msgSender(). Live at the block: runs passes with a valid signature, and changed-arg, stub-refused and nostub-refused revert. No ERC-1271 branch: no-1271-sel and no-1271-bc show absence, and stub-refused shows behaviorally that code answering the magic value does not make the call pass."
  claims: "654a67cfaec53401f24905f949bbde9053ca81f16c327531505c488c48acebc5"
related: []
---

## What happens

executeMetaTransaction recovers the signer with ecrecover and requires it to equal the named user. It then calls this contract as that user; setApprovalForAll is also declared for the user's own call. A valid signature runs; a changed call or a bad signature is refused.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3e9f561602a7a6314d8821ecb918d89e78c91742#code) calls verify, which compares the named signer with ecrecover.

## Reviewer notes

### Mechanism

exec-body: the signed function calls this contract with the named user appended; sender-mixin reads that user back as the sender. verify-body and compare: ecrecover result compared with the named signer. direct-head and direct-act: the direct approval. runs shows a valid signature passes; stub-refused and nostub-refused differ only in the code at the named address; nonce reads 0 for the throwaway key; no-1271-sel and no-1271-bc show no isValidSignature selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no-1271-sel and no-1271-bc.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
