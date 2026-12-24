---
id: contract-af8c4534-7702-own-key-only
format: 2
title: Delegated account's signed batches stop if it moves to real code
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
  address: '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  code: bytecode
  code_url: https://etherscan.io/address/0xaf8c45345e79da97dd41db5fe04d13ad4beb1640#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: delegation
  target: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  says: the account's code is an EIP-7702 delegation to 0xbcf8...9894
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-2
  - whose
- id: bnonce
  call: '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  fn: nonce()(uint256)
  is: '1'
  says: the logic's signed-batch counter reads 1 for this account
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
  - what
- id: dog
  call: '0xf82d598ce6fce9f2d46f046fc46653e3284040aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: '1000000000000000000'
  says: the account holds 1e18 base units (one token at 18 decimals) of Crown Dog
  for:
  - evidence-2
  - what
  - whose
- id: mkt-t0
  call: '0x94d783b734f4ce417cf5aa3c33e7f54778aff169'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the Uniswap V2 pair 0x94d783b7 has token0 0xc02aaa39
  for:
  - notes
- id: mkt-t1
  call: '0x94d783b734f4ce417cf5aa3c33e7f54778aff169'
  fn: token1()(address)
  is: '0xf82d598ce6fce9f2d46f046fc46653e3284040aa'
  says: "and token1 0xf82d598c, so it is the Crown Dog/WETH pair"
  for:
  - notes
- id: mkt-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94d783b734f4ce417cf5aa3c33e7f54778aff169'
  is: '2152181952442701063'
  says: the Uniswap V2 Crown Dog/WETH pair 0x94d783b7 holds 2.15 WETH, so Crown Dog has a market
  for:
  - notes
- id: dogn
  call: '0xf82d598ce6fce9f2d46f046fc46653e3284040aa'
  fn: name()(string)
  is: Crown Dog
  says: the token's name is Crown Dog
  for:
  - what
- id: sphynx
  call: '0x2a5d8f04dc38e0d4ec145ebc51d680547ea3ae2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: '1000000000000000000'
  says: the account holds 1e18 base units (one token at 18 decimals) of Sphynx Cat
  for:
  - evidence-2
  - what
  - whose
- id: sphynxn
  call: '0x2a5d8f04dc38e0d4ec145ebc51d680547ea3ae2a'
  fn: name()(string)
  is: Sphynx Cat
  says: the token's name is Sphynx Cat
  for:
  - what
- id: royal
  call: '0x53fdca91fd33b9131b5ceade42a3edbd9b38edff'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: '1000000000000000000'
  says: the account holds 1e18 base units (one token at 18 decimals) of Royal Cat
  for:
  - evidence-2
  - what
  - whose
- id: royaln
  call: '0x53fdca91fd33b9131b5ceade42a3edbd9b38edff'
  fn: name()(string)
  is: Royal Cat
  says: the token's name is Royal Cat
  for:
  - what
- id: own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004169e7f358abf0818304fb78e22028891928841520789c7af286f75dcdad9517de66f1c4c589a7add57fbcea6dd968d87e234e2648ece2d689fc0db8d061363e2d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100bcf835448ac37c4e5de6707d18c3634ae7f39894'
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a test account given the delegation to this logic, with its counter at 0, runs a batch signed by its own
    key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410312a6be6e9b85b3693d1f5f90762d68715ab9441962ace2e6ef914b930857e40a0a14672e8be659cd15c04b2cd73d863e53474f0b777aa0c183bf03831b8aa21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100bcf835448ac37c4e5de6707d18c3634ae7f39894'
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x5cd5d233'
  says: the same batch signed by one other key reverts with 0x5cd5d233
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  call: '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  fn: execute((address,uint256,bytes)[])()
  args:
  - - - '0x000000000000000000000000000000000000dEaD'
      - '0'
      - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x29c3b7ee'
  says: a call to the unsigned execute from 0x...dEaD reverted with 0x29c3b7ee
  for:
  - notes
- id: sigsel
  selector: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic holds the signed execute selector
  for:
  - evidence-1
- id: selfsel
  selector: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  fn: execute((address,uint256,bytes)[])
  says: the logic holds the unsigned execute selector
  for:
  - notes
- id: noerc1271
  selector: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: gas
  bytecode: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  has: 5afa
  says: the logic's STATICCALL is preceded by GAS, forwarding all remaining gas
  for:
  - notes
- id: tx
  tx: '0xc4f522fce3ba086733f350cf3ea7cadd5d763404e3fe23755a60c22d16273780'
  to: '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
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
- id: dogd
  call: '0xf82d598ce6fce9f2d46f046fc46653e3284040aa'
  fn: decimals()(uint8)
  is: '18'
  says: Crown Dog has 18 decimals
  for:
  - what
  - whose
