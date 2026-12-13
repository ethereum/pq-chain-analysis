---
id: contract-b2abd4b9-signed-shortcut-lost
format: 2
title: Trading contract's signed entry fails once its sender takes real code
status: candidate
severity: INFORMATIONAL
justification: Only a whitelisted sender moving to real code breaks the signed entry; an unsigned entry runs the
  same trade.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2abd4b9877eb495ebde086afced713940c37e4d#code
  copies: 2
  family: 82432ac0e50405b26b9e01c1a4122762
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 706
impact: liveness
action: Route trades through the unsigned entry point (selector 0xcd0dd49a) before a whitelisted sender moves its
  account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 5b600184828585604051600081526020016040526040516113bc94939291906150af565b6020604051602081039080840390855afa1580
  says: a static call to the precompile 0x01 with all remaining gas recovers the signer
  for:
  - evidence-1
  - what
- id: sig-origin
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 5b60006106f732868686866112c5565b9050326001600160a01b03821614610721
  says: the signature routine hashes tx.origin with the arguments, recovers the signer and continues only if it
    equals tx.origin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-path
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 5b610273614834565b61027c326106b0565b428410156102a55760405162461bcd60e51b815260040161029c906152ee565b60405180910390fd5b6102b585602001518585856106e8565b6102bd614873565b6102c881898961072856
  says: the entry of selector 0xe8b5901f checks the whitelist of tx.origin, a deadline, then the signature routine,
    then decodes the route
  for:
  - justification
  - what
- id: signed-trade
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 61040783856020015186604001518760800151610fea56
  says: the signed entry runs the trade routine at 0x0fea
  for:
  - notes
- id: unsigned-path
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 5b610628326106b0565b610630614873565b61063b818585610728565b600080600061064a8486610891565b925092509250600083118015610661575083518210155b156106775761067284848484610fea56
  says: the unsigned entry checks only the sender's whitelist entry, decodes the route the same way and runs the
    trade routine at 0x0fea
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-unsigned
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 63cd0dd49a1461
  says: the unsigned entry point is in the dispatcher
  for:
  - action
  - evidence-2
- id: listed
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 63e8b5901f1461
  says: the signed entry point is in the dispatcher
  for:
  - what
- id: whitelist
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 5b6001600160a01b03811660009081526002602052604090205460ff1661061c57
  says: the sender must have its entry set in the mapping at slot 2
  for:
  - evidence-2
  - what
- id: wl-owner
  storage: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  slot: '0x943fbd443dd346f62641aed52f155942e6be69c3420fd3b9fa78e56db54bea8a'
  is: 1
  says: 0x506a...6666 is whitelisted
  for:
  - what
- id: owner-check
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 5b6000546001600160a01b038281169116148061060057506001546001600160a01b038281169116145b61061c57
  says: the owner check accepts only the addresses in slots 0 and 1
  for:
  - whose
- id: withdraw-owner
  bytecode: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  has: 5b6104ba336105d756
  says: withdraw(address,uint256) runs the owner check on the caller
  for:
  - whose
- id: slot0
  storage: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  slot: '0x0'
  is: '0x000000000000000000000000506a1003c66d943dfee90b1173634ab62c296666'
  says: slot 0 holds the owner 0x506a...6666
  for:
  - notes
- id: slot1
  storage: '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  slot: '0x1'
  is: '0x000000000000000000000000d7ee81c778e2a4d789b3ff19e2c0b3b00c4e79d6'
  says: slot 1 holds the second owner 0xd7ee...79d6
  for:
  - notes
- id: owner-nonce
  nonce: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: 221
  says: the whitelisted owner has sent transactions
  for:
  - notes
- id: owner-eoa
  code: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: empty
  says: the whitelisted owner has no code today
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb2abd4b9877eb495ebde086afced713940c37e4d'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b2abd4b9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap contract (Uniswap v4 unlockCallback, MdexSwapFactory strings, not the zkLink
    code the old note named): the signed entry 0xe8b5901f continues only if the recovered signer is tx.origin, with
    no ERC-1271 path, while the unsigned entry 0xcd0dd49a runs the same trade routine for whitelisted senders. A
    sender that takes real code loses only the signed entry: INFORMATIONAL PQ-19 (re-rated from LOW), candidate
    (bytecode). Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover must match tx.origin; unsigned 0xcd0dd49a runs the same trade; step 6: live, whitelist check shows 0x506a whitelisted and active, no pause"
  claims: "6a4827ab1942a1ce65266004006c0d1f0515e930d98ea2184d508937153198a4"
related: []
---

## What happens

This unverified contract runs swaps for whitelisted senders. One entry point also requires a signature that recovers to the sender. If the sender's account takes real code, that signature stops counting (an EIP-7702 delegation still works); another entry point runs the same trade unsigned.

## Evidence

- The [deployed code](https://etherscan.io/address/0xb2abd4b9877eb495ebde086afced713940c37e4d#code) recovers a signature with ecrecover and reverts unless it matches the transaction's sender.
- In the [same code](https://etherscan.io/address/0xb2abd4b9877eb495ebde086afced713940c37e4d#code), selector 0xcd0dd49a checks only that the sender is whitelisted, then runs the same trade routine.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. Selector 0xe8b5901f (code at 0x026b) requires the whitelist entry of tx.origin (mapping at slot 2, routine 0x06b0, revert 'e:u1'), a deadline not before block.timestamp, then routine 0x06e8: it hashes tx.origin with two arguments, recovers the 64- or 65-byte signature through the precompile 0x01 with all remaining gas (0x1399-0x13cd), and reverts 'E sig' unless the recovered address equals tx.origin. It then decodes the route (0x0728, 0x0891) and runs the trade routine 0x0fea, returning the balance change of 0xe6f8...6666. Selector 0xcd0dd49a (0x0258 -> 0x061f) checks the same whitelist entry of tx.origin, decodes the route with the same routines and runs 0x0fea, with no signature and no deadline. Under EIP-8141 a migrated account that sends a frame transaction is tx.origin, so it still passes the whitelist and the unsigned entry; only the signed entry refuses it. The owner check (0x05d7: caller equals slot 0 or slot 1, revert 'e:u2') guards withdraw(address,uint256) and an arbitrary call (0x4d33678a). Slot 0 is 0x506a...6666, whitelisted, an account without code that has sent 221 transactions; slot 1 is 0xd7ee...79d6, with no code and no transaction sent (presumed live).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a template match: the row's old note described zkLink's ChangePubKey; this address runs other code (Uniswap v4 unlockCallback, MdexSwapFactory strings), so the card is about this code only.
- Ruled out: an ERC-1271 path: the signed entry compares the recovered address with tx.origin only and asks no account.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS STATICCALL at 0x13cc).
- Ruled out: a rated issue: the signer is the transaction's own sender, so no other party holds and later relies on the signature.
- Ruled out: 0x3024884228b8ac458dacb97e5c668e71b4ae6566, a contract named in the code, runs different code (other selectors) and is not a copy of this one.
- Ruled out: a dormant or closed path: the signed entry's guards are the sender's whitelist entry and a deadline, with no pause; 0x506a...6666 is whitelisted and has sent transactions, so the path is live at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
