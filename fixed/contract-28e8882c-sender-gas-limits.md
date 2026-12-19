---
id: contract-28e8882c-sender-gas-limits
format: 2
title: Signed ETH deposits sent with tight gas limits can run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real deposit had about 124 gas to spare before its guard reset's 2,300-gas floor; depositors set
  their own limits.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  code: decompiled
  code_url: code/0xb290d8f1f68f40250d0fc6e0c62f8c04dec2fc89293c6f742807b79e644343f2.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 34148
  basis: held
activity:
  txs_90d: 426
impact: liveness
action: Tell depositors, and the wallet or site that sets their gas limit, to re-estimate deposit gas once EIP-8151
  is active.
evidence_level: bytecode
checks:
- id: rec-gas
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - evidence-1
  - what
- id: caller-eq
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 33612d2582866128ca565b6001600160a01b031614
  says: the recovered address is compared with CALLER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: err-str
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 4974206973206e6f742076616c696420726170696420436c696e6521
  says: a mismatch reverts with It is not valid rapid Cline!
  for:
  - evidence-1
  - what
- id: guard
  storage: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the reentrancy guard rests at 1, so its reset after a call earns a 2,800 refund
  for:
  - evidence-2
  - justification
  - what
- id: tx-dep
  tx: '0x8da20597c2b4aab4efb39ee6ec813c1311fcbc88772fbcf32eca973942e6ccd6'
  to: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  ok: true
  says: a real 0.003 ETH deposit, limit 46,230, gasUsed 41,127, succeeded
  for:
  - evidence-2
  - justification
  - what
- id: dep-log
  logs: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  topic: '0x3d0d944abc617505cc2ee0f898da5889c7d5781acc1743eb254382a632eab422'
  from: 26427621
  to: 26427621
  count: 1
  says: the contract logged one deposit event in that block
  for:
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x21074c300dda589fad32658f3dc45f46b45dbe62'
  is: empty
  says: 'the depositor has no code: its own wallet set the gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: tx-other
  tx: '0xaec517bbd67aee7231ba58a40475a7021a1a9dd58341958d23016971f04e8ab0'
  to: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  ok: true
  says: a real signed call to this contract, limit 91,180, gasUsed 76,970, succeeded
  for:
  - evidence-3
- id: r-today
  replay: '0xaec517bbd67aee7231ba58a40475a7021a1a9dd58341958d23016971f04e8ab0'
  run: today
  ok: true
  says: the replay reproduces the real receipt, 76,970 gas
  for:
  - evidence-3
  - what
