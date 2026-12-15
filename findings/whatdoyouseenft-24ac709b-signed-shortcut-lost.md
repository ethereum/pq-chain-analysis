---
id: whatdoyouseenft-24ac709b-signed-shortcut-lost
format: 2
title: Signed meta-transactions stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signed meta-transaction stops for a user with real code; the direct approve and transferFrom calls
  remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  name: WhatDoYouSeeNFT
  code: verified
  code_url: https://etherscan.io/address/0x24ac709b199c1fd5e588e5852f8043a5ded59ee6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x289f9f9b2405dbf407bb8635bcaec8c35f0d8920'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve and transferFrom directly before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/cloudnft.sol
  line: 6
  has: contract WhatDoYouSeeNFT is
  says: the contract's name
  for:
  - name
- id: emt-hdr
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the signed entry header
  for:
  - what
- id: emt-body
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 67
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the signed entry verifies the signature against the user, then makes the call
  for:
  - justification
  - what
- id: verify-body
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: ecrecover(
  says: verify recovers with ecrecover
  for:
  - justification
  - what
- id: ecrec
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the recovery line
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the recovered address is compared with the user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: the signed call is made to this contract
  for:
  - evidence-2
  - what
- id: append
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the user is appended to the call data
  for:
  - evidence-2
  - what
- id: msgsender-ctx
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself reads the sender from the appended data
  for:
  - what
- id: msgsender-ovr
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: contracts/ERC721Tradable.sol
  line: 81
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender uses it
  for:
  - what
- id: approve-hdr
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 112
  has: function approve(
  says: the direct approve header
  for:
  - action
  - what
- id: approve-do
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 121
  has: _approve(to, tokenId);
  says: the direct call approves
  for:
  - action
  - justification
  - what
- id: transfer-hdr
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 150
  has: function transferFrom(
  says: the direct transferFrom header
  for:
  - action
  - what
- id: transfer-do
  source: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: _transfer(from, to, tokenId);
  says: the direct call transfers
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x24ac709b199c1fd5e588e5852f8043a5ded59ee6'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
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
- who: r-0x24ac709b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed meta-transaction stops for a user with real code; the direct approve
    and transferFrom calls remain.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: emt-body/verify-body/ecrec/cmp (NativeMetaTransaction.sol:33-105) show ecrecover compared to the user, relay/append the user-appended call, no1271 the absent selector; every sentence is backed."
  claims: "f9e5757c1a8f65bf7075d0868886eb1db42fd08fe9526f6b3b20eeac4e85135d"
related: []
---

## What happens

executeMetaTransaction recovers a signer with ecrecover and requires it to equal the user. It then calls this contract with the user appended, so any function runs as that user. The holder's direct approve and transferFrom calls do the same acts. No ERC-1271 selector is present.

## Evidence

- [verify](https://etherscan.io/address/0x24ac709b199c1fd5e588e5852f8043a5ded59ee6#code) compares the ecrecover result with the user.
- [executeMetaTransaction](https://etherscan.io/address/0x24ac709b199c1fd5e588e5852f8043a5ded59ee6#code) appends the user to the call it makes to this contract.

## Reviewer notes

### Mechanism

emt-body shows the signed entry; verify-body, ecrec and cmp show the ecrecover comparison; relay, append, msgsender-ctx and msgsender-ovr show the call made with the user appended; approve-do and transfer-do are the direct acts; no1271 shows the selector is absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: no1271 reads the selector absent from the runtime code; emt-body and verify-body contain no other recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
