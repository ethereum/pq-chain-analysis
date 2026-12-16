---
id: wlnft-launchpass-a9ffdac1-signed-shortcut-lost
format: 2
title: Signed relayed calls recover with ecrecover for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path recovers with ecrecover; the holder's direct setApprovalForAll call returns.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  name: WLNFT_LaunchPass
  code: verified
  code_url: https://etherscan.io/address/0xa9ffdac1216efbedbea071f1b09329bfab240ae7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7dbf304559293bdccac7cb18cb69375719b5e1cc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/WLNFT_LaunchPass.sol
  line: 12
  has: contract WLNFT_LaunchPass is ERC721Tradable {
  says: the contract is declared as WLNFT_LaunchPass
  for:
  - name
- id: emt-hdr
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: executeMetaTransaction is declared here
  for:
  - what
- id: emt-verify
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction passes userAddress to verify
  for:
  - what
- id: verify-hdr
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 89
  has: function verify(
  says: verify is declared here
  for:
  - evidence-1
- id: verify-whole
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: ecrecover(
  says: the whole of verify recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: verify-cmp
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the signer argument is compared with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: executeMetaTransaction calls the contract itself
  for:
  - what
- id: self-append
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the call data carries userAddress at its end
  for:
  - what
- id: ctx-if
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: msgSender branches on the contract calling itself
  for:
  - what
- id: ctx-load
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 17
  has: mload(add(array, index)),
  says: msgSender reads the last 20 bytes of the call data
  for:
  - what
- id: ctx-override
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: contracts/ERC721Tradable.sol
  line: 99
  has: return ContextMixin.msgSender();
  says: _msgSender returns msgSender of ContextMixin
  for:
  - what
- id: twin-hdr
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 134
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: setApprovalForAll is declared here
  for:
  - what
- id: twin-act
  source: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: it records the approval under _msgSender()
  for:
  - what
- id: no-1271
  bytecode: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no 1626ba7e
  for:
  - evidence-2
- id: no-1271-sel
  selector: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code holds no isValidSignature(bytes32,bytes) selector
  for:
  - evidence-2
- id: signed-ok
  call: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x3b328271F38a60a3A0b667603d77F45F5e075103'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x42209dccfd72d6f5e045bd96fc7806b77c33fe680a2e14d799735a98a17b7b64'
  - '0x2e703b857ab3746159c203c05b468ca87970abe07a0b5626b874db8234e57f84'
  - 27
  is: 0x
  says: 'a throwaway key''s signature over setApprovalForAll is accepted: the call returns'
  for:
  - what
- id: signed-bad
  call: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x3b328271F38a60a3A0b667603d77F45F5e075103'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x42209dccfd72d6f5e045bd96fc7806b77c33fe680a2e14d799735a98a17b7b00'
  - '0x2e703b857ab3746159c203c05b468ca87970abe07a0b5626b874db8234e57f84'
  - 27
  reverts_with: Signer and signature do not match
  says: the same call with sigR changed reverts
  for:
  - what
- id: owner-of
  call: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x7dbf304559293bDcCAC7cb18Cb69375719B5e1Cc'
  says: token 1 is held by this address
  for:
  - what
- id: holder-direct
  call: '0xa9ffdac1216efbedbea071f1b09329bfab240ae7'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0x7dbf304559293bDcCAC7cb18Cb69375719B5e1Cc'
  is: []
  says: the holder's direct setApprovalForAll call returns
  for:
  - justification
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
- who: r-0xa9ffdac1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed path recovers with ecrecover; the holder''s direct setApprovalForAll
    call returns.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:89-105) compares signer == ecrecover(; no 1626ba7e; signed-ok accepted at the block; holder's direct setApprovalForAll (ERC721.sol:134-137) returns."
  claims: "f08b05dba1db804e97b035388a59660d43c343ca786307d16abe681723182ce5"
related: []
---

## What happens

executeMetaTransaction compares userAddress with the ecrecover result. It then calls itself with userAddress appended, and the sender function reads that address. The holder's direct setApprovalForAll call returns. A throwaway key's signature is accepted; a changed sigR reverts.

## Evidence

- [verify](https://etherscan.io/address/0xa9ffdac1216efbedbea071f1b09329bfab240ae7#code) compares the signer with the ecrecover result.
- [The runtime code](https://etherscan.io/address/0xa9ffdac1216efbedbea071f1b09329bfab240ae7#code) holds no 1626ba7e selector.

## Reviewer notes

### Mechanism

emt-verify and verify-whole: verify recovers with ecrecover and verify-cmp compares it with userAddress. self-call, self-append, ctx-if, ctx-load, ctx-override: the call runs with userAddress as sender. twin-hdr, twin-act, holder-direct: the holder's own call. signed-ok, signed-bad: a valid and a changed signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 and no-1271-sel read no such selector in the runtime code; verify-whole shows the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
