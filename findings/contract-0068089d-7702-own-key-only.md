---
id: contract-0068089d-7702-own-key-only
format: 2
title: This account's batch logic stops working if the account takes it as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account this logic as real code; its own signatures then stop
  counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0068089d93f9de3e473f592a0a3539d2d1cb1bf8'
  code: bytecode
  code_url: https://etherscan.io/address/0x0068089d93f9de3e473f592a0a3539d2d1cb1bf8#code
  copies: 53
  family: '0xa4c36b3b05ae5e053da5f517e169a5c8e8cf76fc966e2e02dbfa1b4b0542632b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the funds out first, before giving this account real code.
evidence_level: bytecode
checks:
- id: delegation
  code: '0x0068089d93f9de3e473f592a0a3539d2d1cb1bf8'
  is: delegation
  target: '0x36d098ba5fff034332fcafc53366354343e735ae'
  says: the account is an EIP-7702 delegation to the batch logic
  for:
  - action
  - justification
  - what
  - whose
- id: dispatch
  bytecode: '0x36d098ba5fff034332fcafc53366354343e735ae'
  has: 608060405260043610610033575f3560e01c806329113bc8146100375780636171d1c914610087578063affed0e01461009c57
  says: the logic knows only hotWallet(), execute and nonce(); any other call reverts
  for:
  - notes
- id: ecrecover
  bytecode: '0x36d098ba5fff034332fcafc53366354343e735ae'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: self-only
  bytecode: '0x36d098ba5fff034332fcafc53366354343e735ae'
  has: 836001600160a01b0316816001600160a01b0316146101a15760405162461bcd60e51b815260206004820152601a60248201527f454950373730323a20696e76616c6964207369676e6174757265
  says: 'the recovered address is compared with the account''s own address and the call reverts with ''EIP7702:
    invalid signature'' otherwise'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  call: '0x0068089d93f9de3e473f592a0a3539d2d1cb1bf8'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0068089d93f9de3e473f592a0a3539d2d1cb1bf8'
  reverts_with: 'EIP7702: invalid signature'
  says: even a call from the account itself needs a signature that recovers to the account
  for:
  - evidence-1
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0068089d93f9de3e473f592a0a3539d2d1cb1bf8'
  is: '7453870095000'
  says: the account holds about 0.0000075 ETH
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0068089d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-20), candidate (bytecode only): the account is an EIP-7702
    delegation to batch logic 0x36d098ba whose execute runs a batch only when the signature recovers to the account
    itself, with no ERC-1271 path; it breaks only if the account takes real code. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the delegated batch logic runs only on a signature recovering to the account itself, with no other path, and the account holds ETH that real code would lock. PQ-20 at INFORMATIONAL with funds-locked impact, candidate on bytecode evidence."
  claims: "ee7e06a8373a93f0bd39056c52c7a86e5404f42f7326c09621a64dd57614bdd5"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks: execute compares the recovery with ADDRESS and even a self-call with a bad signature reverts; only three selectors exist; the ETH balance is read."
  claims: "488d30a03a93f88a524a6e9d98d7e4372d4f07d08fd5bd53734dccfe3f6970ae"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode of 0x36d098ba at the block: only 3 selectors, ADDRESS at 0xbf compared at 0x13c, all-gas STATICCALL at 0x49b, no CALLER; the self-call check reverts 'EIP7702: invalid signature'."
  claims: "72775ec7c2751a920af6865f6983257ae0ae9018c6b2899dc723b3f35eb80cef"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (6 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "d42057419ef629d0b02c03132543e04a67c31ef5a0e8002464d6be00516579c6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 33 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "6d39f000f44ce51c3c7ce44d2d52da4a0bbb361cc29f0ed1cad2dce75770ca7c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 53, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "04a11d7fbcf8d3f0d10e9cf9eb0837fda2e4a6150196e3be6f648bc92ab2e310"
related: []
---

## What happens

This account delegates to logic that runs a batch of calls only when a signature recovers to the account's own address. If the account takes this logic as real code, its signatures stop counting and what it holds is locked; an EIP-7702 delegation keeps working.

## Evidence

- The [batch logic](https://etherscan.io/address/0x36d098ba5fff034332fcafc53366354343e735ae#code) compares the recovered address with the account's own and reverts otherwise, even for a call from the account itself.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0x36d098ba. That code has three functions: hotWallet() (a getter returning a constant address), nonce() (slot 0) and execute((address,uint256,bytes)[],bytes). execute hashes the stored nonce with the packed calls, recovers the 65-byte signature through the ecrecover precompile with all remaining gas (offset 0x485-0x49b), compares the result with ADDRESS (pushed at 0xbf, compared at 0x13c) and reverts with 'EIP7702: invalid signature' on a mismatch. On a match it increments the nonce and makes each call, using the whole balance when the value is the maximum. There is no msg.sender bypass, no ERC-1271 path and no stored key: the only signer is the account itself. Under EIP-8151 an account with real code no longer recovers, so execute always reverts, and EIP-3607 stops it sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 54 addresses run this code.
- Ruled out: an ERC-1271 or second-key path: the code has no isValidSignature selector, no stored signer and no CALLER check (dispatch, self-only).
- Ruled out: a fixed gas amount for the recovery: the precompile gets all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 while the account stays delegated.
- Ruled out: the hotWallet constant 0x976c924d816d31c476c7912c81322dc2adc7240b: it is only returned by its getter; execute does not use it.
- Ruled out: unpriced tokens: only the ETH balance was read; no claim is made that the account holds nothing else.
- Copies (#3670): 53 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 54 -> 33, in use (#3670).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 33 -> 53, every account on the delegate at the block (#4188).
