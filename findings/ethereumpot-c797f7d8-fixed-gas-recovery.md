---
id: ethereumpot-c797f7d8-fixed-gas-recovery
format: 2
title: 'EthereumPot: only Provable''s sender could warm its 3,000-gas check'
status: candidate
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  name: EthereumPot
  code: verified
  code_url: https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92e539a13802f1360c44e419fda5555e12d979e7'
value:
  usd: 184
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
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  line: 973
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  line: 1063
  has: if(msg.sender != oraclize_cbAddress()) throw;
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: bc-gas
  bytecode: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
- id: ver
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  line: 814
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: throw
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  line: 861
  has: if (proofVerified == false) throw;
  says: a failed proof reverts the callback
  for:
  - evidence-2
  - justification
  - what
- id: cb
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  line: 1060
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclize_randomDS_proofVerify(_queryId,
    _result, _proof)
  says: the oracle callback runs the proof check first
  for:
  - what
- id: pay
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  lines:
  - 1072
  - 1077
  has: if(winnerAddress.send(amountWon)) {
  says: the callback sends 98% of the balance to the winner
  for:
  - evidence-2
  - what
- id: pay-owner
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  lines:
  - 1079
  - 1080
  has: if(owner.send(this.balance)) {
  says: then the rest to the owner, and reopens the pot
  for:
  - evidence-2
- id: reward-lock
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  line: 1153
  has: if(locked) throw;
  says: rewardWinner cannot start a new draw while locked
  for:
  - what
- id: join-lock
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  line: 1111
  has: if(locked) throw;
  says: joinPot is closed while locked
  for:
  - what
- id: join
  source: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  file: EthereumPot.sol
  line: 1119
  has: addresses.push(msg.sender);
  says: players buy tickets with their own ETH
  for:
  - whose
- id: locked
  call: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  fn: locked()(bool)
  is: true
  says: the round is closed and waiting for a draw
  for:
  - what
- id: players
  call: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  data: '0x8b5b9ccc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000014ce9458ab56fe70d228dad98a4b9a49a60558df000000000000000000000000fd97b6d9977cb009cdf95fac9dd4878b53233b94'
  says: two players are in the closed round
  for:
  - whose
- id: slots
  call: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  fn: potSize()(uint256)
  is: 11
  says: they hold 11 tickets of 0.01 ETH
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
  is: '101811236187340800'
  says: the contract holds 0.1018 ETH
  for:
  - what
  - whose
- id: no-proxy
  storage: '0xc797f7d82962157b4c73d43dc7723df0f82c0194'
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
- who: r-c797f7d8, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: cb-sender (line 1063) and gas (line 973) show only Provable's sender can warm the 3,000-gas check; locked and bal show the players' 0.1018 ETH waits on that callback"
  claims: "b03decca6d0a9e4fdf719202a477929b173827d9ca5659f7ffa520fa196d90bd"
related: []
---

## What happens

EthereumPot's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and the closed round's 0.10 ETH stays. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code) reverts on a failed proof; only a passing one pays the winner and the owner and reopens the pot.

## Reviewer notes

### Mechanism

__callback (line 1060) runs the oraclize_randomDS_proofVerify modifier, which throws when the Ledger proof fails (line 861). The proof check calls verifySig, which recovers through safer_ecrecover: call(3000, 1, ...) at line 973, a constant 3,000 gas. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call fails, verifySig returns false and the callback reverts. Only a passing callback sends 98% of the balance to the winner and the rest to the owner, then openPot clears locked (lines 1072-1080). At block 26,438,999 locked is true, with two players holding 11 tickets and 0.1018 ETH in the contract; rewardWinner and joinPot both throw while locked (lines 1111, 1153), and the owner's Kill is commented out (lines 1056-1057). No proxy slot is set and the code has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner exit: Kill is commented out (lines 1056-1057) and no other function sends ETH.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### Questions

- Did the last rewardWinner call send an Oraclize query that is still unanswered? The connector's query log for this address after it set locked would show it; the card claims only that the closed round waits on a callback.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
