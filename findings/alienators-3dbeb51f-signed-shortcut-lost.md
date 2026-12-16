---
id: alienators-3dbeb51f-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed call recovers with ecrecover and compares with the named user; a direct setApprovalForAll
  exists.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  name: Alienators
  code: verified
  code_url: https://etherscan.io/address/0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x510f72fb3cc8afc4f042e44483b96f1c1053a8aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct setApprovalForAll call before the signing account takes real code.
evidence_level: source
checks:
- id: name-line
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/ERC721.sol
  has: contract Alienators is ContextMixin
  says: the contract declaration line
  line: 25
  for:
  - name
- id: exec-head
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/lib/meta-transactions/NativeMetaTransaction.sol
  has: function executeMetaTransaction(
  says: the signed relayed-call function header
  line: 31
  for:
  - evidence-1
  - what
- id: exec-body
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/lib/meta-transactions/NativeMetaTransaction.sol
  has: address(this).call(
  says: the function calls the contract itself with the user's address appended to the call data
  lines:
  - 31
  - 65
  for:
  - what
- id: verify-body
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/lib/meta-transactions/NativeMetaTransaction.sol
  has: ecrecover(
  says: verify recovers the signer with ecrecover
  lines:
  - 87
  - 103
  for:
  - evidence-1
  - justification
  - what
- id: verify-compare
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/lib/meta-transactions/NativeMetaTransaction.sol
  has: signer ==
  says: the recovered address is compared with the named signer
  line: 96
  for:
  - evidence-1
  - justification
  - what
- id: ctx-sender
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/lib/meta-transactions/ContextMixin.sol
  has: if (msg.sender == address(this)) {
  says: when the caller is the contract itself the sender is read from the end of the call data
  line: 11
  for:
  - notes
- id: msgsender-head
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/ERC721.sol
  has: function _msgSender()
  says: the contract's _msgSender override header
  line: 178
  for:
  - notes
- id: msgsender-ret
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/ERC721.sol
  has: return ContextMixin.msgSender();
  says: the override returns the mixin's sender
  line: 184
  for:
  - notes
- id: sa-head
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: function setApprovalForAll(address operator, bool approved)
  says: the direct setApprovalForAll header
  line: 136
  for:
  - action
  - evidence-2
- id: sa-act
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: it sets the approval for _msgSender()
  line: 137
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - what
- id: signed-pass
  call: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  data: '0x0c53c51c00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000a086c37fd11e40d72b5567cd7c684487686a72dbda56b69e004b123aea15bbfab867ad2bbff2ad1f0c447edf10fea04c19d0be07593aa1701ec7353048a5f7cad0000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a setApprovalForAll call signed by a throwaway key is accepted
  for:
  - what
- id: signed-bad
  call: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  data: '0x0c53c51c00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000a086c37fd11e40d72b5567cd7c684487686a72dbda56b69e004b123aea15bbfab867ad2bbff2ad1f0c447edf10fea04c19d0be07593aa1701ec7353048a5f7cad0000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: the same signature over a changed call reverts
  for:
  - what
- id: direct-pass
  call: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 0x
  says: the same setApprovalForAll call sent directly from that key's address is accepted
  for:
  - action
  - evidence-2
- id: append-line
  source: '0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d'
  file: contracts/lib/meta-transactions/NativeMetaTransaction.sol
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call data is joined with the user's address for the self-call
  line: 60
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
- who: r-0x3dbeb51f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed call recovers with ecrecover and compares with the named user;
    a direct setApprovalForAll exists.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves backed: executeMetaTransaction recovers with ecrecover and compares with signer (NativeMetaTransaction.sol:87-103, 96); direct setApprovalForAll acts on _msgSender() (ERC721.sol:137), accepted by call."
  claims: "9be7e550c529430e30d3c68f4b859e672c2a0e4456ee60115ee819c3c1784234"
related: []
---

## What happens

executeMetaTransaction recovers a signer with ecrecover, compares it with the named user, then calls the contract with the signed call data and that user. The runtime code does not contain the ERC-1271 selector. A throwaway key's signed setApprovalForAll is accepted; a changed call reverts.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d#code) recovers the signer with ecrecover and compares it with the named user.
- [setApprovalForAll](https://etherscan.io/address/0x3dbeb51fc77a3a5bfb3568b56327bad7e3c16f0d#code) sets the approval for _msgSender(); a direct call from the key's address is accepted.

## Reviewer notes

### Mechanism

exec-body shows the self-call with the user appended; ctx-sender, msgsender-head and msgsender-ret show _msgSender reading that user; sa-act uses _msgSender(). signed-pass and signed-bad show the signed path accepted for a valid signature and refused for a changed call; direct-pass shows the direct call accepted from the same address; no-1271 reads the runtime code for the ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