- id: sphynxd
  call: '0x2a5d8f04dc38e0d4ec145ebc51d680547ea3ae2a'
  fn: decimals()(uint8)
  is: '18'
  says: Sphynx Cat has 18 decimals
  for:
  - what
  - whose
- id: royald
  call: '0x53fdca91fd33b9131b5ceade42a3edbd9b38edff'
  fn: decimals()(uint8)
  is: '18'
  says: Royal Cat has 18 decimals
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
  pattern: PQ-20
reviews:
- who: r-af8c4534, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-165, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account in use (nonce 2, signed-batch counter 1) delegating to unverified batch logic
    0xbcf83544: its signed execute runs only when the recovered signer equals the account, with no ERC-1271 path.
    INFORMATIONAL PQ-20, funds-locked: it holds three tokens. Refuter agrees; card checked and stamped.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other replays show signed execute (0x6171d1c9) runs only for the delegating account's own key; deleg, balances, no-1271 selector re-read ok; no other card"
  claims: "1595c837a3f813f3f96514859b468444becf5df221ca6712443595134edff720"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "e9c7b2a502f5e36660052e3211f7d29a7adbd2dd587a563f3a6a2a272b1a62df"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (24 ok, 1 written record). The new checks mkt-t0, mkt-t1 and mkt-weth show the Uniswap V2 Crown Dog/WETH pair 0x94d783b7 holding 2.15 WETH, so the Crown Dog the account holds has a market and impact stays funds-locked at value.usd 0, as the lead's ruling on #3895 says. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "e1a1c97d3093f468666473c4a5024afa842206844407d271ee017e8f5ac80f4c"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies changed, 2 to 1, and the study family left the card: under the owner's 12-23 keying a PQ-20 card's copies are the accounts that delegate to exactly its delegate at its block, and the notes and History say that no other account delegates to it at block 26,438,999. Every other claim is as confirmed on #3551, and all 34 checks re-ran ok at the block."
  claims: "bf431757f5ee3342173ab78e52496eea2c0ab83d741ca91a32797daf24ee7daf"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. Its signed batches run only when the signature recovers its own key. It holds 0 ETH and one each of Crown Dog, Sphynx Cat and Royal Cat tokens.

## Evidence

- The [delegated logic](https://etherscan.io/address/0xbcf835448ac37c4e5de6707d18c3634ae7f39894#code) executed a batch signed by the account's own key and reverted for another key.
- The [account](https://etherscan.io/address/0xaf8c45345e79da97dd41db5fe04d13ad4beb1640) delegates to this logic, has nonce 2, a signed-batch counter of 1, 0 ETH and 1e18 units each of three tokens.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0xbcf835448ac37c4e5de6707d18c3634ae7f39894 (unverified, 1,752 bytes). Its signed execute (0x6171d1c9) requires the recovered signer to equal the account itself (else 0x5cd5d233). Under the delegation placed at test account 0x7e5f...5bdf with its storage slot 0 set to 0, a batch to 0x...dEaD signed by that account's key returned, and the same batch signed by another key reverted with 0x5cd5d233; the calldata differs only in the signature. The unsigned execute (0x3f707e6b) reverted with 0x29c3b7ee on a call from 0x...dEaD. The logic has no isValidSignature selector. The account's counter reads 1 and its nonce 2. Transaction 0xc4f522fc...3780 to the account succeeded. Besides 0 ETH, the account holds 1e18 base units each of Crown Dog, Sphynx Cat and Royal Cat.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: the logic has no isValidSignature(bytes32,bytes) selector, and the signed execute reverted for a key other than the account's own.
- Ruled out: direct-path: the unsigned execute reverted with 0x29c3b7ee on a call from 0x...dEaD.
- Ruled out: breaks-by-itself: the logic's STATICCALL is preceded by GAS, so it forwards all remaining gas, and an EIP-7702 delegation keeps recovering.
- Ruled out: unused-implementation: this is the delegating account (nonce 2, counter 1), not the logic.
- Ruled out: value-whose: the account holds 0 ETH and 1e18 base units each of Crown Dog, Sphynx Cat and Royal Cat, tokens outside the priced list.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths.
- 2026-12-20: impact stays funds-locked at value.usd 0: the Crown Dog it holds trades in the Uniswap V2 Crown Dog/WETH pair 0x94d783b7 (checks mkt-t0, mkt-t1, mkt-weth); the lead's ruling on #3895 (#3895).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
