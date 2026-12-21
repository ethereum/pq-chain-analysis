---
id: contract-df34fb7d-entry-by-own-signature-only
format: 2
title: Exchange makers whose accounts take real code can no longer place orders
status: candidate
severity: INFORMATIONAL
justification: A maker can no longer place orders, and only by moving its account to real code; withdrawals take
  no signature.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  code: decompiled
  code_url: code/0xbda58f00e42118c245ba37c1a2a261fde6694e54a0c36b855520805d5cb52330.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xa043d30ce6312d94236d8c42ba995d3d4692d954'
value:
  usd: 3403
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that they cannot place orders once their account takes real code; withdraw and withdrawTo keep
  working.
evidence_level: bytecode
checks:
- id: trade-fn
  says: the fill function 0xb193b516 is in the code
  bytecode: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  has: 63b193b516
  for:
  - evidence-1
  - justification
  - what
- id: trade-fn-2
  says: the read of an order's available volume, 0xd13c22ca, is in the code
  bytecode: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  has: 63d13c22ca
  for:
  - what
- id: cancel-fn
  says: the signed cancel function is in the code
  bytecode: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  has: 637d8d326e
  for:
  - evidence-1
  - what
- id: deposit-fn
  selector: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  fn: deposit()
  says: a payable deposit function is in the code
  for:
  - what
- id: withdraw-fn
  selector: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  fn: withdraw(uint256)
  says: withdraw(uint256) is in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdrawto-fn
  says: withdrawTo(uint256,address) is in the code
  bytecode: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  has: 63c86283c8
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never calls ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never calls legacy ERC-1271
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840'
  is: '1885897035340166253'
  says: the exchange holds about 1.89 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df34fb7d-c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified order-book exchange (own code, not an EIP-7702 account): its fill function 0xb193b516
    accepts only orders makers signed with ECDSA (no ERC-1271; 0xd13c22ca is only an available-volume read) and
    no function places an order on chain, so a maker with real code can no longer place orders; withdraw, withdrawTo
    and transfer move balances without a signature. Moved to entry-by-own-signature-only, INFORMATIONAL PQ-21. Reworked
    twice after card checks (the fill function; the withdraw gas in the notes). Holds about 1.89 ETH. Stays a candidate
    (bytecode only).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the bytecode shows three sha256-then-ecrecover call pairs and a withdraw that forwards nearly all gas to the caller. The card's claim that orders are placed only by signature, with exits that need no signature, fits PQ-21, an INFORMATIONAL migration notice with impact liveness; the card stays a candidate on bytecode evidence."
  claims: "041d0cda4032cbf8166cfb3e29a11951a3a3989f65f958f3ddaf62aa55a68a1a"
related: []
---

## What happens

This unverified order-book exchange holds deposits and fills orders that makers sign with ECDSA. A maker whose account takes real code can no longer place or sign-cancel orders, and no direct call places one; an EIP-7702 delegation keeps working. Its balance still leaves by a direct withdrawal.

## Evidence

- The [bytecode](https://etherscan.io/address/0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840#code) has trade and cancel functions that recover the maker with ECDSA, and no ERC-1271 call.
- The [bytecode](https://etherscan.io/address/0xdf34fb7dae1b3fa37efc2c64bd0026da574b8840#code) has withdraw and withdrawTo functions that pay the caller's own balance without a signature.

## Reviewer notes

### Mechanism

Read from a decompilation of the runtime code. The fill function 0xb193b516 (196 successful calls) hashes the order with sha256 over this address and the order fields, recovers the signer with ecrecover and requires it to equal the maker argument; it moves the token side by transferFrom from the maker's wallet. 0xd13c22ca recovers the same way but only returns the volume still available. Cancel (0x7d8d326e) recovers the signer of the order and requires it to equal msg.sender. There is no on-chain order() function, so a maker can only offer by signature. deposit (0xd0e30db0) and depositTo (0xb760faf9) credit the ledger; withdraw (0x2e1a7d4d) pays msg.sender (a disassembly reads it as forwarding nearly all gas), withdrawTo (0xc86283c8) pays the balance to an address the caller names, and transfer (0xb7760c8f) moves it inside the ledger; none takes a signature. Admin functions (owner 0xa043...d954) set fees and addresses only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-20 (the old root issue): this is not account logic at its signer's address; the recovered address is compared with the maker argument or the caller.
- Ruled out: PQ-16: funds are not trapped; withdraw, withdrawTo and transfer take no signature.
- Ruled out: PQ-15: an order is checked in the same call that fills it, and a maker can already withdraw the balance an order relies on.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A fixed recovery gas: the scanner found no constant gas for the three recoveries; no replay exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
