---
id: cillionaire-663a5ca0-fixed-gas-recovery
format: 2
title: Cillionaire's fixed 3,000-gas recovery stops every draw for good under EIP-8151
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal, the contract is no proxy, and the draw has no source without the proof.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  name: Cillionaire
  project: cillionaire
  code: verified
  code_url: https://etherscan.io/address/0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
value:
  usd: 319
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Take the 0.177 ETH out with kill and move the lottery to a contract that gives the recovery all gas.
evidence_level: source
checks:
- id: gas
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 967
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 808
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: proof
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 855
  has: if (proofVerified == false) throw;
  says: the callback reverts when the proof fails
  for:
  - evidence-2
  - justification
  - what
- id: cb
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 1149
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) onlyOraclize onlyState(State.ENDED) oraclize_randomDS_proofVerify(_queryId,
    _result, _proof) {
  says: only a verified callback starts the next round
  for:
  - evidence-2
  - what
- id: query
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 1146
  has: bytes32 queryId = oraclize_newRandomDSQuery(0, 7, oraclizeCallbackGas);
  says: every round end sends a RandomDS query
  for:
  - justification
  - what
- id: ledger
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 1096
  has: oraclize_setProof(proofType_Ledger);
  says: the constructor asks for the Ledger proof
  for:
  - justification
- id: send
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 1135
  has: if (!beneficiary.send(amountAfterFee)) {
  says: donations go to the beneficiary at once
  for:
  - whose
- id: deposit
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 1164
  has: function deposit() external payable onlyOwner {
  says: the owner deposits ETH for Provable fees
  for:
  - whose
- id: kill
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 1048
  has: selfdestruct(owner);
  says: kill sends the balance to the owner
  for:
  - action
- id: killowner
  call: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  from: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  is: 0x
  says: the owner can call kill at the block
  data: '0x41c0e1b5'
  for:
  - action
- id: killplain
  call: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a plain address cannot
  data: '0x41c0e1b5'
  for:
  - action
- id: numdonors
  call: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  fn: numDonors()(uint256)
  is: '0'
  says: no donor is in the current round
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  is: '177001857374106100'
  says: ETH held at the block
  for:
  - action
  - whose
- id: owner
  call: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  fn: owner()(address)
  is: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  is: 70
  says: the owner has sent transactions
  for:
  - action
- id: noproxy
  storage: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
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
  source: '0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459'
  file: Cillionaire.sol
  line: 1019
  has: 'Copyright 2017 Cillionaire /u/cillionaire'
  says: the source's copyright line names Cillionaire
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
- who: r-663a5ca0, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Cillionaire: only the proof-checked callback starts a round, and its recovery gets a fixed 3,000
    gas; the proof type is set only in the constructor, no proxy: no update path. Provable dormant (senders silent
    since early 2022, unregistered). The owner''s 0.177 ETH leaves by kill: liveness. Re-rated MEDIUM to CRITICAL
    by the PQ-14 rule. Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team cillionaire: Cillionaire.sol line 1019 reads Copyright 2017 Cillionaire /u/cillionaire with the owner address; other checks pass."
  claims: "339e5dc7ccd9ab996fc50dd1d2222e31cb06471e10dc8baadcc9661fe439f9ee"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cillionaire: Cillionaire.sol:1019 reads \"Copyright 2017 Cillionaire /u/cillionaire\"; all 29 checks and the header facts hold on the node"
  claims: "706f986c513c3270aa759149c3cab904f28b6b47123a3848328863b6a6a7b8a3"
related: []
---

## What happens

Cillionaire's draw checks a Provable proof with a fixed 3,000-gas ecrecover; under EIP-8151 the callback reverts and no round starts again. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x663a5ca0295231b0d88afb1c557a8d8f4c1b6459#code) reverts unless the Ledger proof verifies; only then does a new round start.

## Reviewer notes

### Mechanism

donate forwards each donation, less the fee, to the round's beneficiary at once; when the round's time or donor cap is reached, endRoundAndStartNextRound sets ENDED and sends a Provable random query. __callback carries the oraclize_randomDS_proofVerify modifier, which throws unless verifySig matches the Ledger keys; verifySig recovers through safer_ecrecover, call(3000, 1, ...), a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, the modifier throws, and the state stays ENDED; startNextRound (owner) only sends another query that ends the same way. The constructor sets the Ledger proof and no function selects another source. At the block the round in state DONATE ended in 2017 with no donors; the next donation ends it. The balance is the owner's deposit for Provable fees and retained fees; the owner, an account with no code that has sent 70 transactions, can take it with withdraw (keeps 0.01 ETH) or kill (all), both simulated from the owner.

### Checks

- Team: line 1019 of Cillionaire.sol in the verified source reads "Copyright 2017 Cillionaire /u/cillionaire".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the contract is no proxy, the gas is a literal in safer_ecrecover, and no setter changes the proof or the random source.
- Ruled out: locked funds: the owner can withdraw or kill; donations go to the beneficiary at once.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
