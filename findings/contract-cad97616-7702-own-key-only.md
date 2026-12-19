---
id: contract-cad97616-7702-own-key-only
format: 2
title: Account's funds lock if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcad97616f91872c02ba3553db315db4015cbe850'
  code: bytecode
  code_url: https://etherscan.io/address/0xcad97616f91872c02ba3553db315db4015cbe850#code
  copies: 1
value:
  usd: 523
  whose: operator
  basis: held
activity: {}
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move it to logic with another key, before it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xcad97616f91872c02ba3553db315db4015cbe850'
  is: delegation
  target: '0xabc6f9915b90556f0a765b053d886ec78a44ab7e'
  says: the account's code is an EIP-7702 delegation to logic 0xabc6f991
  for:
  - action
  - justification
  - what
- id: nonce
  nonce: '0xcad97616f91872c02ba3553db315db4015cbe850'
  min: 469253
  says: the account sends transactions with its own key (nonce 469,253)
  for:
  - evidence-3
  - what
- id: own-tx
  tx: '0xf278bc12077b3398f5cac0db84469e498d72831dedb919d9b653b63207cd37eb'
  to: '0xfd03abcadaf3f930fa4e37eb2f6ea3a44a41b7f0'
  ok: true
  says: a transaction the account sent at block 26,438,992 succeeded
  for:
  - evidence-3
  - what
- id: own-tx-ok
  nonce: '0xcad97616f91872c02ba3553db315db4015cbe850'
  min: 481280
  at: 26538999
  says: 'the account kept sending: nonce 481,280 at block 26,538,999'
  for:
  - evidence-3
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcad97616f91872c02ba3553db315db4015cbe850'
  is: '289226483465890672'
  says: the account holds 0.289 ETH
  for:
  - evidence-2
  - what
- id: caller-or-self
  bytecode: '0xabc6f9915b90556f0a765b053d886ec78a44ab7e'
  has: 600033739ccc2f3ecde026230e11a5c8799ac7524f2bb294148015906106335750333014155b
  says: the signed call accepts only 0x9ccc2f3e or the account itself as caller
  for:
  - what
- id: self-keep
  bytecode: '0xabc6f9915b90556f0a765b053d886ec78a44ab7e'
  has: 309161070b916106cf91
  says: 0xab98c5f8 keeps ADDRESS for the comparison at 0x70b before hashing and recovering
  for:
  - evidence-1
  - justification
  - what
- id: self-compare
  bytecode: '0xabc6f9915b90556f0a765b053d886ec78a44ab7e'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff1614610758576040517f37e8456b
  says: the recovered address must equal the account's own address (ADDRESS), else it reverts 0x37e8456b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrong-sig
  call: '0xcad97616f91872c02ba3553db315db4015cbe850'
  data: '0xab98c5f800000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d47644539acec3da5e3ecf5fe8863c628a9c97e8b71e9ea9167a6f4f83c03c326a4c9d716b06d5025219f8f13041403b03fbb75826cb57f6839ea1db48a9784a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  reverts_with: '0x37e8456b'
  says: from the allowed caller, a valid ECDSA signature by another key reverts 0x37e8456b
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xabc6f9915b90556f0a765b053d886ec78a44ab7e'
  has: 1626ba7e
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner-zero
  storage: '0xcad97616f91872c02ba3553db315db4015cbe850'
  slot: '0x38e43173794a5e57898b1f24f7c0ceda9a2f1736991fcd9a74d57704490bbb02'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the logic's owner slot is zero at this account
  for:
  - action
  - evidence-2
  - what
- id: owner-call
  call: '0xcad97616f91872c02ba3553db315db4015cbe850'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() reads zero at this account
  for:
  - evidence-2
  - what
- id: owner-gate
  bytecode: '0xabc6f9915b90556f0a765b053d886ec78a44ab7e'
  has: 7f38e43173794a5e57898b1f24f7c0ceda9a2f1736991fcd9a74d57704490bbb025473ffffffffffffffffffffffffffffffffffffffff163314
  says: the owner-only functions require CALLER to equal the owner stored in slot 0x38e4...bb02
  for:
  - evidence-2
  - what
- id: withdraw-gas
  bytecode: '0xabc6f9915b90556f0a765b053d886ec78a44ab7e'
  has: 7f38e43173794a5e57898b1f24f7c0ceda9a2f1736991fcd9a74d57704490bbb025460405160009173ffffffffffffffffffffffffffffffffffffffff169083908381818185875af1
  says: withdrawGas sends the account's ETH only to that stored owner
  for:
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
- id: relayer-operator
  bytecode: '0xfd03abcadaf3f930fa4e37eb2f6ea3a44a41b7f0'
  has: 337f000000000000000000000000cad97616f91872c02ba3553db315db4015cbe8506001600160a01b031614
  says: 'relayer contract 0xfd03abca compares CALLER with this account, hardcoded: the account is its operator key'
  for:
  - whose
