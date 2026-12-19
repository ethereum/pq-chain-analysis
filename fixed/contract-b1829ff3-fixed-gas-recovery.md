---
id: contract-b1829ff3-fixed-gas-recovery
format: 2
title: Lottery draw needs a proof check with fixed 3,000 gas, which EIP-8151 breaks
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant with no upgrade path; the dormant draw can be reopened, and then dies
  at EIP-8151.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  code: bytecode
  code_url: https://etherscan.io/address/0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Retire the lottery before EIP-8151: after it no round can draw, and the owner''s takeAll is what moves
  its stakes out.'
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 60006001610bb8f1
  says: the runtime code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-guard
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 163373ffffffffffffffffffffffffffffffffffffffff1614151561062c57600080fd5b6000610639858585611019565b60ff1614151561064857600080fd
  says: the callback reverts unless CALLER is the callback address and the proof check at 0x1019 returns 0
  for:
  - action
  - evidence-2
  - what
- id: ledger
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the code holds the first half of Provable's fixed Ledger public key, used by the random proof check
  for:
  - evidence-1
  - what
- id: sel-cb
  selector: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Provable proof callback
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: owner
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: owner()(address)
  is: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  says: the owner is 0x67de...8589
  for:
  - action
- id: ownercode
  code: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: takeall-owner
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  data: '0xde3bcb97'
  from: '0x67decb8b210254841fa74b51a0367cbcaf168589'
  is: 0x
  says: takeAll succeeds when the owner calls it
  for:
  - action
- id: takeall-other
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  data: '0xde3bcb97'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: takeAll reverts for anyone else
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  is: '0'
  says: the lottery holds no ETH
  for:
  - what
- id: tickets
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: ticketsBought()(uint256)
  is: '0'
  says: no ticket is sold in the current round
  for:
  - what
- id: resolver-bc
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code uses Provable's mainnet resolver 0x1d3b...06ed
  for:
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's first known sender is not a registered callback address
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - evidence-3
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code
  for:
  - evidence-3
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - evidence-3
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: the first sender had sent 584,553 transactions by block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and none since
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second sender was at 63,418 at block 13,000,000
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: it was at 63,426 at block 14,000,000 (January 2022)
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and has sent nothing since
  for:
  - what
- id: cb2-to-cb3
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 5b6105e58282600060405180
  says: the two-argument callback builds empty proof bytes before entering the guarded routine
  for:
  - what
- id: jackpot
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: jackpot()(uint256)
  is: '1420000000000000000'
  says: the recorded jackpot is 1.42 ETH, more than the balance
  for:
  - what
- id: jackpotcut
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: jackpotCut()(uint256)
  is: '100000000000000000'
  says: each filled round adds 0.1 ETH to the recorded jackpot
  for:
  - what
- id: tokencut
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: tokenCut()(uint256)
  is: '100000000000000000'
  says: the draw also reserves 0.1 ETH for the bonus contract
  for:
  - what
- id: winner
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: winnerPrize()(uint256)
  is: '1000000000000000000'
  says: the winner's prize is 1 ETH
  for:
  - what
- id: pool
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: ticketPool()(uint256)
  is: '25'
  says: a round is 25 tickets
  for:
  - what
- id: price
  call: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  fn: ticketPrice()(uint256)
  is: '50000000000000000'
  says: a ticket costs 0.05 ETH, so a full round brings 1.25 ETH
  for:
  - what
- id: jp-add
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 600654600754101515610a2957610941600d54600b5461188b90919063ffffffff16565b600b819055
  says: when the last ticket is bought, jackpot (slot 11) is increased by jackpotCut (slot 13)
  for:
  - what
- id: bank-sub
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 600f54600b5461188b90919063ffffffff16565b3073ffffffffffffffffffffffffffffffffffffffff163161183e90919063ffffffff1656
  says: after the prize, the draw computes balance.sub(jackpot + tokenCut) with a checked subtraction
  for:
  - what
- id: sel-getrandom
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 63aacc5a17146104ca57
  says: the dispatcher sends getRandom() to 0x04ca
  for:
  - evidence-3
  - justification
- id: getrandom-open
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 5b6104d2610b8f565b005b3415
  says: getRandom's entry at 0x04ca has no CALLVALUE check (the next function has one), so it accepts ETH
  for:
  - evidence-3
  - justification
