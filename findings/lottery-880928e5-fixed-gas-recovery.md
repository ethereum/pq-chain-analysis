---
id: lottery-880928e5-fixed-gas-recovery
format: 2
title: 'Lottery: only Provable''s sender could warm its 3,000-gas check'
status: confirmed
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  name: Lottery
  code: verified
  code_url: https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 35
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Tell players not to bet: a draw pays only if Provable answers again and warms the signer; the code cannot change.'
evidence_level: source
checks:
- id: gas
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 1004
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  line: 1082
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: ver
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  line: 840
  for:
  - what
- id: cb
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: function __callback(bytes32 _queryId, string _result, bytes _proof)
  says: the oracle callback draws the winner
  line: 1080
  for:
  - what
- id: fail
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: stage = 3;
  says: a failed proof closes the round without paying
  lines:
  - 1084
  - 1085
  for:
  - evidence-2
  - what
- id: pay
  source: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  file: Lottery.sol
  has: winningaddr.transfer(this.balance);
  says: only the success branch pays the balance to the winner
  line: 1091
  for:
  - evidence-2
  - what
- id: stage
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: stage()(uint256)
  is: '2'
  says: the round waits on the random callback
  for:
  - what
- id: n
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: numTickets()(uint256)
  is: '3'
  says: two tickets were sold
  for:
  - what
  - whose
- id: t1
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: tickets(uint256)(address)
  args:
  - 1
  is: '0x8c9bb9c5632309dc9bcc60e2e5a21cc6da7a1079'
  says: first player
  for:
  - what
  - whose
- id: t2
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: tickets(uint256)(address)
  args:
  - 2
  is: '0x947b1b1b9a458f7e7e247ccd363f85a53d829a9d'
  says: second player
  for:
  - what
  - whose
- id: amt
  call: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  fn: bet_amount()(uint256)
  is: '10000000000000000'
  says: each ticket cost 0.01 ETH
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  is: '19212060000000000'
  says: the contract holds 0.0192 ETH, the players' bets less fees
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x880928e59a4ef3e3bb22e596f17081fd19e494c1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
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
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-880928e5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: the study lead (2026-12-01): the card now also says Provable''s two known callback senders are silent since
    early 2022 (REFUTER.md rule), backed by the sender nonce checks; nothing else changed. CRITICAL PQ-14 kept.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by gas (line 1004), cb-sender (line 1082), fail and pay (lines 1084-1091), stage 2 and bal: players lose, only Provable's sender could warm the signer."
  claims: "351be0aa3fbdd1b2b7ed9d16651151e4aa835003d5c058cc0f132fa4667f3728"
related: []
---

## What happens

Lottery's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and two players' bets stay. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) pays the balance only when the proof passes; a failed proof closes the round unpaid.

## Reviewer notes

### Mechanism

__callback (line 1080) requires the Oraclize callback sender; the round timer's answer (queryId1) sets stage 1 (line 1083). Any other answer goes through oraclize_randomDS_proofVerify__returnCode, whose verifySig calls safer_ecrecover: call(3000, 1, ...) at line 1004, a constant 3,000 gas. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call always fails, the proof fails and the callback sets stage 3 without paying (lines 1084-1085); only the success branch sends this.balance to the winner (line 1091). At block 26,438,999 the round is at stage 2 (payout, line 1140, sent the random query and is waiting), with two tickets of 0.01 ETH and 0.0192 ETH held. The owner can start a new round only from stage 3 (line 1098); the balance carries over and that round's draw fails the same way. The only other transfer is payout's 1/150 fee to the owner (line 1139), which needs stage 1, set only by an oracle callback.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another exit for the players' money: the contract has two transfers, the winner's (line 1091) and the owner's 1/150 fee (line 1139), and no selfdestruct.
- Ruled out: the failure being handled: a failed proof sets stage 3 and pays nobody; the balance waits for a later draw that fails the same way.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: the path is dormant, not closed for good: the Provable connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
