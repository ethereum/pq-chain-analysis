---
id: connectclubrootevents-b3f8dcde-signed-shortcut-lost
format: 2
title: ConnectClubEvents relayed calls stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the signed relay, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  name: ConnectClubRootEvents
  code: verified
  code_url: https://etherscan.io/address/0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users that the relayed call stops once their account takes real code; direct calls to the same functions
  keep working.
evidence_level: source
checks:
- id: meta-fn
  selector: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code exposes the meta-transaction entry point
  for:
  - evidence-1
  - what
- id: meta-public
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: contracts/common/NativeMetaTransaction.sol
  line: 38
  has: ) public payable returns (bytes memory) {
  says: any relayer can submit a signed meta-transaction and pay its gas
  for:
  - evidence-1
  - what
- id: meta-verify
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 45
  - 48
  has: verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match"
  says: the meta-transaction must carry a valid signature of the named user
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 95
  - 103
  has: signer == ecrecover(
  says: the named user is recovered with ecrecover from the typed message hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typed-hash
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: contracts/common/EIP712Base.sol
  line: 73
  has: abi.encodePacked("\x19\x01", getDomainSeperator(), messageHash)
  says: the signed digest is an EIP-712 typed message
  for:
  - evidence-1
  - what
- id: domain-live
  call: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  fn: getDomainSeperator()(bytes32)
  is: '0x539e0e782a629e841e5945b23a99bf14f817385b5f61dd73b80abc142e7b9e9c'
  says: the EIP-712 domain separator is set, so the relay path is live
  for:
  - what
- id: self-call
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: contracts/common/NativeMetaTransaction.sol
  line: 61
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the contract itself with the user address appended
  for:
  - evidence-1
  - what
- id: sender-self
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: contracts/common/ContextMixin.sol
  lines:
  - 10
  - 18
  has: if (msg.sender == address(this)) {
  says: a self-call reads the sender from the end of its calldata
  for:
  - evidence-1
  - what
- id: sender-direct
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: contracts/common/ContextMixin.sol
  lines:
  - 20
  - 21
  has: '} else { sender = msg.sender;'
  says: any other call uses its caller as the sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: contracts/root/RootToken/RootMintableERC1155.sol
  line: 109
  has: return ContextMixin.msgSender();
  says: the token takes its sender from the context mixin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  fn: setApprovalForAll(address,bool)
  says: the code has the direct operator approval function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  line: 104
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: operator approval is set for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-fn
  selector: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  fn: safeTransferFrom(address,address,uint256,uint256,bytes)
  says: the code has the direct token transfer function
  for:
  - evidence-2
  - what
- id: transfer-body
  source: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  file: '@openzeppelin/contracts/token/ERC1155/ERC1155.sol'
  lines:
  - 124
  - 126
  has: from == _msgSender() || isApprovedForAll(from, _msgSender()),
  says: a direct caller moves its own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name-call
  call: '0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146'
  fn: name()(string)
  is: ConnectClubEvents
  says: the token's name is ConnectClubEvents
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
- who: r-b3f8dcde, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ConnectClubEvents (verified source): executeMetaTransaction is a public relayed call that recovers
    the named user with ecrecover over the EIP-712 typed hash and requires the recovered address to match, while
    safeTransferFrom and setApprovalForAll act for _msgSender() on a direct call; under EIP-8151 the relayed path
    stops for users whose accounts take real code (an EIP-7702 delegation keeps working) and direct calls stay open.
    Migration notice, PQ-19, INFORMATIONAL: nothing is locked, the contract holds $0. Neither ERC-1271 selector
    is in the code, the EIP-712 domain separator is set so the path is live, and the address is not a proxy. Refuter
    agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ConnectClubEvents' relayed call recovers the named user with ecrecover and requires it to match, while direct calls use _msgSender() as msg.sender; no ERC-1271 selector."
  claims: "8240556665cb8e4f00a9ee0c690b622e104cfc0afc9ab3f7294613b882c74a07"
related: []
---

## What happens

The ConnectClubEvents token lets a user transfer tokens or approve an operator through an EIP-712 signed meta-transaction relayed by anyone, or by a direct call. A user whose account takes real code loses only the relayed path; an EIP-7702 delegation still works, and direct calls remain open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146#code) recovers the named user with ecrecover and requires the recovered address to match; it never asks the user's account.
- [safeTransferFrom](https://etherscan.io/address/0xb3f8dcde82ec53f98fd40d18a8e723a3a57df146#code) and setApprovalForAll act for the caller without a signature, so the direct call still works.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds a MetaTransaction from the nonce, the named user and the function calldata, and requires verify() (lines 88-104) to return true. verify() requires the named user to be non-zero and compares it with ecrecover over the EIP-712 typed hash of the meta-transaction (EIP712Base.toTypedMessageHash, line 66). It then bumps the user's nonce and calls address(this) with the function calldata plus the user address appended (lines 60-62). ContextMixin.msgSender() (ContextMixin.sol, lines 10-23) returns that appended address when msg.sender is the contract itself, and msg.sender otherwise; RootMintableERC1155._msgSender() (line 109) uses it, so the relayed call acts as the user. setApprovalForAll (ERC1155.sol, line 104) and safeTransferFrom (lines 124-128) use _msgSender(), so the same acts can be called directly by the user. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so verify() is false and executeMetaTransaction reverts; a direct call recovers nothing. No ERC-1271 path exists: both isValidSignature selectors are absent from the bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a user with real code: no isValidSignature call in the source, and both selectors are absent from the bytecode.
- Ruled out: another signed function left out: the verified source has one ecrecover call, in NativeMetaTransaction.verify; no other function recovers a signature.
- Ruled out: a fixed gas amount given to the precompile: ecrecover is the Solidity built-in call, which forwards the available gas; no assembly call with a fixed gas is in the code.
- Ruled out: a signature another party holds and checks later (PQ-15, not a notice): executeMetaTransaction verifies the signature and uses it in the same call, so nothing is left pending.
- Ruled out: an unused implementation or a copy: the address is not a proxy and no DELEGATECALL is in the code; its verified source has a constructor that sets the roles and the EIP-712 domain at deployment; the dossier lists no other copy of its code.
- Ruled out: a dormant path: executeMetaTransaction is public with no pause or flag, and the EIP-712 domain separator is set at the block, so the relay is live.
- Ruled out: a replay under EIP-8151 alone on this contract: the dossier holds no replay or recovery record for this address, and nothing in the code fixes a gas amount.
- Ruled out: a signature replay: the recovered address must equal the named user and the nonce is incremented before the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
