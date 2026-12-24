---
id: contract-e6f87b8e-7702-own-key-only
format: 2
title: Swap bot account's funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; it can keep the delegation or move its
  funds first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  code: bytecode
  code_url: https://etherscan.io/address/0xe6f87b8eae04944d5209d0ba290e7067050b728b#code
  copies: 1
value:
  usd: 1455924
  whose: operator
  basis: held
activity:
  txs_90d: 56805
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds to an account with another key, before giving this account
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: delegation
  bytes: 23
  target: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  says: the account's code is an EIP-7702 delegation to the swap bot logic
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: 22
  says: the account has nonce 22
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: '499207954877667560'
  says: the account holds 0.50 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: '485708772771'
  says: the account holds 485,709 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: '485164619434'
  says: the account holds 485,165 USDC
  for:
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: '268627135591524190978'
  says: the account holds 268.6 WETH
  for:
  - evidence-3
- id: sel1271
  bytecode: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  has: 631626ba7e146108ee57
  says: the dispatcher routes isValidSignature (0x1626ba7e) to the signature check
  for:
  - evidence-1
  - what
- id: ecself
  bytecode: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  has: 602081039080840390855afa158015610a5f573d5f5f3e3d5ffd5b50506040517fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe001519150503073ffffffffffffffffffffffffffffffffffffffff82160361
  says: the precompile is called with all remaining gas and the recovered address is compared with the account's
    own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: opgate
  bytecode: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  has: 335f52806020525060405f205461
  says: the swap functions look the caller up in the operator mapping and revert if it is not set
  for:
  - evidence-2
  - what
  - whose
- id: swapto
  bytecode: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  has: 63128acb0860e01b5f5230600452
  says: each swap call to a pool names the account itself as recipient
  for:
  - evidence-2
  - what
- id: cbpay
  bytecode: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  has: 5f5f5f5f84415af1
  says: the only ETH the logic sends goes to the block's builder
  for:
  - evidence-2
  - what
- id: addop
  call: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  data: '0x9870d7fe0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023033000000000000000000000000000000000000000000000000000000000000'
  says: a plain address cannot add an operator; only the account itself can
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: r-selfonly-add
  bytecode: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  has: 333014610b7a57
  says: addOperator (0x9870d7fe) requires msg.sender == address(this)
  for:
  - what
- id: r-selfonly-rm
  bytecode: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  has: 333014610ce257
  says: 'removeOperator requires msg.sender == address(this): as real code nobody can remove an operator'
  for:
  - what
- id: r-guard
  bytecode: '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  has: 61052e816105296084358561013c56
  says: the swap's only price guard is calldata word 0x84, supplied by the calling operator (output*1e27/word -
    input >= 0)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e6f87b8e, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3, title, impact: the funds do not lock. As real code the account cannot send or sign, but
    its live operator 0x93df…e77b (a plain key, operators()=true, not removable once the account has code) still
    swaps every token with no signature, at a price it alone sets (calldata word 0x84): a call from it at the block
    swaps all 485,709 USDT for 92.3 WETH (~268.7 at market) and succeeds, so an operator holding a pool''s liquidity
    can take the value out. Card should say: as real code it can no longer  (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 22; 485,709 USDT, 485,165 USDC, 268.6 WETH, 0.50 ETH) delegated to an
    unverified swap-bot logic 0x3525...d1ff (bytecode evidence, candidate). isValidSignature accepts only an ECDSA
    recovery equal to the account itself; allow-listed operators can only swap through Uniswap V3 pools with output
    to the account and pay the builder; only the account adds or removes operators. Re-rated LOW -> INFORMATIONAL
    PQ-20 notice, impact funds-locked, whose operator. Refuter disagreed: it showed the live operator 0x93df...e77b
    sets the swap''s only price floor (calldata word 0x84) and argued impact should be liveness. Reader resolved:
    what-2 now says operators swap at a price floor they set and what-3 that the funds move only by operator swaps,
    with the refuter''s guard and self-only checks; impact stays funds-locked, since swap output returns to the
    account and only builder payments leave, so the holder has no exit (stated in ruled_out). Resubmitted ACCEPTED.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The deployed logic answers isValidSignature only when ECDSA recovers the account's own address. All 17 checks re-ran ok on the node at block 26,438,999."
  claims: "cd46c9278d5512586e7dc48713aea534a23723c4aea0745dbacd2e7844c270cb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "9315919fb3c769bb9aba476268702972e53a34a42a9b3abba9fb49a7596fa105"
