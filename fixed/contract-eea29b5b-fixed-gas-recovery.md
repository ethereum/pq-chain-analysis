---
id: contract-eea29b5b-fixed-gas-recovery
format: 2
title: Balloon lottery can never draw a winner once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Every oracle proof fails under the new price, and the code has no way to change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  code: bytecode
  code_url: https://etherscan.io/address/0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e47a3c07811e3f5f142c9e7b172af5e76f98ab4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this game and warn players not to buy balloons before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  has: 60208160808360006001610bb8f1
  says: the call to the signature recovery precompile 0x01 gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-sig
  bytecode: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  has: 6132568b601b8787613b8656
  says: the proof's signature check calls the 3,000-gas recovery routine with v = 27
  for:
  - evidence-1
  - justification
  - what
- id: proof-fail
  bytecode: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  has: 5b60ff1615610ea257601b805461ff001916610100179055610ff856
  says: a non-zero result of the proof check sets oracleFailed and skips the draw
  for:
  - evidence-2
  - justification
  - what
- id: retry
  bytecode: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  has: 5b601b54610100900460ff1680156110115750601b5460ff165b156110355760145461102a90600163ffffffff61160e1656
  says: after a failed proof the attempts counter rises and a new oracle query is sent
  for:
  - evidence-2
  - what
- id: query-log
  bytecode: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  has: 4f7261636c697a65207761732073656e7420666f722067656e65726174652072
  says: the query routine logs 'Oraclize was sent for generate r(andom number)'
  for:
  - evidence-2
  - what
- id: cb-caller
  bytecode: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  has: 610e24611722565b600160a060020a03163314
  says: the proof callback requires the caller to be the oracle's callback address
  for:
  - what
- id: buy-price
  bytecode: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  has: 5b600e546000908210156107db57
  says: a purchase requires the ETH sent to be at least the stored price
  for:
  - what
  - whose
- id: buy-msg
  bytecode: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  has: 536f7272792c207072696365206973206c6f776572207468616e206578706563
  says: the purchase reverts with 'Sorry, price is lower than expec(ted)'
  for:
  - what
  - whose
- id: total-zero
  call: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  fn: totalBalloons()(uint256)
  args: []
  is: '0'
  says: no balloon of a current round is sold at the block
  for:
  - what
- id: reveal-off
  call: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  fn: canRevealWinner()(bool)
  args: []
  is: 'false'
  says: no draw is pending at the block
  for:
  - what
- id: no-proxy
  storage: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: cb1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the older Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: cb1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the older Oraclize callback sender has sent nothing since
  for:
  - what
- id: cb2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the later Oraclize callback sender's count in August 2021
  for:
  - what
- id: cb2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: cb2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: it has sent nothing since January 2022
  for:
  - what
- id: oar
  storage: '0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179'
  slot: '0x1'
  is: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the game reads the Oraclize address resolver
  for:
  - what
- id: oar-conn
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  args: []
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the resolver points to the Oraclize connector
  for:
  - what
- id: cb2-was
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  args: []
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 12000000
  is: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  says: the oracle's connector, which this game reads (slot 1 holds its resolver), accepted that sender as callback
    sender in 2021
  for:
  - what
- id: cb2-gone
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  args: []
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: at the block the connector no longer accepts that sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-14
reviews:
- who: r-eea29b5b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: An unverified balloon lottery that checks each Oraclize random-number proof with a fixed 3,000
    gas for the ecrecover precompile; a failed proof only marks the query failed and asks again, with no limit,
    nothing else sets a winner, and the code cannot change. Re-rated from HIGH to CRITICAL (PQ-14: a gas amount
    fixed in code with no update path, whatever it holds): under EIP-8151 no winner can ever be drawn. Dormant today:
    no round open, 0 ETH, the oracle''s callback senders idle since January 2022, but anyone can buy balloons and
    the connector owner can add a callback sender again. Whether buyers can reclaim ETH after a failed draw stays
    an open question on the card, which keeps it a candidate. The refuter agrees; no correction to the author''s
    draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node; the one unmatched header line is the card's open question on refunds, which keeps it a candidate. The bytecode checks show the proof check calls the ecrecover precompile with a fixed 3,000 gas and fails the draw on failure, with no update path; AGENTS.md rates a fixed gas amount with no update path CRITICAL (PQ-14) whatever the contract holds."
  claims: "533059cf4f8b11107c5b20d2339d463018e730ea4b2a5a26a74409500a8f79ba"
related: []
---

## What happens

This lottery sells balloons for ETH and picks winners with an Oraclize random number. It gives the proof's signature recovery a fixed 3,000 gas; once recovery costs more, every proof fails and no draw completes. No round is open, and the oracle's known senders went silent in January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179#code) calls the signature recovery with a constant 3,000 gas while checking the oracle's proof.
- When the proof check fails, the oracle callback in the [deployed code](https://etherscan.io/address/0xeea29b5b5ae2e0e611d980152f9fbc893bc7c179#code) marks the oracle failed and asks it again.

## Reviewer notes

### Mechanism

The proof callback __callback(bytes32,string,bytes) requires the caller to be the connector's cbAddress (0x0e24-0x0e33) and the reveal flag (slot 0x1b byte 0) to be set, then runs the Oraclize randomDS proof check (0x18f6). Its verifySig calls safer_ecrecover (0x3b86) with v=27: CALL to 0x01 with constant 3,000 gas (0x3baf), output written over the input; the success flag is kept but the signer read from the output buffer is what is compared with the session key's address. Under EIP-8151 a recovery costs at least 3,200 gas, so the call fails, the buffer still holds the hash, the comparison fails and the proof check returns non-zero. The callback then sets oracleFailed (slot 0x1b byte 1, 0x0e86-0x0e9d), and at 0x0ff8 increments attempts (slot 0x14) and sends a new random query (0x1656, which logs 'Oraclize was sent for generate random number'). Every later proof fails the same way, so the winner is never picked. A draw starts in buyBalloon once totalBalloons (slot 0x0a) equals winnerDetectionTime (slot 0x0c, 10). The address is not a proxy and has no upgrade function; the owner's setters change only price and Oraclize gas settings.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade or proxy path: the EIP-1967 slot is empty and upgradeTo is absent; the tool found no DELEGATECALL.
- Ruled out: a second recovery path or ERC-1271: the 3,000-gas call at 0x3baf is the only call to the precompile, and the signer is the oracle's session key, not a user.
- Ruled out: the path being closed for good: the connector 0x3dbdc81a... no longer returns 0x000042425e06... as its callback sender, but it still has addCbAddress (selector 0x627fd3bb), so the oracle could register a sender again; the callback path is dormant, not closed.
- Ruled out: an owner function that picks a winner without the oracle: none of the 50 selectors does (setPrice, setOraclizeGasLimit, setOraclizeGasPrice, transferOwnership are the owner's).

### Questions

- Does a buyer get the ETH back when the draw of its group never completes? refund(uint256) pays the balloon's price back only when sold exceeds the group's end plus one step (bytecode 0x0b1e-0x0bff); it is not established whether buyBalloon keeps selling while a draw is pending, so impact may be funds-locked rather than liveness.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
