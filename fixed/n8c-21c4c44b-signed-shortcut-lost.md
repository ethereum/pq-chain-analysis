---
id: n8c-21c4c44b-signed-shortcut-lost
format: 2
title: Signed meta-transactions stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signed meta-transaction stops for a user with real code; the user's direct calls remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  name: N8C
  code: verified
  code_url: https://etherscan.io/address/0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803#code
  copies: 2
  family: a5d4b887cd8555d0d204a0bbc1e0bfa0
  upgradeable: 'no'
  admin: '0xec6f5f0da986882d203f12fd95b290f18762c191'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Make direct calls, such as approve, before moving the account to real code.
evidence_level: source
checks:
- id: verify-hdr
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 89
  has: function verify(
  says: the verify function header
  for:
  - evidence-2
- id: verify-useraddress
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction passes userAddress as the signer verify compares
  for:
  - evidence-2
  - justification
  - what
- id: name
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/N8C.sol
  line: 7
  has: contract N8C is
  says: the contract's name
  for:
  - name
- id: emt-hdr
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the signed entry header
  for:
  - evidence-1
  - what
- id: emt-body
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 67
  has: require(success, "Function call not successful");
  says: the signed entry verifies the signature, then calls this contract with the signed call
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: the signed call is made by this contract on itself
  for:
  - evidence-1
  - what
- id: verify-body
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: ecrecover(
  says: verify recovers the signer with ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: cmp
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer ==
  says: verify compares the recovered address with the signer argument
  for:
  - evidence-2
  - justification
  - what
- id: msgsender
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself takes the caller from the appended address
  for:
  - evidence-1
  - what
- id: approve-hdr
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 111
  has: function approve(
  says: the direct approve header
  for:
  - action
  - what
- id: approve-guard
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 115
  has: require(_msgSender() == owner
  says: approve requires the caller to be the token owner or approved for all
  for:
  - notes
- id: approve-do
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 119
  has: _approve(to, tokenId);
  says: approve approves
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply at the block
  for:
  - what
- id: append
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call data gets the user address appended
  for:
  - evidence-1
  - what
- id: tradable-msgsender
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: contracts/ERC721Tradable.sol
  line: 91
  has: function _msgSender(
  says: the contract overrides _msgSender
  for:
  - evidence-1
- id: tf-hdr
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 151
  has: function transferFrom(
  says: the direct transferFrom header
  for:
  - what
- id: tf-do
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 155
  has: _transfer(from, to, tokenId);
  says: transferFrom transfers
  for:
  - justification
  - what
- id: saa-hdr
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 134
  has: function setApprovalForAll(
  says: the direct setApprovalForAll header
  for:
  - what
- id: saa-do
  source: '0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the operator approval for the caller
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
- who: r-0x21c4c44b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed meta-transaction stops for a user with real code; the user''s direct
    calls remain.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: emt-body lines 33-67 verify then self-call with the user appended; verify-body/cmp show ecrecover compared with signer; approve/transferFrom/setApprovalForAll checks; no1271 absent; supply 0"
  claims: "5abefd031cf0e400e86edf61c80878dffff1e55f7d4d2e7d92a95cfc7468c739"
related: []
---

## What happens

executeMetaTransaction recovers with ecrecover, compares with userAddress, then calls any function of the contract as that user; no ERC-1271 selector. With real code in the account this stops; direct approve, transferFrom and setApprovalForAll calls still work. Supply reads 0.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803#code) verifies the signature, then calls this contract with the signed call and the user appended.
- [verify](https://etherscan.io/address/0x21c4c44bb5a19aad6000eaae4ac16e6f84cdb803#code) recovers with ecrecover and compares the result with the signer.

## Reviewer notes

### Mechanism

emt-body and verify-body show the ecrecover check; verify-hdr shows the verify function header; verify-useraddress shows userAddress passed as the signer; cmp shows the comparison; selfcall and msgsender show the user as caller; approve-do shows the direct call; no1271 shows the selector absent. append and tradable-msgsender show the user as caller of any signed call; tf-do and saa-do show the other direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no1271: the 1626ba7e selector is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
