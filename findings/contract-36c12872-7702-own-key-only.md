---
id: contract-36c12872-7702-own-key-only
format: 2
title: TSmart 7702 account's funds lock if it takes its account logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36c12872c10637d7a8d9f4d12ba2d44b3e65e9ec'
  code: bytecode
  code_url: https://etherscan.io/address/0x898fdb23cf1b4ac89718f711348f2a571f13b30f#code
  copies: 10
  family: '0x265bef8872df544bcb5c35f4ea7d21b15398c53f37e1b72ed6e5e563b9fa1303'
value:
  usd: 1051
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic that accepts another key, before this account takes
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x36c12872c10637d7a8d9f4d12ba2d44b3e65e9ec'
  is: delegation
  target: '0x898fdb23cf1b4ac89718f711348f2a571f13b30f'
  says: the account's code is an EIP-7702 delegation to the verified TSmartAccount7702 logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x36c12872c10637d7a8d9f4d12ba2d44b3e65e9ec'
  is: 155
  says: 'the account has a nonce of 155: an EOA in use'
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36c12872c10637d7a8d9f4d12ba2d44b3e65e9ec'
  is: '570872945870468679'
  says: the account's ETH balance
  for:
  - evidence-2
  - what
- id: raw
  source: "0x37143270497cf373c358f9e2c05233a285dc87e1"
  file: TSmartAccount7702.sol
  line: 2924
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: a signature counts only if it recovers to the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uop
  source: "0x37143270497cf373c358f9e2c05233a285dc87e1"
  file: TSmartAccount7702.sol
  line: 4344
  has: if (!_rawSignatureValidation(userOpHash, userOp.signature)) {
  says: validateUserOp rejects a user operation whose signature fails the own-key check
  for:
  - action
  - evidence-1
  - what
- id: exec
  source: "0x37143270497cf373c358f9e2c05233a285dc87e1"
  file: TSmartAccount7702.sol
  line: 4303
  has: require(msg.sender == ENTRY_POINT || msg.sender == address(this), Unauthorized(msg.sender));
  says: execute accepts only the EntryPoint or the account itself
  for:
  - what
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000898fdb23cf1b4ac89718f711348f2a571f13b30f0000000000000000000000000000000000000000000000000000000000000945000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000009990000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xe5ececd9d799dc01aae380496eb78d4c7140a5f36b8a2716bb680d283f8318c2"
  says: "the delegate's code, its 2 immutable words zeroed, hashes to this"
  for: [action, evidence-1, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000037143270497cf373c358f9e2c05233a285dc87e10000000000000000000000000000000000000000000000000000000000000945000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000009990000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xe5ececd9d799dc01aae380496eb78d4c7140a5f36b8a2716bb680d283f8318c2"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, justification, what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36c12872, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to TSmartAccount7702 (verified): its logic accepts only a signature
    recovering to the account''s own address; execute and deployDeterministic admit only the EntryPoint or the account
    itself; no stored key, no ERC-1271 branch. Re-rated LOW -> INFORMATIONAL PQ-20, funds-locked (holds about 0.57
    ETH; an account that takes this logic as real code locks it). In use: nonce 155, last called at block 26,054,677.
    13 other addresses run the same code as rows of their own. Refuter agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _rawSignatureValidation requires recovered == address(this) (TSmartAccount7702.sol:2924); account delegates to that logic, nonce 155, 0.57 ETH; execute only EntryPoint/self"
  claims: "5ccb65536c3a6a0375185d801e62f5d45972b20cabea998569358efa94a5c4b8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 10, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "624f7be2fa21442f6c3c1f6435566fb5e7bae9e9c1380cd6fb4a0fa3a9e6c911"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate has no verified source of its own; its code hashes to the same value as the verified contract the lines are read at. The issue, rating and other claims hold."
  claims: "61a8e6d86f9afee2ca1ab113aaacf81627d7c8d2caf8b4fa7122fa140c2c71e5"
related: []
---

## What happens

This account runs TSmart account logic, which accepts a signature only when it recovers to the account's own address. If the account takes this logic as real code, its own signatures stop counting and it cannot send transactions, so the ETH it holds is locked; the EIP-7702 delegation keeps working.

## Evidence

- [The logic](https://etherscan.io/address/0x37143270497cf373c358f9e2c05233a285dc87e1#code) accepts a user operation only if its signature recovers to the account's own address.
- [The account](https://etherscan.io/address/0x36c12872c10637d7a8d9f4d12ba2d44b3e65e9ec) delegates to that logic, has sent 155 transactions and holds about 0.57 ETH.

## Reviewer notes

### Mechanism

validateUserOp (lines 4325-4362) is callable only by the EntryPoint (0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108 at the block) and returns 1 unless _rawSignatureValidation passes. SignerEIP7702._rawSignatureValidation (lines 2919-2925) recovers the signature with ECDSA and requires the recovered address to equal address(this). isValidSignature (ERC-7739, lines 4164-4174) uses the same check. execute and deployDeterministic (lines 4302-4305, 4376) accept only the EntryPoint or the account itself. Once the account has real code, EIP-8151 makes the recovery of its own address return nothing, and EIP-3607 stops it sending transactions itself, so neither path moves its funds. While it stays an EIP-7702 delegation, recovery still works.

### Checks

- Etherscan shows source for the delegate 0x898fdb23cf1b4ac89718f711348f2a571f13b30f only as a Similar Match of 0x37143270497cf373c358f9e2c05233a285dc87e1, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- Header facts: this address alone, at block 26,438,999; 10 accounts delegate to this code.
- Ruled out: a stored owner or second key: the logic has none; the only key is address(this) (lines 2919-2925).
- Ruled out: an ERC-1271 path for the account with code: isValidSignature checks the same own-key recovery (lines 4164-4180).
- Ruled out: the address not in use: nonce 155 and 0.57 ETH at the block, last called at block 26,054,677 per the dossier.
- Ruled out: the 13 other addresses running this logic are their own rows; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 14 -> 10, every account on the delegate at block 26,438,999 (#3670).
- 2026-12-27: code facts corrected (#5760): the delegate has no verified source of its own on Ethereum. Nothing else changes.
