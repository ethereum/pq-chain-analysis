---
id: ethereumpot-eda2b1cc-fixed-gas-recovery
format: 2
title: 'EthereumPot: only Provable''s sender could warm its 3,000-gas check'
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
  address: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  name: EthereumPot
  code: verified
  code_url: https://etherscan.io/address/0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
value:
  usd: 39
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Warn players not to join a reopened pot: its draw pays only if Provable warms the signer; Kill no longer removes
  the code.'
evidence_level: source
checks:
- id: gas
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 973
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  line: 1080
  has: if(msg.sender != oraclize_cbAddress()) throw;
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: bc-gas
  bytecode: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: ver
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  line: 814
  for:
  - what
- id: throw
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: if (proofVerified == false) throw;
  says: a failed proof reverts the callback
  line: 861
  for:
  - action
  - evidence-2
  - what
- id: cb
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclize_randomDS_proofVerify(_queryId,
    _result, _proof)
  says: the oracle callback runs the proof check first
  line: 1077
  for:
  - evidence-2
  - what
- id: pay
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: balances[winnerAddress] = amountWon;
  says: only a passing callback credits the winner and reopens the pot
  lines:
  - 1093
  - 1100
  for:
  - evidence-2
  - what
- id: rw-lock
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: if(locked || now < endTime + potTime) throw;
  says: rewardWinner sets locked and throws while a draw is pending
  lines:
  - 1168
  - 1169
  for:
  - what
- id: update
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: update();
  says: with two or more players rewardWinner asks Oraclize for the draw
  line: 1180
  for:
  - what
- id: reopen
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: potSize = 0;
  says: openPot resets the pot and starts a new 300-second round
  lines:
  - 1154
  - 1155
  for:
  - what
- id: join-lock
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: if(locked) throw;
  says: joinPot is closed while locked or after endTime
  lines:
  - 1124
  - 1125
  for:
  - what
- id: kill
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: selfdestruct(owner);
  says: Kill, owner only, sends the whole balance to the owner
  lines:
  - 1059
  - 1061
  for:
  - action
  - justification
  - whose
- id: rw-open
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  data: '0xfebdb9b8'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'rewardWinner succeeds from a plain address at the block: anyone can reopen the empty pot'
  for:
  - action
  - what
- id: join-now
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  data: '0x11daca81'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: 'joinPot reverts at the block: the 2017 round has ended'
  for:
  - notes
- id: locked
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  fn: locked()(bool)
  is: false
  says: no draw is pending
  for:
  - what
- id: potsize
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  fn: potSize()(uint256)
  is: 0
  says: no tickets are in the pot
  for:
  - what
- id: endtime
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  fn: endTime()(uint256)
  is: 1497172144
  says: the last round ended in June 2017
  for:
  - what
- id: owner
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  fn: owner()(address)
  is: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  says: the owner is 0x14ce...58df
  for:
  - action
- id: ownercode
  code: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: 53
  says: the owner account has sent 53 transactions
  for:
  - notes
- id: owner-cred
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  fn: balances(address)(uint256)
  args:
  - '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: '599999999992000'
  says: the owner's fee credit is 0.0006 ETH
  for:
  - whose
- id: w3
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  fn: balances(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000003'
  is: '29399999999608000'
  says: the last winner credit, 0.0294 ETH, sits at address 0x3, a precompile that sends no transactions
  for:
  - whose
- id: winner
  call: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  fn: winnerAddress()(address)
  is: '0x0000000000000000000000000000000000000003'
  says: the recorded winner is address 0x3
  for:
  - whose
- id: withdraw
  source: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  file: EthereumPot.sol
  has: if(!msg.sender.send(balance)) {
  says: withdrawBalance pays a credit only to its own caller
  line: 1070
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
  is: '21821236187340800'
  says: the contract holds 0.0218 ETH
  for:
  - whose
- id: noproxy
  storage: '0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d'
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
- who: r-eda2b1cc, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EthereumPot: ecrecover gets a fixed 3,000 gas and a failed proof reverts, no update path, so
    every draw reverts under EIP-8151; Provable dormant (its callbacks came from a known sender). The pot is empty
    since 2017 but anyone can reopen it; the 0.0218 ETH is below the 0.0294 ETH credited to 0x3 (a precompile that
    cannot withdraw) and only the owner moves ETH: whose operator. Re-rated MEDIUM to CRITICAL by the PQ-14 rule.
    Refuter agreed.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cb-sender (line 1080) and gas (line 973) show only Provable's sender can warm the check; rw-open, rw-lock and kill show a reopened pot's stakes stay or go to the owner"
  claims: "9cc5743d81678d02a0deda6176323e7905c7baaf69e4c77821846800173b5336"
related: []
---

## What happens

EthereumPot's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and a reopened pot's stakes stay. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xeda2b1cc85743ad07d6eb8e5a22cdbe142c10e6d#code) reverts on a failed proof; only a passing one credits the winner and reopens the pot.

## Reviewer notes

### Mechanism

__callback (line 1077) runs the oraclize_randomDS_proofVerify modifier, which throws when the Ledger proof fails (line 861). The proof check reaches verifySig (lines 793-818), which recovers through safer_ecrecover: call(3000, 1, ...) at line 973. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call fails, verifySig returns false and the callback reverts. At block 26,438,999 the pot is empty (potSize 0, locked false, endTime June 2017); joinPot reverts, but rewardWinner from any address runs openPot (lines 1184-1186, 1154-1155) and starts a new 300-second round. A new round with two players makes rewardWinner set locked and ask Oraclize (lines 1169, 1180); with the callback reverting, locked stays true, so joinPot and rewardWinner throw for good and the stakes stay until the owner's Kill sends the whole balance to the owner (lines 1059-1061; since EIP-6780 the code stays). The 0.0218 ETH held now: the owner's fee credit (0.0006 ETH) and the last winner credit of 0.0294 ETH recorded for address 0x3, a precompile that cannot call withdrawBalance; only Kill moves it, to the owner. No proxy slot, no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas or the proof check: no proxy slot, no upgrade function, and the owner can only Kill.
- Ruled out: the fixed Ledger key (a fixed-signer row would cover it): it is checked through the same fixed-gas call, so this card covers it.
- Ruled out: The draw path is dormant, not closed for good: anyone can reopen the pot and the connector's admin can register a callback sender again.
- Ruled out: The copy at 0x736d9b6a58ab142e9ea171fb9cb5c401decbe1d0 (unverified, owner 0xfd97...3b94) runs nearly the same code and has its own card.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
