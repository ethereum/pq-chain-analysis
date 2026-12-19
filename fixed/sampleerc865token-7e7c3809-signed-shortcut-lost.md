---
id: sampleerc865token-7e7c3809-signed-shortcut-lost
format: 2
title: Signed transfers stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder's signature is judged by recovery alone; if the holder moves to real code the direct transfer
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc'
  name: SampleERC865Token
  code: verified
  code_url: https://etherscan.io/address/0x7e7c38091a6202539d3e9a06769110eb6fcb75bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Send tokens with a direct transfer, not a signed one, before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc'
  fn: totalSupply()(uint256)
  is: '42000000000000000000000000'
  says: total supply reads 42000000000000000000000000
  for:
  - what
- id: signed
  call: '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0x66b22a0849d2b9fa87c51a5778f7c49324289ac523870f46f78d0ca1cf4cd86a52ba963c3cbcb6578c889bff46a10c30b87c3a69baeeb15af3fdd597c80dcafa1c'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '0'
  - '1'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc':
      stateDiff:
        '0x723077b8a1b173adc35e5f0e7e3662fd1208212cb629f9c128551ea7168da722': '0x0000000000000000000000000000000000000000000000000000000000000539'
  is: 'true'
  says: a signed transfer from a throwaway key with a balance set by override is accepted
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0x66b22a0849d2b9fa87c51a5778f7c49324289ac523870f46f78d0ca1cf4cd86a52ba963c3cbcb6578c889bff46a10c30b87c3a69baeeb15af3fdd597c80dcafa1c'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '0'
  - '1'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc':
      stateDiff:
        '0x723077b8a1b173adc35e5f0e7e3662fd1208212cb629f9c128551ea7168da722': '0x0000000000000000000000000000000000000000000000000000000000000539'
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the same call with ERC-1271-answering code at that key is accepted too
  for:
  - evidence-1
  - justification
  - what
- id: wrongnonce
  call: '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0x66b22a0849d2b9fa87c51a5778f7c49324289ac523870f46f78d0ca1cf4cd86a52ba963c3cbcb6578c889bff46a10c30b87c3a69baeeb15af3fdd597c80dcafa1c'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '0'
  - '2'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc':
      stateDiff:
        '0x723077b8a1b173adc35e5f0e7e3662fd1208212cb629f9c128551ea7168da722': '0x0000000000000000000000000000000000000000000000000000000000000539'
  reverts: true
  says: the same signature with another nonce is refused, so the signature decides which account pays
  for:
  - justification
  - what
- id: no1271
  selector: '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 selector
  for:
  - justification
  - what
- id: direct
  call: '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc':
      stateDiff:
        '0x723077b8a1b173adc35e5f0e7e3662fd1208212cb629f9c128551ea7168da722': '0x0000000000000000000000000000000000000000000000000000000000000539'
  is: 'true'
  says: a direct transfer from the same key succeeds
  for:
  - action
  - justification
  - what
- id: name
  source: '0x7e7c38091a6202539d3e9a06769110eb6fcb75bc'
  file: SampleERC865Token.sol
  line: 568
  has: contract SampleERC865Token is ERC865Token {
  says: the contract is declared SampleERC865Token
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence). The refuter was unsure about the missing EIP-8151
    replay and the empty contract name; the reviewer re-reads the header facts.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed, stub, wrongnonce, no1271, direct, supply and name checks back every sentence; source lines 307-334 of transferPreSigned recover and use nonce, no pause or ERC-1271 path."
  claims: "d291b897ff0b7d682230b0e18931d8496c7078de4c732bc277530073e1fd5806"
related: []
---

## What happens

A signed transfer is accepted when the signature is the holder's, even if that account holds ERC-1271 code. The code has no ERC-1271 interface. A direct transfer still works. Total supply reads 42000000000000000000000000.

## Evidence

- [Contract code](https://etherscan.io/address/0x7e7c38091a6202539d3e9a06769110eb6fcb75bc#code): a signed transfer from a key with a balance is accepted, with or without ERC-1271 code at that key.

## Reviewer notes

### Mechanism

signed and stub: the same signed transfer succeeds for a throwaway key with a balance set by override, with and without ERC-1271-answering code at that key. wrongnonce: the same signature with another nonce reverts, so the signature picks the account. no1271: the runtime has no ERC-1271 selector. direct: transfer works from that key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no1271 shows the selector is absent from the runtime.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