- id: getrandom-body
  bytecode: '0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69'
  has: 5b6000806000806007935060009250620493e09150
  says: getRandom's body at 0x0b8f goes straight to a random query (7 bytes, 300,000 gas) with no caller check
  for:
  - evidence-3
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-b1829ff3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Provable lottery: its random-proof check calls the precompile with a fixed 3,000 gas (0x410b)
    and guards the draw; no proxy or upgrade. CRITICAL, PQ-14: a gas amount fixed in code with no update path. The
    first refuter showed the draw is short of ETH today by its own jackpot accounting; the redo author showed anyone
    can top it up through getRandom (an eth_call with 2 ETH succeeds), so the draw is dormant, not closed, and the
    card now says so. Second-round refuter agreed. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Provable lottery: its random-proof check calls the precompile with a fixed 3,000 gas (0x410b) and guards the draw; no proxy or upgrade. CRITICAL, PQ-14: a gas amount fixed in code with n..."
  claims: "8778ec1c4d6228ee3a4f309415bbc5fa27f398a0bd0b2952bd1b0668c3fedc77"
related: []
---

## What happens

The lottery draws only in Provable's callback, which needs a random proof whose signature checks get a fixed 3,000 gas: under EIP-8151 they fail. Today it is dormant: it holds nothing, a draw needs about 1.4 ETH more than a full round brings, and Provable's known senders are silent since early 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69#code) calls the signature precompile with a constant 3,000 gas and holds Provable's fixed Ledger key.
- Its [__callback](https://etherscan.io/address/0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69#code) reverts unless the sender is Provable's callback address and the proof check returns 0.
- Its [getRandom](https://etherscan.io/address/0xb1829ff3f01e0c594b9e1324e1f7574c7e136d69#code) takes ETH from anyone, so the shortfall can be topped up; Provable's connector admin can register a sender.

## Reviewer notes

### Mechanism

Unverified; read from the bytecode and a decompilation. __callback(bytes32,string,bytes) at 0x5f4-0x648 reverts unless CALLER is oraclize_cbAddress and the proof check at 0x1019 returns 0; the 2-argument callback enters the same routine with empty proof. The session-key and Ledger-key checks recover through safer_ecrecover, whose only precompile call is PUSH2 0x0bb8 CALL at 0x410b; under EIP-8151 it fails, the proof is rejected and the callback reverts. The draw pays winnerPrize (slot 10, 1 ETH) and then sends bank balance.sub(jackpot+tokenCut) with a checked sub (0x1707-0x1740, 0x183e). At the block: balance 0, ticketsBought 0, jackpot 1.42 ETH, jackpotCut and tokenCut 0.1 ETH, 25 tickets at 0.05 ETH; filling a round adds jackpotCut to jackpot (0x91e-0x946), so a draw needs about 1.37 ETH beyond the 1.25 ETH a round brings and reverts today without it. getRandom (0x04ca -> 0x0b8f) has no CALLVALUE or CALLER check: it sends a random query (7 bytes, 300,000 gas) and keeps the ETH the fee leaves (no CALLER transfer on that path); an eth_call with 2 ETH from 0x...dead succeeds at the block. So anyone can top up the shortfall, and the connector's admin can register a callback sender: the path is dormant, not closed. takeAll (owner) sends the whole balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed by the jackpot accounting (refuter): the draw reverts today unless about 1.4 ETH more is in the contract, but getRandom is payable, open to anyone, and keeps what the fee leaves (eth_call with 2 ETH from 0x...dead succeeds at the block; no transfer to CALLER on its path), so the shortfall can be topped up; plain transfers are refunded by the fallback.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, there is no upgradeTo and no DELEGATECALL; the 20 selectors are getters, buyTicket, getRandom, forceRoll, takeAll and the two callbacks, none a setter.
- Ruled out: funds locked: the owner 0x67de...8589 (no code) can call takeAll, which succeeds from the owner and reverts from another address at the block.
- Ruled out: a draw without the proof: the 2-argument __callback passes empty proof bytes into the same guarded routine; forceRoll and buyTicket only request randomness.
- Ruled out: the fixed Ledger key as a separate fixed-signer issue: it is checked only inside this 3,000-gas recovery, so this card covers it.
- Ruled out: the verified GAME lottery family (for example 0xe150b693404a433b1c822c113f3fa84fe8e2c255) shares the owner pattern and functions but is other code (no bank or token cut); it has its own cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