- id: r-8151
  replay: '0xaec517bbd67aee7231ba58a40475a7021a1a9dd58341958d23016971f04e8ab0'
  run: eip8151
  ok: true
  says: under EIP-8151 that call passes using 77,170 gas, 200 more
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  is: '280856392916240320'
  says: the contract holds about 0.281 ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  is: '31794757130'
  says: the contract holds 31,794.757130 USDT
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 200 gas to a recovery of a warm address, 3,100 of a cold one
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-28e8882c, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Real deposits leave 2,303 gas unspent before refunds'' is false as a plural.
    The same sender''s other deposit, 0xdcc10bc6…, was sent with 300,000 gas and used 41,127. Fix: ''A real deposit
    was sent with 124 gas to spare before its guard reset''s 2,300-gas floor; depositors set their own limits.''
    (Or ''One real deposit left 2,303 gas unspent before refunds, close to the 2,300 floor at its guard reset; depositors
    set their own limits.''); what-2 and evidence-2: 5,103 is presented as the  (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified deposit contract: each signed ETH deposit''s signature must recover to the (warm) caller
    through ecrecover with no fixed gas; EIP-8151 adds 200. Deposit 0x8da2...ccd6 (limit 46,230) had about 124 gas
    spare (smallest passing 46,106; reader''s and refuter''s eth_call bisects) before the guard reset''s 2,300-gas
    floor, so it fails as sent. Depositors set their limits. LOW PQ-18, liveness, candidate (no replay of this deposit).
    Refuter objected to the plural ''real deposits'' and the 5,103 slack; the reader applied the refuter''s wording
    and resubmitted ACCEPTED.'
related: []
---

## What happens

This unverified contract takes signed ETH deposits; each signature must recover to the caller, through a recovery with no fixed gas amount. EIP-8151 adds 200 gas to that recovery, the caller being warm; a real deposit sent with 46,230 gas had only about 124 to spare, so it fails as sent.

## Evidence

- [Runtime code](https://etherscan.io/address/0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9#code) calls the ecrecover precompile with no fixed gas amount and requires the result to equal the caller.
- [A real deposit](https://etherscan.io/tx/0x8da20597c2b4aab4efb39ee6ec813c1311fcbc88772fbcf32eca973942e6ccd6) of 0.003 ETH used 41,127 of its 46,230 gas after its reentrancy guard's 2,800 refund; that reset needs over 2,300 gas left.
- [A replayed call](https://etherscan.io/tx/0xaec517bbd67aee7231ba58a40475a7021a1a9dd58341958d23016971f04e8ab0) that recovers its sender uses 200 gas more under EIP-8151 and passes within its limit.

## Reviewer notes

### Mechanism

Unverified code, read from my own disassembly with the decompiler as a lead. The deposit (selector 0x336d477f) takes a reentrancy guard (slot 0: 1, set to 2, reset to 1 as its last write) and calls a check it shares with the other signed functions: the 65-byte signature is recovered with a STATICCALL to address 1 given GAS (code offset 10,531) and the result must equal CALLER (offset 11,547), else the call reverts with It is not valid rapid Cline!. The caller is already warm, so EIP-8151 adds 200 gas per recovery, as the replay of 0xaec517bb shows (76,970 today, 77,170 under EIP-8151). Deposit 0x8da20597 (block 26,427,621) from 0x21074c30...be62, an account without code: limit 46,230, gasUsed 41,127 after the guard's 2,800 refund, so 2,303 gas stayed unspent. EIP-2200 lets an SSTORE run only with more than 2,300 gas left, and the guard's reset is the deposit's last write, so 200 more gas taken earlier leaves that write too little. No replay of this deposit is in the dossier; that more gas fixes it rests on the recovery being given all but 1/64 of the remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given GAS, and the replayed call passes under EIP-8151 within its own limit.
- Ruled out: the cold price of 3,100: the recovered address must equal the caller, which is already warm when the recovery runs, so EIP-8151 charges the warm price, 200.
- Ruled out: the old card's failing replay of 0x8da20597...ccd6: the dossier holds no run of it; its only replay, 0xaec517bb...8ab0, passes.
- Ruled out: every deposit failing: of the 27 deposits logged from block 25,790,999 to 26,438,999, 10 (from 6 senders) left 5,103 gas after refunds, 11 left 5,340 or 5,341, and 6 left more.
- Ruled out: another signed step in 0x8da20597c2b4aab4efb39ee6ec813c1311fcbc88772fbcf32eca973942e6ccd6: it is its sender's direct call of the deposit, which checks only the sender's own signature.
- Ruled out: whose money: the contract holds about 0.281 ETH and 31,794.757130 USDT, but whose balances these are is not shown from unverified code.
- Ruled out: Reader's eth_call at block 26,427,620 (sender, same data): limits from 46,106 up succeed, 46,030-46,105 got no gateway answer (like a 40,000 call); about 124 spare, below the 200 the warm recovery adds. Not re-runnable (call checks take no gas).

### Questions

- Replay 0x8da20597c2b4aab4efb39ee6ec813c1311fcbc88772fbcf32eca973942e6ccd6 (block 26,427,621) with runs today, eip8151 and eip8151_more_gas: the old card says it fails under EIP-8151 and passes with more gas, but the dossier holds no run of it, so that it fails rests on its 2,303 gas unspent before refunds against EIP-2200's 2,300 floor for the guard's last write.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
