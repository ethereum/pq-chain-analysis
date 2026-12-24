---
id: contract-6dff6587-7702-own-key-only
format: 2
title: Account's funds lock if it takes its unverified batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  code: decompiled
  code_url: code/0x6709ecb1745b775600ddbb52a596f1e612048c3552c4c9e65f6fb102a3c3c7e7.sol
  copies: 2643
  family: '0x6ae2c4fd010fc4827fd7a387c1f916406ef5c6659806536ed38e7b89170e8e76'
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds out, before it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  is: delegation
  target: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  says: the account holds an EIP-7702 delegation to the unverified logic 0xd2c6...a93e
  for:
  - action
  - justification
  - what
  - whose
- id: deleg2
  code: '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  is: delegation
  target: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  at: 26538999
  says: the delegation is still in place at block 26,538,999
  for:
  - what
- id: nonce
  nonce: '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  is: 3
  says: the account has nonce 3
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  is: '4694703107771172'
  says: the account holds 0.0047 ETH
  for:
  - evidence-2
  - what
- id: table
  bytecode: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  has: 6301ffc9a714610541575081631626ba7e1461050157816320c13b0b146104935781635d00bb12146100f15781635df4c239146101215781636717e41c146100f15781637b6d6a18146100b0575063f698da2514
  says: the logic's dispatcher has eight selectors, one of them the signed batch
  for:
  - action
  - what
- id: fallback
  bytecode: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  has: 361561002057600080fd5b00
  says: plain ETH is accepted and any other calldata reverts
  for:
  - what
- id: own
  bytecode: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  has: 306001600160a01b0390911603610395
  says: the signed batch requires the recovered signer to be ADDRESS, the account
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: badsig
  bytecode: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  has: 626164207369676e6174757265
  says: any other signer reverts with 'bad signature'
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  has: 600092839182805260015afa
  says: the recovery calls the precompile with all remaining gas
  for:
  - what
- id: erc1271
  bytecode: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  has: 610ab3576001600160e01b031990565b630b135d3f60e11b90565b6001600160a01b03163014
  says: isValidSignature returns 0x1626ba7e only for a signer equal to ADDRESS
  for:
  - evidence-1
  - what
- id: erc1271old
  bytecode: '0xd2c66eb938fe5847522891a247264eac90eea93e'
  has: 6320c13b0b60e01b90565b6001600160a01b03163014
  says: the legacy isValidSignature also needs a signer equal to ADDRESS
  for:
  - evidence-1
- id: erc1271-no
  call: '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179822222222222222222222222222222222222222222222222222222222222222221b'
  is: '0xffffffff'
  says: isValidSignature rejects a signature by another key
  for:
  - evidence-1
- id: hashonly
  call: '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  data: '0x7b6d6a18000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c21bcecceda100000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0xd03d599f465c587775251bc66faf2a15b92796024449008a545a747776c4bf6b'
  says: 0x7b6d6a18 only hashes a list of calls; it sends nothing
  for:
  - what
- id: relayed
  tx: '0x727fb72c1147ad3a4891fba09b22bb861d0aac50745cf5f65d73cd4fe0c67734'
  to: '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  ok: true
  says: a relayer's signed batch on the account succeeded
  for:
  - evidence-3
  - what
- id: used
  storage: '0x6dff6587bf0bcb14b004d0d0c9357234cca63923'
  slot: '0xac39b4ef60dc408eedbdd9a6246842184e59c0e1acedb6df9a47e6ce21afd14b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signed nonce of that relayed batch is marked used
  for:
  - evidence-3
- id: owntx
  tx: '0xedc9121f8c77fdea718efc4e361d4c93666cac471585b96da79ce073778c5045'
  to: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  ok: true
  says: the account sent a USDC transfer itself
  for:
  - action
  - evidence-2
  - whose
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6dff6587, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on unverified logic 0xd2c6...a93e (2,646 addresses): the only call-making function
    runs a relayed batch only on a signature recovering to the account itself; both ERC-1271 versions accept only
    the own key; no owner or stored key. As real code the 0.0047 ETH locks. Last relayed batch found 2026-05-14;
    the key sent a transfer itself on 2026-11-04. LOW -> INFORMATIONAL PQ-20, funds-locked, candidate (unverified).
    Refuter agreed with no objection.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic runs a signed batch only if the signer is the account; its two ERC-1271 checks accept only the account's key. All 18 checks re-ran ok on the node at block 26,438,999."
  claims: "97befe03640338d4afdaad76bc1731edf80efc390e461b2a101744ce7e9676ac"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and badsig require the signer to be ADDRESS, erc1271, erc1271old and erc1271-no accept only the account's key, hashonly sends nothing; relayed, used, owntx and bal back evidence"
  claims: "312259326ae68e43b0dea02c0bcc2e409e54ea1e25a20232718f9daf597595cc"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The only batch path needs a signer equal to ADDRESS (own, badsig), both 1271 checks accept only ADDRESS (erc1271, erc1271old, erc1271-no), and 0x7b6d6a18 only hashes (hashonly)"
  claims: "8ab3c7acc59a079e5191884ee8ff67e2184f6894be3aeff459adfb4e99ef9af2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 196 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "b636da30e620862e5462f21d9043f4060619c5c6525b6ca3563ae8fe29301e01"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 2,643, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "fa27f19bff91dd02bd3941dca6589e63b082fdc0ed9f620649ee307128045a44"
