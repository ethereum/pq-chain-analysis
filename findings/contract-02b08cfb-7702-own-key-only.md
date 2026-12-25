---
id: contract-02b08cfb-7702-own-key-only
format: 2
title: Account's signed-order logic refuses its own key once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02b08cfbecfcd43fd2874c51a49bc68fa7e5cf3b'
  code: bytecode
  code_url: https://etherscan.io/address/0x02b08cfbecfcd43fd2874c51a49bc68fa7e5cf3b#code
  copies: 20
  family: '0x0d2f7b9d60ec99b525f67e1cde136815883ae56bacb99cc8b215174b29997552'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Keep the EIP-7702 delegation, or move funds out first, before this account takes real code that runs this
  logic.
evidence_level: bytecode
checks:
- id: delegated
  code: '0x02b08cfbecfcd43fd2874c51a49bc68fa7e5cf3b'
  is: delegation
  target: '0xaf01ea70ff962cac41acd27b95f552d2343a03c8'
  says: the account holds an EIP-7702 delegation to the order logic
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-sig
  bytecode: '0xaf01ea70ff962cac41acd27b95f552d2343a03c8'
  has: 82805260015afa1561213b5773ffffffffffffffffffffffffffffffffffffffff5f51168015159081612134575090565b905030149056
  says: the recovery (STATICCALL to precompile 1, all gas) passes only when the recovered address equals the code's
    own address (ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-code
  bytecode: '0xaf01ea70ff962cac41acd27b95f552d2343a03c8'
  has: 5b6017303b03611ecb57303b9062ef0100
  says: the logic reads its own 23-byte code and its 0xef0100 delegation prefix to find the relaying contract
  for:
  - what
- id: relay-only
  bytecode: '0xaf01ea70ff962cac41acd27b95f552d2343a03c8'
  has: 73ffffffffffffffffffffffffffffffffffffffff82169283330361088957
  says: the signed order runs only when the caller is that delegation target (CALLER SUB, revert 0xe62c04ab)
  for:
  - action
  - what
- id: eip1271-self
  bytecode: '0xaf01ea70ff962cac41acd27b95f552d2343a03c8'
  has: 5b926120c556
  says: isValidSignature passes the signature to the same recovery helper, which compares with ADDRESS
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02b08cfbecfcd43fd2874c51a49bc68fa7e5cf3b'
  is: '150787854000'
  says: the account holds a trace of ETH
  for:
  - what
- id: margin
  bytecode: '0xaf01ea70ff962cac41acd27b95f552d2343a03c8'
  has: '0x67ffffffffffffffff610b728a611c85565b16906161a88201809211610776571061'
  says: the fixed 25,000 margin is tested against gasleft before the recovery; the
    inner call gets the same masked value
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02b08cfb, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified delegate code, read from its bytes: this EIP-7702 account runs signed orders only
    when they recover to the account itself, relayed by the logic''s own contract, with no stored key; it holds
    a little ETH. Re-rated from LOW to INFORMATIONAL (PQ-20), a migration notice; a candidate at bytecode level,
    with a gas question open. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate compares the recovered signer with the account itself and relays only its own orders (self-sig, own-code, relay-only, eip1271-self); account delegates to it (delegated); ETH held (eth)"
  claims: "c71ce729c59f9c94c5529c6039b0eb08679e4d199f295c9ec6463cb2cf44d420"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate compares the recovery with ADDRESS, relays only from the delegation target and its ERC-1271 uses the same helper; the ETH balance is read; the gas-margin doubt stays a question."
  claims: "9eebff93411a0e377df2b2464fa79a95458e363587d9d85e910dd6a999a4899a"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate compares the recovery with ADDRESS, relays only from the delegation target and its ERC-1271 uses the same helper; the ETH balance is read; the gas-margin doubt stays a question."
  claims: "c71ce729c59f9c94c5529c6039b0eb08679e4d199f295c9ec6463cb2cf44d420"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks at block all ok: signed order and ERC-1271 both recover to ADDRESS, relay-only gate, delegation live; no duplicate. Gas-margin worry stays an open question, not a claim."
  claims: "d92c02e3a8ac05d2cfa78f565eb55166df3f644b3049a6821959101beca24f69"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks at block all ok: signed order and ERC-1271 both recover to ADDRESS, relay-only gate, delegation live; no duplicate. Gas-margin worry stays an open question, not a claim."
  claims: "9d4f92406e7a64fb04e6e56c42d2644ecb4541e79693a74551af7ba7624b250c"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (7 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "a5b0a79f3f4e3463885b8846e077ac9a224e418bcd113af6632aae696a564f75"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 20, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "0dc5d83f5d1e2259e0474803f6e8ae993bbff50f907fe6ff65b68538b0dd85c6"
related: []
---

## What happens

This account delegates to order logic that runs a call only when the logic's own contract relays an order the account itself signed. An EIP-7702 delegation keeps working. As real code, its signatures would stop counting and it could not send transactions, locking what it holds.

## Evidence

- The account [delegates](https://etherscan.io/address/0x02b08cfbecfcd43fd2874c51a49bc68fa7e5cf3b) to [order logic](https://etherscan.io/address/0xaf01ea70ff962cac41acd27b95f552d2343a03c8#code) that compares the recovered signer with the account's own address.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xaf01ea70 (unverified). At the account, selector 0xcb23b1bc executes one signed order: a helper reads the account's own code, requires the 0xef0100 delegation prefix (0x1e69) and takes the delegation target as the only allowed caller (CALLER check at 0x09b6, revert 0xe62c04ab). The order must name the account itself (0x09dd), passes deadline and gas checks, and its EIP-712 digest (verifying contract ADDRESS, CHAINID) is recovered by the helper at 0x20c5: STATICCALL to precompile 1 with all gas (0x2107), then the recovered address must equal ADDRESS (0x2137). Only then does the account CALL the order's target with value and data (0x0d3b). At the logic's own address, selector 0xff712923 (allowed only where the code is not a delegation) marks a batch id used per sender, checks that each order's account has the delegation code hash to this logic (EXTCODEHASH at 0x07b3) and calls cb23b1bc on it. isValidSignature (0x1626ba7e) uses the same helper (0x1917), so it too accepts only the account's own key. No stored key, owner or second signer exists. With real code at the account, EIP-8151 makes the recovery return nothing for it, and EIP-3607 stops it from sending transactions, so nothing can move what it holds.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 accounts delegate to this code.
- Ruled out: a fixed gas amount to the precompile: the recovery's STATICCALL forwards GAS (bytecode 60015afa), so the recovery itself does not fail under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 or second-key path: isValidSignature exists but calls the same helper that compares with ADDRESS; no storage holds a key; the only stored state is the used-batch mapping written at the logic's own address.
- Ruled out: a direct execute path for the account: CALLER is compared only with the delegation target (0x09b6) and with a transient value set during an order (0x1feb, token-receipt callbacks); no function runs calls when the account calls itself.
- Ruled out: a replay as evidence: the dossier lists no replay for this code family, so evidence stays bytecode.
- Ruled out: the three transactions in the last 90 days are leads only and are not cited; other copies of this code (28 more addresses) are not covered by this card.
- Settled: the fixed 25,000 margin holds under EIP-8151: it is tested against gasleft before the recovery (check margin), only the recovery's extra 3,100 is new and spent from it, and the inner call at 0x0d3b gets the same masked value again, so its signed gas still arrives unless hash and intervening ops alone cost over about 18,000 gas; the study's replay record holds no run of this code, so not re-run end to end.

### History

- 2026-11-19: reported.
- 2026-12-13: reviewed again; checks re-run.
- 2026-12-18: confirmed; margin question settled from the code (Checks).
- 2026-12-24: copies 29 -> 20 (#3670).
