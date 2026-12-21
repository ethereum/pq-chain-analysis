---
id: creature-a025eed5-signed-shortcut-lost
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
  address: '0xa025eed5b1213e37085b0f12026145436145c952'
  name: Creature
  code: verified
  code_url: https://etherscan.io/address/0xa025eed5b1213e37085b0f12026145436145c952#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6564ced5696cfc6eddcac70cb1a3c131ea7ac008'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/Creature.sol
  line: 11
  has: contract Creature is ERC721Tradable {
  says: the contract is declared as Creature
  for:
  - name
- id: emt-hdr
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: executeMetaTransaction is declared here
  for:
  - what
- id: emt-verify
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction passes userAddress to verify
  for:
  - what
- id: verify-hdr
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 89
  has: function verify(
  says: verify is declared here
  for:
  - evidence-1
- id: verify-whole
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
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
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the signer argument is compared with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: executeMetaTransaction calls the contract itself
  for:
  - what
- id: self-append
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the call data carries userAddress at its end
  for:
  - what
- id: ctx-if
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: msgSender branches on the contract calling itself
  for:
  - what
- id: ctx-load
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 17
  has: mload(add(array, index)),
  says: msgSender reads the last 20 bytes of the call data
  for:
  - what
- id: ctx-override
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/ERC721Tradable.sol
  line: 106
  has: return ContextMixin.msgSender();
  says: _msgSender returns msgSender of ContextMixin
  for:
  - what
- id: twin-hdr
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 134
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: setApprovalForAll is declared here
  for:
  - what
- id: twin-act
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: it records the approval under _msgSender()
  for:
  - what
- id: no-1271
  bytecode: '0xa025eed5b1213e37085b0f12026145436145c952'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no 1626ba7e
  for:
  - evidence-2
- id: no-1271-sel
  selector: '0xa025eed5b1213e37085b0f12026145436145c952'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code holds no isValidSignature(bytes32,bytes) selector
  for:
  - evidence-2
- id: signed-ok
  call: '0xa025eed5b1213e37085b0f12026145436145c952'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xC40a4c5051E76FCF993992aF85Fa15d3008CED3B'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xe346b0c264ce570ad18ac12ce46914c501d495fd2a921292efcf832c49dfd57e'
  - '0x01f412ea83aa3ba5037a604473f5835b5803385bbaed9bb7db6472e44b931536'
  - 28
  is: 0x
  says: 'a throwaway key''s signature over setApprovalForAll is accepted: the call returns'
  for:
  - what
- id: signed-bad
  call: '0xa025eed5b1213e37085b0f12026145436145c952'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xC40a4c5051E76FCF993992aF85Fa15d3008CED3B'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xe346b0c264ce570ad18ac12ce46914c501d495fd2a921292efcf832c49dfd500'
  - '0x01f412ea83aa3ba5037a604473f5835b5803385bbaed9bb7db6472e44b931536'
  - 28
  reverts_with: Signer and signature do not match
  says: the same call with sigR changed reverts
  for:
  - what
- id: owner-of
  call: '0xa025eed5b1213e37085b0f12026145436145c952'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x6564cEd5696cFc6eDdCAC70Cb1a3C131ea7aC008'
  says: token 1 is held by this address
  for:
  - what
- id: holder-direct
  call: '0xa025eed5b1213e37085b0f12026145436145c952'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0x6564cEd5696cFc6eDdCAC70Cb1a3C131ea7aC008'
  is: []
  says: the holder's direct setApprovalForAll call returns
  for:
  - justification
  - what
- id: emt-whole
  source: '0xa025eed5b1213e37085b0f12026145436145c952'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 67
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: the whole of executeMetaTransaction increases the user's nonce after verify
  for:
  - what
- id: nonce-read
  call: '0xa025eed5b1213e37085b0f12026145436145c952'
  fn: getNonce(address)(uint256)
  args:
  - '0xC40a4c5051E76FCF993992aF85Fa15d3008CED3B'
  is: '0'
  says: the throwaway account's nonce reads 0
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
- who: r-0xa025eed5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording only: title ''for accounts that take real code'' and ''the sender function'' are not backed
    by a check naming it; not blocking'
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed path recovers with ecrecover; the holder''s direct setApprovalForAll
    call returns.; the refuter was agree, with these remarks the reader accepted as wording or stated limits: wording
    only: title ''for accounts that take real code'' and ''the sender function'' are not backed by a check naming
    it; not blocking.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:89-105) compares signer == ecrecover with no 1271; setApprovalForAll (ERC721.sol:134-137) is the holder's direct twin; signed-ok/signed-bad and holder-direct read at the block."
  claims: "4924831850875960561368ddbbcd3759459e40090301ab8c23cfbd0dcefb6ae2"
related: []
---

## What happens

executeMetaTransaction compares userAddress with the ecrecover result. It then calls itself with userAddress appended, and the sender function reads that address. The holder's direct setApprovalForAll call returns. A throwaway key's signature is accepted; a changed sigR reverts.

## Evidence

- [verify](https://etherscan.io/address/0xa025eed5b1213e37085b0f12026145436145c952#code) compares the signer with the ecrecover result.
- [The runtime code](https://etherscan.io/address/0xa025eed5b1213e37085b0f12026145436145c952#code) holds no 1626ba7e selector.

## Reviewer notes

### Mechanism

emt-verify and verify-whole: verify recovers with ecrecover and verify-cmp compares it with userAddress. self-call, self-append, ctx-if, ctx-load, ctx-override: the call runs with userAddress as sender. twin-hdr, twin-act, holder-direct: the holder's own call. signed-ok, signed-bad: a valid and a changed signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 and no-1271-sel read no such selector in the runtime code; verify-whole shows the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
