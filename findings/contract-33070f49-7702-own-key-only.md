---
id: contract-33070f49-7702-own-key-only
format: 2
title: Delegating account's transfers stop if it moves to real code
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
  address: '0x33070f49728bdcbbfba836247c9f18e028bb57c5'
  code: bytecode
  code_url: https://etherscan.io/address/0x33070f49728bdcbbfba836247c9f18e028bb57c5#code
  copies: 14
  family: '0x21d9799576f8e0911ae30ed9632890baf14c5b89dba90a34af41e2ed75097791'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x33070f49728bdcbbfba836247c9f18e028bb57c5'
  is: delegation
  target: '0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1'
  says: the account's code is an EIP-7702 delegation to 0x8af0e573
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x33070f49728bdcbbfba836247c9f18e028bb57c5'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33070f49728bdcbbfba836247c9f18e028bb57c5'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
  - what
- id: cmp
  bytecode: '0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1'
  has: 3061024b610244856104e9565b8484610794565b6001600160a01b031614
  says: the logic compares the recovered signer with ADDRESS, the account itself
  for:
  - action
  - evidence-1
  - what
- id: ecr
  bytecode: '0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile at address 1
  for:
  - evidence-1
  - what
- id: xfer
  bytecode: '0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1'
  has: 63a9059cbb60e01b17
  says: the logic builds a call to a token's transfer(address,uint256)
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33070f49728bdcbbfba836247c9f18e028bb57c5'
  is: '0'
  says: the account holds no USDT
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33070f49728bdcbbfba836247c9f18e028bb57c5'
  is: '0'
  says: the account holds no USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33070f49, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Delegating account''s transfers stop if it moves to real code. This account runs unverified logic
    through an EIP-7702 delegation, which keeps working. Its token transfer runs only with a signature that recovers
    to the account itself. As real code its own key would recover nothing. It holds no ETH at the block. Filed INFORMATIONAL
    PQ-20 (7702-own-key-only), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the delegate compares the ecrecover result with ADDRESS before a token transfer; the account delegates to it, and no other signature path is stated."
  claims: "9e152c64e6b2b3c0f68ad0c82d6e75352ed9cde5a21c5f6a5ffc8da882623442"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: signed transfer recovers to ADDRESS only, four selectors enumerated, nonce 2, ETH USDT and USDC 0; no duplicate."
  claims: "e9390e3ffd60a898c315d0655a7bd7525b136da8dc4fa9217fea5ec6f446c4dd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 14, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "617a31dc291f7a51cf6582566bfb5a9b194dc05c8b197a4ef887a8d2f45dcfff"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. Its token transfer runs only with a signature that recovers to the account itself. As real code its own key would recover nothing. It holds no ETH at the block.

## Evidence

- [The logic](https://etherscan.io/address/0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1#code) calls ecrecover and requires the signer to be the account itself, then calls a token's transfer.
- [The account](https://etherscan.io/address/0x33070f49728bdcbbfba836247c9f18e028bb57c5) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1 (2,843 bytes, read from its disassembly). Its dispatcher has four selectors: 0x1d189b57 (a signed transfer taking a struct and a 65-byte signature), 0x5d00bb12 (nonce used?), 0xb35772eb (digest view) and 0xb70e36f0 (invalidateNonce, caller must be the account). The signed path checks a deadline and a nonce, hashes the message with the chain id and the account address, recovers the signer with ecrecover (STATICCALL to address 1) and reverts unless it equals ADDRESS. Then it calls transfer(address,uint256) on a token from the account. The code has one CALL, with value zero, no DELEGATECALL, and no ERC-1271 selector. As a delegation the account keeps recovering under EIP-8151. As real code, ecrecover returns nothing for it and EIP-3607 stops it sending.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 accounts delegate to this code.
- Ruled out: another key, owner or module: the dispatcher has four selectors and the only recovery is compared with ADDRESS.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the code.
- Ruled out: value at risk: the account holds 0 ETH, 0 USDT and 0 USDC at the block, and the registry's read of its 50 priced tokens found none; unpriced tokens were not read, so the impact is liveness.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 15 -> 14, every account on the delegate at block 26,438,999 (#3670).
