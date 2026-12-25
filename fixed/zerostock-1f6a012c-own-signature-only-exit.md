---
id: zerostock-1f6a012c-own-signature-only-exit
format: 2
title: ZeroStock signed orders stop filling for makers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the counterparty sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  name: ZeroStock
  code: bytecode
  code_url: https://etherscan.io/address/0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90066ba62b841267c2810077b5d17527eefa4b00'
value:
  usd: 390
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Fill or abandon open signed orders and withdraw the credited balance before moving a trading account to
  real code.
evidence_level: bytecode
checks:
- id: contract
  code: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  is: contract
  bytes: 10533
  says: the address runs 10,533 bytes of deployed code, not a delegation
  for:
  - notes
- id: sel-trade
  selector: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: the code dispatches the exchange's trade entry, which takes the maker, the signature and the amount as arguments
  for:
  - what
- id: sel-withdraw
  selector: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: withdraw(uint256)()
  says: the code dispatches withdraw(uint256), a direct call that pays the caller
  for:
  - action
  - justification
  - what
- id: sel-wdtoken
  selector: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: withdrawToken(address,uint256)
  says: the code dispatches withdrawToken(address,uint256) for credited token balances
  for:
  - notes
- id: sel-deposit
  selector: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: deposit(address)
  says: the code dispatches the deposit entry that credits balances
  for:
  - notes
- id: no-erc1271
  bytecode: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  has: 1626ba7e
  absent: true
  says: the code nowhere holds the final ERC-1271 signature-acceptance selector
  for:
  - evidence-1
  - what
- id: recover-eq
  bytecode: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  has: 9003909101925090865af1158015610a15573d6000803e3d6000fd5b50505060206040510351600160a060020a0316148015610a355750884311
  says: the trade body calls the recovery precompile with all remaining gas and compares the recovered address,
    then the order's expiry
  for:
  - evidence-1
  - what
- id: name-call
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: name()(string)
  is: ZeroStock
  says: the contract's name() returns ZeroStock
  for:
  - name
- id: eth-total
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  is: 216172089780098642
  says: the exchange holds 0.216 ETH at the block
  for:
  - evidence-3
  - whose
- id: admin-credit
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x90066ba62b841267c2810077b5d17527eefa4b00'
  is: 10904915891256275
  says: the admin address itself holds a credited 0.011 ETH balance
  for:
  - evidence-3
  - whose
- id: tg-custody
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0xcfbf70e33d5163e25b0dad73955c1bd9e8cd8ba2'
  - '0xd0b5ede78e034166ae6217be60ed7206c9b1ea1a'
  is: 20868349153648557
  says: the exchange still owes a depositor a credited token balance the pricing tool does not price
  for:
  - whose
- id: fills-recorded
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0xeef69c45bdcd8cd3c3f845020bfc9b4fb5035f1d'
  - '0x5ed9e587d1bb65b54b2f83240da02fde829c99ff67fa3200c6654d1e5d09d631'
  is: 250000000000000000000
  says: the fill of the recorded signed order stands at its full ordered amount
  for:
  - notes
- id: historical-tx
  tx: '0x9d9ab26b518eb743c9fb7bac1f885909a5d77faaf6c45ba6b59980f70f86a3c6'
  to: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  ok: true
  says: the recorded trade of block 11,661,124 succeeded
  for:
  - evidence-2
- id: trade-event
  logs: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  topic: '0x48ff82aefa7342f35d79202e69327025e824234888fba3c16ca6ea0d0a62554a'
  topics:
  - '0x5ed9e587d1bb65b54b2f83240da02fde829c99ff67fa3200c6654d1e5d09d631'
  from: 11661124
  to: 11661124
  has: d0b5ede78e034166ae6217be60ed7206c9b1ea1a
  says: the trade's event, found by its indexed order hash, names the transaction's sender as the counterparty
  for:
  - notes
