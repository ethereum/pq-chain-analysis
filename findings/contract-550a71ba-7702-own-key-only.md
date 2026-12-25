---
id: contract-550a71ba-7702-own-key-only
format: 2
title: Account's ETH locks if it moves to this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x550a71ba8b0e8fcf9441933828a5f34e6a26cc03'
  code: bytecode
  code_url: https://etherscan.io/address/0x550a71ba8b0e8fcf9441933828a5f34e6a26cc03#code
  copies: 846
  family: '0x67dc9b21dfac2efcfc9e260686928d49a0a9548fde16502382b29eb3d8c2c403'
value:
  usd: 28
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x550a71ba8b0e8fcf9441933828a5f34e6a26cc03'
  is: delegation
  target: '0x522d1a5d219999305ee6e5fecb26e961d2857702'
  says: the account's code is an EIP-7702 delegation to 0x522d1a5d
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x550a71ba8b0e8fcf9441933828a5f34e6a26cc03'
  is: 55
  says: the account's nonce is 55
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x550a71ba8b0e8fcf9441933828a5f34e6a26cc03'
  is: '15356091532368965'
  says: the account holds 0.0154 ETH
  for:
  - evidence-3
  - what
  - whose
- id: own
  bytecode: '0x522d1a5d219999305ee6e5fecb26e961d2857702'
  has: 30610a27828787611284565b6001600160a01b031614610a4e57604051638baa579f60e01b81
  says: the recovered address is compared with the account's own address (ADDRESS); a mismatch reverts with 0x8baa579f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prec
  bytecode: '0x522d1a5d219999305ee6e5fecb26e961d2857702'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x522d1a5d219999305ee6e5fecb26e961d2857702'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no isValidSignature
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-550a71ba, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to unverified logic 0x522d1a5d, read from bytecode: its only
    signed entry (daeed629) accepts only an ECDSA recovery equal to the account itself and reverts on an empty one;
    the two relay entries only pass the caller''s ETH to other accounts; no isValidSignature, no stored key. As
    real code its key would recover nothing and EIP-3607 stops its transactions, so its ETH would lock; as a delegation
    all keeps working. PQ-20, INFORMATIONAL (was LOW), funds-locked. Candidate on bytecode evidence. Refuter agreed,
    no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate code compares the ecrecover result with ADDRESS and reverts on a mismatch (own, prec), it has no isValidSignature (no1271), and the account delegates to it and holds 0.0154 ETH"
  claims: "46204850196bc3398e0d60f58b95458cd38944ab7cffe0b94723c1f14e2c63bd"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic recovers the signature with the precompile and reverts unless the result is the account's own address. All 8 checks re-ran ok on the node at block 26,438,999."
  claims: "18134ac9d485d252b46622194c5cae4f7572d29dba77ca992a5fc4c144e3a062"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 846, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "ef63ffc9882e09044dbc7847af1554916bfeb24df87d87bca47e05a27bf46cca"
related: []
---

## What happens

This account runs signature-based logic through an EIP-7702 delegation, which keeps working. It runs the account's operations only when ECDSA recovers the account itself; it asks no other key and no ERC-1271. As real code its key recovers nothing and it cannot send transactions, so its ETH locks.

## Evidence

- [The logic](https://etherscan.io/address/0x522d1a5d219999305ee6e5fecb26e961d2857702#code) recovers the signature with the precompile and reverts unless the result is the account's own address.
- [The logic](https://etherscan.io/address/0x522d1a5d219999305ee6e5fecb26e961d2857702#code) has no isValidSignature function, so it cannot ask a contract to approve instead.
- [The account](https://etherscan.io/address/0x550a71ba8b0e8fcf9441933828a5f34e6a26cc03) delegates to this logic, has nonce 55 and holds 0.0154 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0x522d1a5d219999305ee6e5fecb26e961d2857702 (10,608 bytes, unverified). Its entry daeed629 (dispatched at 0x0578 to 0x0984) takes a reentrancy lock, checks a deadline and a nonce, then calls the recovery routine at 0x1284, which requires a 65-byte low-s signature and calls precompile 0x01 with all remaining gas (0x136e). At 0x0a1c the result is compared with ADDRESS, the account itself; a mismatch reverts with 0x8baa579f. Only after that does it increase the nonce and run the intent's operations (0x149b). The code has no isValidSignature selector and no stored key. Entry 1483021d makes the account call another account's daeed629 with the caller's msg.value; that account then checks its own signature. As a delegation the account's key still recovers under EIP-8151. If the account took this logic as real code, the recovery would return nothing for its own key, every intent would revert, and EIP-3607 would stop it sending transactions, so its ETH would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 846 accounts delegate to this code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 0x01 is given GAS, all that remains (bytecode at 0x136e).
- Ruled out: an ERC-1271 path or a second key: selector 0x1626ba7e is absent and the only comparison after the recovery is with ADDRESS (0x0a1c).
- Ruled out: other recoveries: the code has four staticcalls; one goes to the precompile, the others are an interface query, an ERC-20 balanceOf and an ERC-1155 balanceOf.
- Ruled out: a relay entry that moves this account's funds without its signature: 1483021d forwards the caller's msg.value to another account's daeed629, which checks that account's own signature.
- Ruled out: the old rating LOW: a change that needs the account to take real code is a migration notice, INFORMATIONAL.
- Ruled out: copies: the dossier counts 848 addresses on this code; each is a separate EIP-7702 account, and this card covers this one only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 848 -> 846, every account on the delegate at block 26,438,999 (#3670).
