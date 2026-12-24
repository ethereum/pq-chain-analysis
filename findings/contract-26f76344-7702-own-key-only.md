---
id: contract-26f76344-7702-own-key-only
format: 2
title: Batch account's funds lock if it moves its logic to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26f763448076e1dd8f590f29419ddaee95861e70'
  code: bytecode
  code_url: https://etherscan.io/address/0x26f763448076e1dd8f590f29419ddaee95861e70#code
  copies: 6711
  family: '0x8b05acded0b1bc842330de9d979023174ef655eb767fea3c1644e741ecfa6f47'
value:
  usd: 600
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x26f763448076e1dd8f590f29419ddaee95861e70'
  is: delegation
  target: '0x56ef4d420533e3c4c7e79c64d1f958aa89d2c3a9'
  says: the account's code is an EIP-7702 delegation to 0x56ef4d42
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x26f763448076e1dd8f590f29419ddaee95861e70'
  is: 9
  says: the account has sent 9 transactions
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26f763448076e1dd8f590f29419ddaee95861e70'
  is: '332757111129429157'
  says: the account holds 0.333 ETH
  for:
  - evidence-3
  - what
  - whose
- id: own
  bytecode: '0x56ef4d420533e3c4c7e79c64d1f958aa89d2c3a9'
  has: 6001600160a01b03811630146102a85760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the recovered address must equal the account's own address, else the call reverts 'Invalid signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-call
  call: '0x26f763448076e1dd8f590f29419ddaee95861e70'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a signed batch with a valid signature by another key is refused
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x56ef4d420533e3c4c7e79c64d1f958aa89d2c3a9'
  has: 3330146100d457
  says: the unsigned batch execute continues only when the caller is the account itself
  for:
  - action
  - evidence-2
  - what
- id: self-call
  call: '0x26f763448076e1dd8f590f29419ddaee95861e70'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid authority
  says: an unsigned batch from any other caller is refused
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x56ef4d420533e3c4c7e79c64d1f958aa89d2c3a9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26f76344, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegated to unverified batch logic (0x56ef4d42) that runs a batch only for
    a self-call or a signature recovering to the account itself, no ERC-1271 path; nothing breaks while delegated,
    and with this logic as real code its 0.333 ETH would lock: migration notice, INFORMATIONAL (PQ-20, funds-locked),
    down from the study''s LOW. Bytecode evidence plus calls, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed batch needs recovered == ADDRESS (own, own-call revert 'Invalid signature'); unsigned batch needs CALLER == ADDRESS (self-call); no 1626ba7e; 7702 delegation and 0.333 ETH re-read."
  claims: "d34fbe4271f844453bb2177485af11684bfea1d7460150361b12878db54c1675"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account's logic runs a signed batch only when the signature recovers the account itself, and has no ERC-1271 answer. All 10 checks re-ran ok on the node at block 26,438,999."
  claims: "cf17ef6b21c22d2dd4bf6376a6152abfeb67e66527ee89fc65f7d2e2954c0e7b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and own-call show a signed batch needs the account's own key, self and self-call show the unsigned batch takes only the account itself; no1271 absent, bal reads 0.333 ETH"
  claims: "9d7f11b0439d345a10553f55c8db4f8f980589d50071d9fede7bd58eeeffaef7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 494 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "58911f78e82ac4e24651669e8ea3901179f99e1286796375bccef5c4d3d314fe"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 6,711, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "e54a80a1451c1cda972c5e9a5aa1b1e11b785ba1e9bcb6d020fcb5db64e0524a"
related: []
---

## What happens

This account runs batch logic through an EIP-7702 delegation, which keeps working. A batch runs only when the account calls itself or signs it with its own key. As real code its key would recover nothing and it could not send transactions, so its ETH locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0x56ef4d420533e3c4c7e79c64d1f958aa89d2c3a9#code) runs a signed batch only when the signature recovers the account itself, and has no ERC-1271 answer.
- Its [unsigned batch call](https://etherscan.io/address/0x56ef4d420533e3c4c7e79c64d1f958aa89d2c3a9#code) refuses any caller but the account itself.
- The [account](https://etherscan.io/address/0x26f763448076e1dd8f590f29419ddaee95861e70) delegates to this logic, has nonce 9 and holds 0.333 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 9) whose code is the EIP-7702 indicator to unverified logic at 0x56ef4d420533e3c4c7e79c64d1f958aa89d2c3a9 (2,751 bytes). Its dispatcher has three selectors: 0x3f707e6b (batch execute), 0x6171d1c9 (batch execute with a signature) and 0xaffed0e0 (a nonce read from slot 0). The unsigned execute requires CALLER == ADDRESS, else reverts 'Invalid authority' (offset 0x8d). The signed execute hashes the nonce and the calls as an Ethereum signed message, recovers it with OpenZeppelin-style ECDSA through one STATICCALL to precompile 1 that forwards all gas, and requires the result to equal ADDRESS, else reverts 'Invalid signature' (offset 0x25d); it then increments the nonce and runs each call with all gas. No stored key, owner, module or isValidSignature exists. Under EIP-8151 the delegated account still recovers. If the account took this logic as real code, ecrecover would return nothing for it, the self-call path would need a transaction it cannot send (EIP-3607), and its ETH would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 6,712 addresses run this code.
- Ruled out: an ERC-1271 path or second key: the logic has no isValidSignature selector, and every signed path compares the recovered address with the account's own address (offset 0x25d).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (offset 0x773), so nothing breaks under EIP-8151 while the delegation stays.
- Ruled out: a replay showing the change: the dossier lists no replay and no transaction called this account in the 90 days to the block.
- Ruled out: other copies: 6,710 other accounts delegate to the same logic; this card covers this account alone.
- Copies (#3670): 6,711 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-19: copies 6,712 -> 494, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 494 -> 6,711, every account on the delegate at the block (#4188).
