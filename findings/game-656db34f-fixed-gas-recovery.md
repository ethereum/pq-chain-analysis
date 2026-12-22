---
id: game-656db34f-fixed-gas-recovery
format: 2
title: 'EtheRate Game: only Provable''s sender could warm its 3,000-gas check'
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
  address: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  name: Game
  project: etherate
  code: verified
  code_url: https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code
  copies: 3
  family: 3506ea2115157e22235a163e82b13159
  upgradeable: 'no'
value:
  usd: 90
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
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1175
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1662
  has: require(msg.sender == oraclize_cbAddress());
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: ver
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1014
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1660
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public
  says: the oracle callback runs the draw
  for:
  - what
- id: revert
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1663
  has: require (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0);
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1604
  has: winnerAddress.transfer(AP_nowRoundBankBalanceWei);
  says: play() pays the round's bank to the winner
  for:
  - what
- id: reset
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1612
  has: GP_amountBets = 0;
  says: only play() clears the open bets
  for:
  - what
- id: nobets
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1376
  has: require(GP_amountBets == 0);
  says: the admin withdrawals and selfdestruct need zero open bets
  for:
  - evidence-2
  - what
- id: betline
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 1558
  has: AP_nowRoundBankBalanceWei = AP_nowRoundBankBalanceWei + amountBetsSizeWei;
  says: players' bets make up the round bank
  for:
  - whose
- id: bank
  call: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  fn: AP_nowRoundBankBalanceWei()(uint256)
  is: '50000000000000000'
  says: round bank of 0.05 ETH
  for:
  - what
  - whose
- id: bets
  call: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  fn: GP_amountBets()(uint256)
  is: 5
  says: 5 open bets in the round
  for:
  - whose
- id: no-proxy
  storage: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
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
- id: team
  source: '0x656db34fd512fb22ce16bbc621c58394ebb823c4'
  file: Game.sol
  line: 3
  has: '//Official WEB-client: etherate.org'
  says: the source's header names etherate.org as its official client
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-656db34f, the row's refuter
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
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team etherate: Game.sol line 3 reads //Official WEB-client: etherate.org; the fixed-gas and no-proxy checks still pass."
  claims: "f6f93b3522c7637f1fc694811168ab6b96be4740648d90ccf3cbee890362c5d1"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: etherate: Game.sol:3 reads \"//Official WEB-client: etherate.org\"; all 23 checks and the header facts hold on the node"
  claims: "2a37a1725890cd611ad2ba6cb7a6ccb00a78ebff8e045e047c7fa95a4467bd69"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000,1,...) at Game.sol:1175; __callback requires oraclize_cbAddress (:1662) and reverts on a failed proof (:1663); admin exits need zero bets (:1376), 5 open"
  claims: "84f42a4516e43889ebdea15cccfc3e059fc552a98c17b210449303e28f5d0386"
related: []
---

## What happens

EtheRate Game's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and round 1's 0.05 ETH of bets stays. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) reverts on a failed proof; withdrawAllWei and thisIsTheEnd need zero open bets.

## Reviewer notes

### Mechanism

__callback (line 1660) requires the Oraclize callback sender, then requires oraclize_randomDS_proofVerify__returnCode to return 0 (line 1663). The proof check recovers the Ledger proof's signatures through verifySig (line 1014 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1175, a constant 3,000 gas. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call always fails, no proof verifies and every __callback reverts. Only play(), reached from __callback, pays the round's bank to the winner (line 1604) and resets GP_amountBets to 0 (line 1612). withdrawAllWei, thisIsTheEnd and changeGameSettings carry onlyNoBets, which requires GP_amountBets == 0 (line 1376). At block 26,438,999 round 1 holds 5 bets and a bank of 0.05 ETH, the last bet placed at 1541120827 (November 2018), GP_statusGame 1. The round is dormant, not closed: any player's bets past the threshold (line 1564) or an agent's forciblyRequest_callback ask the oracle again, and the answer verifies only if Provable's callback sender warms the signer.

### Checks

- Team: line 3 of Game.sol in the verified source reads "//Official WEB-client: etherate.org".
- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an admin path out while bets are open: withdrawAllWei, thisIsTheEnd and changeGameSettings require GP_amountBets == 0, which only play() sets after a verified proof; withdrawTotalBalanceDonateWei and withdrawTotalBalanceCommissionWei pay only those two counters, outside the round bank.
- Ruled out: an update path for the gas: the contract is no proxy and the gas is a literal in safer_ecrecover; changeOraclizeAccountingSettings sets only the oracle's callback gas.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: the path is dormant, not closed for good: the Provable connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
