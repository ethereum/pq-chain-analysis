---
id: contract-b583b8ba-7702-own-key-only
format: 2
title: Delegated account's signed calls stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065'
  code: bytecode
  code_url: https://etherscan.io/address/0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065#code
  copies: 5119
  family: '0x68baddb22924334ab6fdcc4770bd7c998189a356a5010edf4bf9416df01ede37'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065'
  is: delegation
  target: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  says: the account's code is an EIP-7702 delegation to 0x4ac4...0039
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
  - what
- id: nftname
  call: '0x26d85a13212433fe6a8381969c2b0db390a0b0ae'
  fn: name()(string)
  is: Ten Years Of Ethereum
  says: the token 0x26d8...b0ae is named Ten Years Of Ethereum
  for:
  - what
- id: nft
  call: '0x26d85a13212433fe6a8381969c2b0db390a0b0ae'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065'
  is: '0'
  says: the account holds 0 Ten Years Of Ethereum tokens
  for:
  - what
- id: own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x7d1c2e78000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a78f4b50e2859defe52f69b185b2ca7ca94ddd0bdd170ba2b92d9565e45b83263304600484758d89b24627bd5cd5a4a67e25af9d2e26bd767c05097c9c3614ee1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01004ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  is: 0x
  says: with the delegation placed at test account 0x7e5f...5bdf, execute to 0x...dEaD signed by that account's
    key for sender 0x...dEaD returned
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x7d1c2e78000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f18fbea636fb8a68c518bc5235ecd4a3d820882340f8537771e1bb1e102377db235ce4eea9c5997d94986a1cb2a692d319cca6a8768c3527884ae80540d870151c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01004ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  reverts_with: invalid sig
  says: the same execute signed by another key reverted with invalid sig
  for:
  - action
  - evidence-1
  - what
- id: othersender
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x7d1c2e78000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a78f4b50e2859defe52f69b185b2ca7ca94ddd0bdd170ba2b92d9565e45b83263304600484758d89b24627bd5cd5a4a67e25af9d2e26bd767c05097c9c3614ee1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01004ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  reverts_with: invalid sig
  says: the execute signed by the account's key for sender 0x...dEaD reverted with invalid sig when sent from 0x...bEEF
  for:
  - notes
- id: batchown
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x80bb1d48000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a78f4b50e2859defe52f69b185b2ca7ca94ddd0bdd170ba2b92d9565e45b83263304600484758d89b24627bd5cd5a4a67e25af9d2e26bd767c05097c9c3614ee1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01004ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  is: 0x
  says: the second signed entry (selector 0x80bb1d48) with an empty list, signed by the account's key, returned
  for:
  - notes
- id: batchother
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x80bb1d48000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f18fbea636fb8a68c518bc5235ecd4a3d820882340f8537771e1bb1e102377db235ce4eea9c5997d94986a1cb2a692d319cca6a8768c3527884ae80540d870151c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01004ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  reverts_with: invalid sig
  says: the second signed entry signed by another key reverted with invalid sig
  for:
  - notes
- id: ivsown
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01004ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature returned the ERC-1271 magic value for a signature by the account's key
  for:
  - notes
- id: ivsother
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01004ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: isValidSignature returned zero for a signature by another key
  for:
  - notes
- id: unknown
  call: '0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065'
  data: '0x12345678'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: method invalid
  says: a call to the account with an unknown selector from 0x...dEaD reverted with method invalid
  for:
  - notes
- id: gas
  bytecode: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  has: 5afa
  says: the logic's STATICCALL is preceded by GAS, forwarding all remaining gas
  for:
  - notes
- id: used
  tx: '0x4104221683a5bc90108078b2c5bd39db65b5f3eadcfceadeed75f298554babf0'
  to: '0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065'
  ok: true
  says: a transaction to the account succeeded
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-b583b8ba, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 1) delegating to unverified logic 0x4ac40fa1, which about 5,120 accounts
    run: its execute, batch entry and isValidSignature accept only the account''s own key. INFORMATIONAL PQ-20,
    liveness (holds nothing). Other named delegators 0x688223ef and 0x25a97b30 hold the same (0 ETH): copy hunt.
    Refuter agrees; card checked and stamped.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls with the delegation placed at a test account pass for the account's own key and revert with invalid sig for another key; the logic compares to ADDRESS and has no SLOAD."
  claims: "d09c91a1608c793cb151a25f7962714592e1da96bd5324e61da05f455032ab9f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5,119, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "105d3498dd6b0cdf1f6040bc0dba7698fc96e7bcbee8e5f0009d14e82bc1a7c9"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working under EIP-8151. Run as a test account's logic, it executed a call signed by that account's key and reverted on one signed by another key. The account holds 0 ETH and no Ten Years Of Ethereum token.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039#code) ran a call signed by the account's own key and reverted with invalid sig for another key.
- The [account](https://etherscan.io/address/0xb583b8ba4ce8c59dd8c7e5d9a6aefac41931d065) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039 (unverified). With that delegation placed at test account 0x7e5f...5bdf, execute (0x7d1c2e78) to 0x...dEaD returned when signed by that account's key for sender 0x...dEaD, and reverted with invalid sig when signed by another key or sent from 0x...bEEF. The second signed entry, selector 0x80bb1d48, returned with the account's key and reverted with invalid sig with another key. isValidSignature returned the ERC-1271 magic value for a signature by the account's key and zero for another key. The logic's STATICCALL is preceded by GAS.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,119 accounts delegate to this code.
- Ruled out: erc1271: the account's own isValidSignature returned the magic value for the account's key and zero for another key, so it rests on the same key.
- Ruled out: breaks-by-itself: the logic's STATICCALL is preceded by GAS, so the recovery gets all remaining gas.
- Ruled out: direct-path: a call to the account with an unknown selector from 0x...dEaD reverted with method invalid; execute signed by the account's key for 0x...dEaD reverted when sent from 0x...bEEF.
- Ruled out: unused-implementation: this is the delegating account itself, not the logic; a transaction to the account succeeded.
- Ruled out: value-whose: the account holds 0 ETH and 0 Ten Years Of Ethereum tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 5,120 -> 5,119, every account on the delegate at block 26,438,999 (#3670).