related: []
---

## What happens

It runs swap bot logic through an EIP-7702 delegation, which keeps working. It accepts a signature only if ECDSA recovers itself; operators only swap, at a price floor they set. As real code it cannot sign, send or change operators: its funds lock, moved only by operator swaps.

## Evidence

- The [deployed logic](https://etherscan.io/address/0x3525f1c4ba12279747fb7f06a2291d406508d1ff#code) answers isValidSignature only when ECDSA recovers the account's own address.
- Allow-listed [operators](https://etherscan.io/address/0x3525f1c4ba12279747fb7f06a2291d406508d1ff#code) only swap into the account through Uniswap V3 pools; only the account itself adds an operator.
- The [account](https://etherscan.io/address/0xe6f87b8eae04944d5209d0ba290e7067050b728b) holds 485,709 USDT, 485,165 USDC, 268.6 WETH and 0.50 ETH, and has nonce 22.

## Reviewer notes

### Mechanism

The address is an EIP-7702 delegation to 0x3525...d1ff (unverified, 3,667 bytes, judged from its disassembly). The dispatcher has operators(address), isValidSignature (0x1626ba7e), addOperator (0x9870d7fe) and removeOperator (0xac8a584a); the fallback serves 0x0d1d0c8e and 0x8dea9fe2 (swaps) and 0xfa461e33 (uniswapV3SwapCallback), otherwise reverts. isValidSignature takes a 65-byte signature, rejects high s, calls the ecrecover precompile with all remaining gas and returns the magic value only when the result equals ADDRESS; nothing else is compared, and the code keeps no owner or signer, only the operator mapping. The swap functions require mapping[CALLER] (else revert 02) and an exact timestamp, call swap on the pool derived by CREATE2 from the Uniswap V3 factory with recipient ADDRESS, and may pay the block builder from the account's ETH, capped at its balance. The callback pays only a caller equal to the derived pool. addOperator and removeOperator require CALLER == ADDRESS (revert 03), so only a transaction the account's key sends to itself changes operators. Today the key moves funds by sending transactions or by ERC-1271 approvals. As real code ecrecover returns nothing for the account and EIP-3607 stops it sending, so the tokens and ETH have no exit.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: the only signature check is isValidSignature and it compares the recovered address with the account itself; the code stores no other signer (one mapping, of operators, who cannot sign for it).
- Ruled out: direct-path: operators only swap into the account (recipient ADDRESS) and pay builders from its ETH, capped at the balance; the callback pays only the derived pool; addOperator from a plain address reverts 03; the disassembly has no DELEGATECALL or SELFDESTRUCT.
- Ruled out: breaks-by-itself: the recovery forwards all gas; family replays under EIP-8151 alone succeed. The eip8151_self_real_code revert of 0x7435ecf9... is account 0x111f686f...dcd4, which at the block delegates to other code (0xfc6008ce...94ab); not cited.
- Ruled out: unused-implementation: this is a live account (nonce 22, holds 485,709 USDT, 485,165 USDC, 268.6 WETH); the family's other addresses are their own rows.
- Ruled out: conflict: the older card on this address rated it LOW; the reader's ruling makes own-key account logic an INFORMATIONAL notice with impact funds-locked.
- Ruled out: funds-locked vs liveness (refuter): operator 0x93df...e77b keeps swapping at a floor it sets (calldata 0x84), but output returns to the account and only builder payments leave: no holder exit (reader).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 5 -> 1 (#3670).