related: []
---

## What happens

This account runs unverified batch logic by an EIP-7702 delegation, which keeps working. A relayed batch runs only if its signature recovers to the account; the logic has no unsigned batch. As real code its signatures stop recovering and it cannot send transactions, so its 0.0047 ETH locks.

## Evidence

- The [logic](https://etherscan.io/address/0xd2c66eb938fe5847522891a247264eac90eea93e#code) runs a signed batch only if the signer is the account; its two ERC-1271 checks accept only the account's key.
- The [account](https://etherscan.io/address/0x6dff6587bf0bcb14b004d0d0c9357234cca63923) has nonce 3, holds 0.0047 ETH and sent a [USDC transfer](https://etherscan.io/tx/0xedc9121f8c77fdea718efc4e361d4c93666cac471585b96da79ce073778c5045) itself on 2026-11-04.
- [A relayed batch](https://etherscan.io/tx/0x727fb72c1147ad3a4891fba09b22bb861d0aac50745cf5f65d73cd4fe0c67734) on the account succeeded on 2026-05-14 and used up its signed nonce.

## Reviewer notes

### Mechanism

An EOA (nonce 3, 0.0047 ETH) delegated by EIP-7702 to unverified logic 0xd2c66eb938fe5847522891a247264eac90eea93e (2,923 bytes, no proxy, no owner; storage holds only a used-nonce map). Its dispatcher (pc 0x2d) has eight selectors. 0x5df4c239 takes calls (to, value, data), a nonce, a validity window and a signature: it rejects a used nonce or a window not open, builds an EIP-712 digest under a domain bound to the chain id and the account, recovers it with OpenZeppelin ECDSA (precompile with all gas, pc 0x9bc), requires ADDRESS (pc 0x25b, else 'bad signature'), marks the nonce used and runs the calls; the decompiled reading shows no caller check. 0x7b6d6a18 only hashes a list of calls. 0x1626ba7e and the legacy 0x20c13b0b give their magic values only for a signer equal to ADDRESS (pc 0xaa4, 0xb18). 0x5d00bb12 and 0x6717e41c read the nonce map; 0x01ffc9a7 is supportsInterface; 0xf698da25 the domain. Plain ETH is accepted; other calldata reverts (pc 0x16). Today the account also moves funds by its own transactions. As real code it could not send transactions (EIP-3607) and its signatures would recover nothing under EIP-8151: nothing could move its ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2,643 accounts delegate to this code (its copies list).
- Ruled out: a stored key, owner or ERC-1271 route for another key: the only storage is the used-nonce map; both signature checks compare the recovered address with ADDRESS; a signature by another key returns 0xffffffff.
- Ruled out: an unsigned batch for the account itself: no selector runs calls without the signature; 0x7b6d6a18 returns a hash for a list sending 1,000,000 ETH, far above the account's balance, so it sends nothing.
- Ruled out: breaks-by-itself: the recovery forwards all gas, no fixed gas amount; the dossier lists no replays for this code.
- Ruled out: unused address: a live EOA holding 0.0047 ETH that sent USDC transfers itself, the latest on 2026-11-04, and received ETH in the 90 days to the block; the last relayed batch found on Etherscan ran on 2026-05-14.
- Ruled out: a relayed call with a foreign signature: no gateway answer to that reverting call; bytecode checks back the 'bad signature' path.
- Ruled out: copies: EIP-7702 accounts get no copy rows: this row carries the logic's card.
- Ruled out: consistency: the only other card on this logic or address is this row's old format-1 card, filed LOW with impact liveness; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2,646 -> 2,643, all at the block; keyed by the delegate (#3670).