- id: trade-replay
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  data: '0x0a19b14a000000000000000000000000cfbf70e33d5163e25b0dad73955c1bd9e8cd8ba200000000000000000000000000000000000000000000000d8d726b7177a800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e2c284391c0000000000000000000000000000000000000000000000000000000000000b20d0f0000000000000000000000000000000000000000000000000000000000041615000000000000000000000000eef69c45bdcd8cd3c3f845020bfc9b4fb5035f1d000000000000000000000000000000000000000000000000000000000000001b19344875ecdd38681e3749bb17012ef86d11506942f17e3757a153ebf297c0e92f4ec1658a8c4da260d7966a505f89f6b95f2bcc6a589ed65d55f12ad2ea491c00000000000000000000000000000000000000000000000d8d726b7177a80000'
  from: '0xd0b5ede78e034166ae6217be60ed7206c9b1ea1a'
  at: 11661123
  is: 0x
  says: the recorded order's exact calldata, run against the state before its block, succeeds
  for:
  - evidence-2
  - what
- id: eq-check
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  data: '0x0a19b14a000000000000000000000000cfbf70e33d5163e25b0dad73955c1bd9e8cd8ba200000000000000000000000000000000000000000000000d8d726b7177a800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e2c284391c0000000000000000000000000000000000000000000000000000000000000b20d0f000000000000000000000000000000000000000000000000000000000004161590066ba62b841267c2810077b5d17527eefa4b00000000000000000000000000000000000000000000000000000000000000001b19344875ecdd38681e3749bb17012ef86d11506942f17e3757a153ebf297c0e92f4ec1658a8c4da260d7966a505f89f6b95f2bcc6a589ed65d55f12ad2ea491c00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xd0b5ede78e034166ae6217be60ed7206c9b1ea1a'
  at: 11661123
  reverts: true
  says: the same order naming a different maker reverts, with every balance the trade reads in place
  for:
  - evidence-2
  - what
- id: admin-withdraw
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: withdraw(uint256)()
  args:
  - 10904915891256275
  from: '0x90066ba62b841267c2810077b5d17527eefa4b00'
  is: 0x
  says: the admin's full credited balance pays out on a direct call at the block
  for:
  - evidence-3
  - justification
  - what
- id: wd-gated
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: withdraw(uint256)()
  args:
  - 1000000000000000000
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: a withdraw above the caller's credited balance is refused
  for:
  - notes
- id: wd-credit
  call: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  fn: withdraw(uint256)()
  args:
  - 1000000000000000
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281':
      stateDiff:
        '0x2869944db483752af34795e284f85b537d9d3d143feaa72ab7f3658d50649abc': '0x00000000000000000000000000000000000000000000000000071afd498d0000'
  is: 0x
  says: with a credited balance, the same direct call pays out
  for:
  - action
  - what