- id: fill-tx
  tx: '0xf278bc12077b3398f5cac0db84469e498d72831dedb919d9b653b63207cd37eb'
  to: '0xfd03abcadaf3f930fa4e37eb2f6ea3a44a41b7f0'
  ok: true
  says: the account's own transaction is a fill sent to that relayer contract
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cad97616, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the account is not users'' money but an operator''s: it is the hardcoded caller of relayer
    contract 0xfd03abcadaf3f930fa4e37eb2f6ea3a44a41b7f0 and sends its Across fills, and its ETH exit is withdrawGas.
    Set value.whose to operator (header ''operator''s funds''), backed by the relayer-operator check. (the card
    was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (the only in-use account on delegate 0xabc6...ab7e): the signed call requires
    the recovery to equal the account itself (no ERC-1271); owner slot zero so no owner exit; as real code its 0.289
    ETH locks; the account is the operator key of relayer 0xfd03...b7f0 (operator). INFORMATIONAL PQ-20, funds-locked,
    candidate. Refuter objected only to whose; the reader set operator with its code check and resubmitted ACCEPTED.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic runs a signed call only when the recovery equals the account's own address, and has no ERC-1271 reply. All 18 checks re-ran ok on the node at block 26,438,999."
  claims: "2d9dd95c1703df284a7f579c661d92eccb775729822927a467046d8e5fc60904"
related: []
---

## What happens

This account sends its own transactions and runs its logic through an EIP-7702 delegation, which keeps working. Its signed call runs only if the signature recovers to the account. As real code it could not sign, its owner slot is zero, and EIP-3607 stops it sending: its funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0xabc6f9915b90556f0a765b053d886ec78a44ab7e#code) runs a signed call only when the recovery equals the account's own address, and has no ERC-1271 reply.
- The [account](https://etherscan.io/address/0xcad97616f91872c02ba3553db315db4015cbe850) holds 0.289 ETH; its logic's owner is zero, so the owner-only withdrawals answer nobody.
- The account [sent this transaction](https://etherscan.io/tx/0xf278bc12077b3398f5cac0db84469e498d72831dedb919d9b653b63207cd37eb) itself on 2026-11-18, with its own key.

## Reviewer notes

### Mechanism

0xcad97616 is an EOA (nonce 469,253 at the block, 481,280 at 26,538,999) whose code is the EIP-7702 indicator to 0xabc6f991...ab7e (unverified, 5,020 bytes). Selector 0xab98c5f8 (address, bytes, uint256) first requires msg.sender to be 0x9ccc2f3e...b294 or the account itself (bytecode 0x60d-0x669, else revert 0x82b42900), keeps ADDRESS (0x6a3), hashes an EIP-712 call and recovers the signature with the precompile through a staticcall given GAS (0xb8b-0xb8c, no fixed gas amount), then requires the result to equal ADDRESS (0x70b-0x757, else revert 0x37e8456b); only then does it call the fixed contract 0x5c7bcd6e...35c5 with the signed data and value. The owner-only functions withdrawGas (0x91657544, sends ETH to the owner), a token sweep (0x9e281a98) and transferOwnership (0xf2fde38b) compare CALLER with the owner at namespaced slot 0x38e4...bb02, which is zero at this account (the logic's own address holds 0x2ba56fab there), so none of them can run here. 0x20a35daa only returns a recovered address and changes nothing. Under EIP-8151 the delegation still recovers. If the account took this logic as real code, its signature would recover nothing, no owner exists, and EIP-3607 stops it sending, so its ETH and tokens lock. From 0x9ccc2f3e, a call with a valid ECDSA signature by another key reverts 0x37e8456b at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other-key path: neither 0x1626ba7e nor 0x20c13b0b is in the logic's code; the recovery is compared only with ADDRESS, and the stored owner is zero.
- Ruled out: an owner exit if it took real code: withdrawGas, the token sweep and transferOwnership all require CALLER to equal the zero owner.
- Ruled out: a break with nobody migrating: the delegation still recovers under EIP-8151, and the recovery gets no fixed gas amount; the dossier lists no replay for this code.
- Ruled out: a rated issue: nobody else holds a signature of this account that it acted on; this is the account's own key.
- Ruled out: the filed card contract-f2e3dcb8-7702-own-key-only (same logic family): this account differs in its owner slot (zero here, the account itself there), in the forwarded target (the fixed 0x5c7bcd6e here) and in its holdings.
- Ruled out: copies: EIP-7702 accounts get no copy rows; the logic's own address 0xabc6f991 was removed in this review as not used on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
