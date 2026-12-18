---
id: contract-a926e1ab-withdraw-needs-no-code
format: 2
title: Players whose accounts take real code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then the withdrawal refuses it.
category: migration-notice
pattern: PQ-26
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  code: decompiled
  code_url: code/0x225a0117ea41045e68e52430257ec142c8c493f8fe08c102a106a6af7038f42d.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2139
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell players to withdraw before their accounts take real code; after that only the operator key's sweep
  can move their funds.
evidence_level: bytecode
checks:
- id: gate-string
  bytecode: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  has: 4e6f20636f6e74726163742063616c6c7320616c6c6f776564
  says: the code carries the revert reason "No contract calls allowed"
  for:
  - justification
  - what
- id: caller-with-code
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x973cbcd800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: No contract calls allowed
  says: the withdrawal called from an address with code reverts at the code check
  for:
  - evidence-1
  - justification
  - what
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the caller of the code-check calls has code
  for:
  - evidence-1
  - what
- id: caller-without-code
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x973cbcd800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'It is not valid rapid Cline! '
  says: the same call from an address without code passes the code check and reaches the signature check
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: caller-with-code-2
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x4199c94e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: No contract calls allowed
  says: the second withdrawal called from an address with code reverts at the code check
  for:
  - what
- id: caller-without-code-2
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x4199c94e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'It is not valid rapid Cline! '
  says: the second withdrawal from an address without code passes the code check
  for:
  - what
- id: no-proxy
  storage: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the game is no EIP-1967 proxy
  for:
  - action
- id: sweeper
  bytecode: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  has: 73e1e7913e08cd1b7dea896fff676f83dbb773b8fd
  says: the code holds the fixed address of the sweep function
  for:
  - what
- id: sweeper-key
  code: '0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd'
  is: empty
  says: the fixed address is a key account with no code at the block
  for:
  - action
  - what
- id: sweep-by-key
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x51ceceb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd'
  is: 0x
  says: the sweep of the contract's USDC and ETH succeeds when the fixed operator key calls it
  for:
  - action
  - what
- id: sweep-by-other
  call: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  data: '0x51ceceb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x00000000000000000000000000000000000000aa'
  reverts: true
  says: the same sweep reverts for a caller other than the operator key
  for:
  - action
  - what
- id: sweeper-live
  nonce: '0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd'
  min: 37
  says: the operator key has sent transactions
  for:
  - action
  - what
- id: unpaused
  storage: '0xa926e1ab93ae51cd7482855cb383e9f0d6e90661'
  slot: '0x6'
  is: '0x00000000000000000000000081bf184ff676bdd0af3c03f0a4f1e3e0356d90ec'
  says: the pause byte above the address in slot 6 is clear
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a926e1ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: an EIP-7702-delegated player is refused only while delegated; it can clear the delegation
    and withdraw, so its balance does not stay out of reach. Only real code locks it.; what-2/action: the live operator
    key 0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd can sweep the whole ETH and token balance (0x51ceceb9), so a
    migrated player''s funds are not out of everyone''s reach; the card should say only the operator can then move
    them. (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Game contract, not an account''s own logic: deposit and withdrawals refuse any caller with code
    before checking the caller''s own signature. Moved to withdraw-needs-no-code, PQ-26 INFORMATIONAL. Refuter objected
    that a 7702 delegation can be cleared and that the operator key can sweep the balance: reader corrected the
    text and action and added sweep checks. Whose money it is and who holds the operator key stay open questions.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both withdrawals revert 'No contract calls allowed' from a caller with code and pass that check from one without; the sweep succeeds only from the live hard-coded key; slot 6 shows unpaused."
  claims: "011cb32e55fc926b348975aeb029004ebb2166f77a59cfbfe659c9002eb2b061"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "c92c201a34737b495d33500b5e4284d0ae49cbc62f1c917fdfbb6db45fd0f124"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Deposit and both withdrawals revert 'No contract calls allowed' from a caller with code and pass from one without; the only other exit is the sweep gated on the live key, pause clear at the block."
  claims: "9cdd3d557e1ccbebb65ba1372126bd5a4a2e9fc632209e762374d7b572166d6d"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both withdrawals revert 'No contract calls allowed' from a caller with code and pass from one without; the only other exit is the sweep gated on the live hard-coded key, pause clear at the block."
  claims: "861020a6f3480f4f303a0697a67086cd7454bd83644eb39a3bb667cfe5fabd6d"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every gate, sweep, operator and pause claim matches the re-run checks and the decompiled code, and the new amended-EIP-8151 ref backs 'the check reads code, so neither amendment helps'."
  claims: "236120911966c308289a9d307f3306be2ce26c25dc8baf7a4384b777a6759550"
related: []
---

## What happens

This unverified game pays ETH deposits out only to a caller with no code. A player whose account takes real code is refused for good (a 7702 delegation until cleared), and its balance moves only by the operator's sweep. The check reads code, so neither amendment helps.

## Evidence

- The [withdrawal](https://etherscan.io/address/0xa926e1ab93ae51cd7482855cb383e9f0d6e90661#code) reverts "No contract calls allowed" for a caller with code and passes that check for one without.

## Reviewer notes

### Mechanism

Decompiled code. Deposit 0x336d477f and the two withdrawals 0x973cbcd8 and 0x4199c94e each require msg.sender to have no code ('No contract calls allowed'; CALLER EXTCODESIZE ISZERO appears six times in the runtime code), then a 65-byte signature whose recovered address equals msg.sender ('It is not valid rapid Cline! '). The withdrawals pay the caller's own balance with a 2,300-gas transfer. The pause flag (slot 6, byte 20) is clear at the block. The fee setter is gated on slot 5, which holds 0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd. Function 0x51ceceb9, callable only by that same address hard-coded in the code (no code, nonce 37 at the block), sends the contract's ETH and a token's balance to that address, not to players; at the block a call of it with USDC from that address succeeds and the same call from another address reverts. An account with an EIP-7702 delegation reads as having code and is refused, but its key can clear the delegation and then withdraw; an account with real code cannot, and its balance can then move only through this sweep. No transaction called the contract in the 90 days to the block; the study's table shows recoveries from block 21,187,777 to 23,854,742. The same game runs at 0x6f0d563eee0aee5154474129fc45110ca12d6a58, filed on its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- whose: deposits credit players and the withdrawal pays a caller's own balance, so the held balance is users' (the caller-without-code path); the per-player split of the 0.58 ETH and the tokens is not established.
- Not established: who holds the fixed sweep key 0xe1e7913e…8fd; the sweep is that key's own exit and does not change what locks.
- Ruled out: the row's old issue (account logic accepting only the account's own key): this is a game contract, not an account's logic; the recovered address is compared with msg.sender, which must already have no code, so EIP-8151 changes nothing on this path.
- Ruled out: an ERC-1271 path or a fixed recovery gas: none seen in the decompiled code; the scanner found no constant gas for the recovery.
- Ruled out: a proxy: the EIP-1967 slot is empty and the tool reads the contract as not upgradeable.
- Ruled out: a withdrawal that skips the code check: both withdrawals tried revert at it for a caller with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