- id: eip1967
  storage: '0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the code is fixed at the address'
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f6a012c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-16 is marked Fixed by: vouch, and a card of such a pattern stays a finding only with
    unfixed and the reason the amended text does not cover it; the card''s own sentences give that reason (the fill''s
    recovery runs in the counterparty''s transaction, where the maker''s code cannot have run first) but the card
    carries no unfixed, so add unfixed: no-vouch (the card was edited after this answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An EtherDelta-style exchange, unverified code judged from a decompilation and bytecode at the block:
    trade() recovers the order signature, requires it to recover to the maker named in the call, and moves the maker''s
    credited balance to the counterparty; withdrawals need no signature. PQ-16, INFORMATIONAL migration notice,
    impact liveness: a maker whose account takes real code loses order fills while its balance stays withdrawable
    by direct call. unfixed: no-vouch - the fill''s recovery runs in the counterparty''s transaction, where the
    maker''s code cannot have run first, and the maker does not send the trade. Correction from the census read:
    it named third-party, but the signer is the one who loses, so no-vouch fits; the refuter''s single objection,
    that the draft lacked the unfixed reason its own sentences showed, was resolved that way. Card rests on bytecode
    and selector checks plus a replay of the recorded fill of block 11661124 against the state before it.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles on the checks: the recorded fill replays against the earlier state and the maker comparison reverts; the direct withdraw pays a credited caller."
  claims: "fef93cb1a174b0af68befd0d5d6bb062108786dc27f467f018c836c21093961f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the counterparty sends the call and loses the trade when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The counterparty sends the call and loses the trade if the maker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "d7768069af92b2c5def5f3e30e8adc340e2277d8b98b9aa92d4992596a723856"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade-event shows the sender is the counterparty and loses the trade when the maker's signature fails; withdraw needs no signature: covered"
  claims: "d7768069af92b2c5def5f3e30e8adc340e2277d8b98b9aa92d4992596a723856"
related: []
---

## What happens

This exchange fills signed orders: trade must recover the order's maker and moves its balance to the counterparty. Withdrawals need no signature. The counterparty sends the call and loses the trade if that signature fails, so it can call the maker's wallet first, which vouches.

## Evidence

- [trade()](https://etherscan.io/address/0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281#code) recovers the order's signature and requires it to match the maker; an EIP-7702 delegation still recovers.
- [trade](https://etherscan.io/tx/0x9d9ab26b518eb743c9fb7bac1f885909a5d77faaf6c45ba6b59980f70f86a3c6) passes its signature check on the state before its block; naming another maker reverts.
- The exchange holds [0.216 ETH](https://etherscan.io/address/0x1f6a012ce22a53fedbcb1e684aa46bcb0a3ff281) of credited balances; 0.011 ETH is credited to the admin address, which withdraws it directly.

## Reviewer notes

### Mechanism

The dispatcher routes the exchange's trade signature to a body that that hashes the order arguments, calls the signature-recovery precompile with all remaining gas, masks the recovered value to an address and requires it to equal the maker argument, and requires the order's expiry to be above the block number. The code holds no ERC-1271 selector. The fill is recorded under the maker and the order hash (the hash the trade event carries as its indexed topic) and the balances move: the recorded trade's block took 0.0175 ETH of credited balance from the maker's address, credited the maker's token balance with the fill less the fee (fee 1.5e15 per 1e18 of the filled amount, credited to the wallet's balances), took the same from the taker's token balance and paid the taker the ETH. withdraw(uint256) and withdrawToken(address,uint256) read the caller's own credited balance (tokens[token][user], slot 5, ETH as the zero token) and pay it to the caller with a 2,300-gas transfer; deposit(address) and depositForUser(address) credit what is sent. The owner and the fee wallet are the same EOA; the setters sit behind a caller comparison with that owner; the successor and predecessor addresses are the zero address; the EIP-1967 slot is empty. Replayed: the recorded order's calldata succeeds against the state before its block; naming a different maker reverts with every balance read in place. The counterparty sends the call and loses the trade when the maker's signature fails, so it can call the maker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the final selector bytes are absent from the runtime code.
- Ruled out: A fixed gas amount at the recovery precompile: the call takes all remaining gas, so the change's new pricing does not affect it by itself.
- Ruled out: A proxy or upgrade: the EIP-1967 implementation slot is empty and the code is not a delegation; nothing here can be upgraded in place.
- Ruled out: A sender-gas-limit failure: the dossier and the study's replay record list no transaction of this contract to re-run.
- Ruled out: A second balance-moving way without the signature: no on-chain order-posting or cancel entry exists in the dispatch, and the other entries move the caller's own balances only.

### Questions

- How long the exchange has been quiet: the census counted 61 recoveries of this code with one caller and the last at block 11,661,124; the reader's wider log reads would date its dormancy and confirm no signed trade since.
- Which tokens the exchange holds in custody beside the one the checks show: deposits credit any token, and the pricing tool prices none held here.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
