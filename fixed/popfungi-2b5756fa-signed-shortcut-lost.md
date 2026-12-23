---
id: popfungi-2b5756fa-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path recovers with ECDSA and has no ERC-1271 selector; the holder's direct calls do the
  same acts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  name: PopFungi
  code: verified
  code_url: https://etherscan.io/address/0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf70e17b5afdf83899f9f4cb7c7f9d56867d138c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call approve or setApprovalForAll directly before moving their account to real code.
evidence_level: source
checks:
- id: exec-hdr
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: function executeMetaTransaction(
  says: the signed entry is executeMetaTransaction
  line: 33
  for:
  - evidence-1
  - what
- id: exec-body
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: function executeMetaTransaction(
  says: the whole body of executeMetaTransaction is lines 33-67
  lines:
  - 33
  - 67
  for:
  - notes
- id: fnarg
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: bytes memory functionSignature,
  says: the signed call's function data is an argument the caller chooses
  line: 35
  for:
  - what
- id: exec-verify
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: verify(userAddress
  says: executeMetaTransaction requires verify for the named user
  lines:
  - 46
  - 49
  for:
  - evidence-1
  - what
- id: verify-hdr
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: function verify(
  says: verify is the internal check function
  line: 89
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: ecrecover(
  says: verify recovers the signer with ecrecover
  lines:
  - 97
  - 104
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: signer ==
  says: verify returns whether the named user equals the recovered address
  lines:
  - 97
  - 104
  for:
  - evidence-1
  - what
- id: relay
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: address(this).call(
  says: the contract calls itself with the signed call
  line: 61
  for:
  - what
- id: append
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/NativeMetaTransaction.sol
  has: abi.encodePacked(functionSignature, userAddress)
  says: the named user's address is appended to the call data
  line: 62
  for:
  - what
- id: mixin
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/ContentMixin.sol
  has: msg.sender == address(this)
  says: when the contract calls itself, the sender is read from the end of the call data
  lines:
  - 11
  - 13
  for:
  - what
- id: msgsender
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: contracts/PopFungi.sol
  has: ContextMixin.msgSender()
  says: the contract's _msgSender returns that sender
  lines:
  - 172
  - 179
  for:
  - what
- id: approve-hdr
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: function approve(address to, uint256 tokenId)
  says: the holder's direct approve
  line: 111
  for:
  - action
  - evidence-2
  - what
- id: approve-caller
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: _msgSender() == owner
  says: approve accepts the token owner as caller
  line: 116
  for:
  - evidence-2
- id: approve-act
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: _approve(to, tokenId);
  says: approve sets the approval
  line: 120
  for:
  - evidence-2
  - justification
  - what
- id: setall-hdr
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: function setApprovalForAll(
  says: the holder's direct setApprovalForAll
  line: 135
  for:
  - action
  - what
- id: setall-act
  source: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the operator approval for the caller
  line: 138
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
- id: supply
  call: '0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2'
  fn: totalSupply()(uint256)
  is: 18
  says: total supply reads 18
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
- who: r-0x2b5756fa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed path recovers with ECDSA and has no ERC-1271 selector; the holder''s
    direct calls do the same acts.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:33-67) requires verify, which compares the named user with ecrecover; direct approve/setApprovalForAll do the same acts; 1626ba7e absent."
  claims: "72536b495843939d862b1cb1ee9146a8a218dc9901e2ae8a81d6261b38b587da"
related: []
---

## What happens

executeMetaTransaction recovers the signature with ECDSA and requires the recovered address to equal the named user. The signed call can be any function of the contract, and it runs as that user. The user's own approve and setApprovalForAll calls do the same acts. Total supply reads 18.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2#code) requires verify to pass, and verify compares the named user with the ecrecover result.
- [approve](https://etherscan.io/address/0x2b5756fa9afbcde0a5ddb3b45844606b9439d4b2#code) accepts the token owner as caller and then sets the approval.

## Reviewer notes

### Mechanism

exec-body spans executeMetaTransaction; exec-verify and compare tie the named user to the ecrecover result (ecdsa); relay, append, mixin and msgsender show the call runs as that user; no1271 shows no ERC-1271 selector in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no1271 shows the selector absent from the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
