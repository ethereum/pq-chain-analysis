---
id: contract-3c4f84d3-rotate-signer-before-migrating
format: 2
title: Giveaway pool refuses its signer if that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  code: bytecode
  code_url: https://etherscan.io/address/0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb#code
  copies: 3
  family: 8f4ee130b369ece0311cdb3ac1e4d09a
  upgradeable: 'no'
  admin: '0xba7e4f4b4c71324e7fdbecf1959e5756fc8afed9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setNewSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash gets the Ethereum personal-sign prefix before the ECDSA recovery
  for:
  - evidence-1
  - what
- id: cmp-reg
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b6003549091506001600160a01b03166117aa8286611b5a565b6001600160a01b031614
  says: the registration check recovers the signature and compares the result with storage slot 3
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: cmp-claim
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b6003549091506001600160a01b0316611a378286611b5a565b6001600160a01b031614
  says: the claim check recovers the signature and compares the result with storage slot 3
  for:
  - evidence-1
  - justification
  - what
- id: claim-calls
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 610b6883838361195a56
  says: the claim function runs the claim signature check first
  for:
  - what
- id: claim-pays
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 610d7d8582611a4b56
  says: the claim function then calls the token transfer routine
  for:
  - what
- id: pays-token
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b600254611866906001600160a01b03168383611c7156
  says: the transfer routine sends the token kept in storage slot 2
  for:
  - what
- id: reg-window
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b60008060045442101580156116bf57506005544211155b9150509056
  says: registration is open only while the time lies between slot 4 and slot 5
  for:
  - what
- id: giveaway
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 504f4f4c3a3a47495645415741595f4e4f545f454e444544
  says: the code's revert text POOL::GIVEAWAY_NOT_ENDED names it a giveaway
  for:
  - what
- id: no1271
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter-sel
  selector: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  fn: setNewSigner(address)
  says: the dispatcher has setNewSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-owner
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b61061a6116a4565b6000546001600160a01b03908116911614
  says: setNewSigner requires the caller to be the owner in slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-write
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b600380546001600160a01b0319166001600160a01b0392909216919091179055
  says: setNewSigner writes the new address into slot 3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setend-sel
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 633be3a3f5
  says: the dispatcher has selector 0x3be3a3f5, the end-time setter
  for:
  - what
- id: setend-owner
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b610a286116a4565b6000546001600160a01b03908116911614
  says: the end-time setter requires the caller to be the owner in slot 0
  for:
  - what
- id: setend-rule
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b428110158015610a89575060045481115b
  says: the new end time must not be in the past and must be after the start in slot 4
  for:
  - what
- id: setend-write
  bytecode: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  has: 5b6005819055
  says: the end-time setter writes slot 5
  for:
  - what
- id: owner
  call: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  fn: owner()(address)
  is: '0xba7e4f4b4c71324e7fdbecf1959e5756fc8afed9'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: slot0
  storage: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  slot: '0x0'
  is: '0xba7e4f4b4c71324e7fdbecf1959e5756fc8afed9'
  says: slot 0 holds the owner, the same as owner()
  for:
  - notes
- id: signer
  call: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  fn: signer()(address)
  is: '0x98f7c437620bb0e4cae25b7c010b60b03e29b2be'
  says: the signer at the block
  for:
  - evidence-1
  - what
- id: slot3
  storage: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  slot: '0x3'
  is: '0x98f7c437620bb0e4cae25b7c010b60b03e29b2be'
  says: slot 3 holds the signer, the same as signer()
  for:
  - evidence-1
  - what
- id: start
  storage: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  slot: '0x4'
  is: 1764494759
  says: the window opened at 2025-11-30 09:25:59 UTC
  for:
  - what
- id: end
  storage: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  slot: '0x5'
  is: 1764495654
  says: the window closed at 2025-11-30 09:40:54 UTC
  for:
  - what
- id: outstanding
  storage: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  slot: '0x7'
  is: 0
  says: no registered amount is left to claim
  for:
  - what
- id: token
  call: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  fn: token()(address)
  is: '0x626e8036deb333b408be468f951bdb42433cbf18'
  says: the giveaway's token
  for:
  - what
- id: bal
  call: '0x626e8036deb333b408be468f951bdb42433cbf18'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  is: 0
  says: the pool holds none of its token
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: signer-code
  code: '0x98f7c437620bb0e4cae25b7c010b60b03e29b2be'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-3
  - justification
- id: signer-nonce
  nonce: '0x98f7c437620bb0e4cae25b7c010b60b03e29b2be'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-3
- id: owner-code
  code: '0xba7e4f4b4c71324e7fdbecf1959e5756fc8afed9'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0xba7e4f4b4c71324e7fdbecf1959e5756fc8afed9'
  is: 61
  says: the owner has sent 61 transactions, so it is live
  for:
  - action
  - evidence-3
  - justification
  - what
- id: reg-tx
  tx: '0xc7e957070e286a246f69ea7a2715f6b302f2ef401f860d18c1b60ff4056c098e'
  to: '0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb'
  ok: true
  says: a signed registration (selector 0x23edf750) succeeded on 2025-11-30
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c4f84d3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty although the fix is certain (live owner EOA, owner-only setNewSigner); it
    should say ''Set a new signer with setNewSigner before the signer''s account takes code.'' (the card was edited
    after this answer)'
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified giveaway pool at 0x3c4f84d3: a stored-signer notice (PQ-17), re-rated from LOW to
    INFORMATIONAL and kept a candidate at bytecode level, with three open questions (who holds the signer key, the
    activity figure, the other copies). register (0x23edf750) and claim (0x49e80422) each recover an EIP-191 signature
    with ECDSA, giving the precompile all remaining gas, and compare it with slot 3 (0x98f7c437, no code, nonce
    0). setNewSigner (owner-only) writes slot 3, and the owner 0xba7e4f4b is a live account (nonce 61). There is
    no ERC-1271 path. The pool is dormant: its window ended on 2025-11-30, nothing is outstanding (slot 7 is 0),
    and it holds none of its token or ETH; the owner''s setEnd (0x3be3a3f5) can reopen it. Correction: the refuter
    objected that the action was empty. I set it to the owner''s setter (replace the signer with setNewSigner first)
    and narrowed the first question to whose. verify_card accepted (--answer).'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show register and claim compare the ECDSA signer with slot 3, owner-only setNewSigner writes it, and the window ended with the owner able to reopen it"
  claims: "fc00335eb7f838e5a31d140365643df53c0fa99d3df62cfe86cbddb432509d19"
related: []
---

## What happens

This giveaway pool registers token amounts and pays them out only on a signature of one stored signer key. Its window ended on 2025-11-30, it holds none of its token or ETH, and its owner can reopen it. If the signer's account takes real code, both steps fail until the owner sets a new signer.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3c4f84d3a591f40a4439d3a6a98060debb4eb0bb#code) compares each recovered address with the signer in slot 3; owner-only setNewSigner replaces it.
- [A registration](https://etherscan.io/tx/0xc7e957070e286a246f69ea7a2715f6b302f2ef401f860d18c1b60ff4056c098e) on 2025-11-30 passed the signature check.
- The [signer account](https://etherscan.io/address/0x98f7c437620bb0e4cae25b7c010b60b03e29b2be) has no code and has sent no transaction; the owner account has sent 61.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x23edf750 (register) requires the candidate to be the caller and the time to lie in [slot 4, slot 5], hashes the arguments with this address and the chain id, adds the personal-sign prefix, recovers with ECDSA and requires slot 3 (signer()); it adds the amount to slot 6, mapping slot 8 and slot 7 (outstanding). Selector 0x49e80422 (claim) needs a signature that recovers to slot 3, a time at or past slot 5, checks mappings slot 8 and slot 9 (userClaimed), subtracts from slot 7 and transfers the token in slot 2. setNewSigner is owner-only (slot 0) and writes slot 3. Selector 0x3be3a3f5, owner-only, sets slot 5 to any time not past and after slot 4, reopening registration. The owner's sweep 0xb6518339 sends only the balance minus slot 7, after the end. The fallback is an empty STOP.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent; the only EXTCODESIZE checks guard the token's balanceOf calls.
- Ruled out: A fixed gas amount: the recovery's staticcall forwards all gas.
- Ruled out: Closed for good: the window ended on 2025-11-30 and slot 7 is 0, but the live owner can set a new end time and token.
- Ruled out: A direct path: register and claim both need the signer's signature; the owner's sweep takes only what is not outstanding.
- Ruled out: A signature another party holds: nothing is outstanding, and the owner can replace the signer.
- Ruled out: Unused implementation: the address ran a signed registration itself and is not a proxy.
- Ruled out: The factory 0xa0bfa7c31cae6674e9c2e71fd318ddfd67b5170a may call the initializer 0x9e3d87cd, which also writes slot 3; not read further.

### Questions

- Who holds the signer key 0x98f7c437620bb0e4cae25b7c010b60b03e29b2be, and is it the owner's team? Nothing here shows it, so whose is empty.
- The study row says 18 transactions in the 90 days to 2026-11-03; the dossier's use read shows none, and recoveries only on 2025-11-30. Which is right?
- Which two other addresses run this code, and is any in use? The dossier does not list them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
