---
id: raffle-436f46e5-fixed-gas-recovery
format: 2
title: Raffle's fixed 3,000-gas recovery stops every winner draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal in code, with no proxy, and the Ledger proof type is set only in the constructor.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  name: Raffle
  code: verified
  code_url: https://etherscan.io/address/0x436f46e5704121bfb0f98e01b30e84eb5969720b#code
  copies: 2
  family: 88ea0504a7301a2bfd5e1fdafb4d51ed
  upgradeable: 'no'
value:
  usd: 6
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call destroyContract from the owner to refund the waiting entry; run new raffles on code that gives the
  signature check all gas.
evidence_level: source
checks:
- id: gas
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 998
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 837
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: key
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 874
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same recovery call
  for:
  - notes
- id: setproof
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1126
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: cbsender
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1508
  has: require(msg.sender == oraclize_cbAddress());
  says: only Provable's callback sender can answer
  for:
  - what
- id: pass
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1516
  has: else if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0)
  says: a winner is picked only when the Ledger proof passes
  for:
  - evidence-2
  - what
- id: pick
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1518
  has: _selectWinner(uint(keccak256(_result)));
  says: the passed proof's result picks the winner
  for:
  - what
- id: retry
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1522
  has: _oraclizeQueueWinner(true);
  says: a failed proof sends a new random query
  for:
  - evidence-2
- id: retrymax
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1520
  has: else if (currentRandomizerAttempt < RANDOMIZER_RETRY_COUNT) // verification failed, attempt to restart
  says: at most three retries
  for:
  - evidence-2
- id: stop
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1526
  has: running = false;
  says: after the retries the raffle stops
  for:
  - evidence-2
- id: destroy
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1133
  has: _abortAllRounds();
  says: destroyContract first refunds every entry
  for:
  - action
- id: refund
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1333
  has: playerAddress.transfer(amount);
  says: the abort sends each entry back to its player
  for:
  - action
- id: selfd
  source: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  file: Raffle.sol
  line: 1134
  has: selfdestruct(owner);
  says: then sends the rest of the balance to the owner
  for:
  - action
- id: running
  call: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  fn: isRunning()(bool)
  is: false
  says: the raffle is stopped at the block
  for:
  - what
- id: finishing
  call: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  fn: isCurrentRoundFinishing()(bool)
  is: true
  says: the current round waits for its winner draw
  for:
  - what
- id: total
  call: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  fn: getCurrentRoundTotal()(uint256)
  is: '1000000000000000'
  says: 0.001 ETH is entered in the current round
  for:
  - what
  - whose
- id: entry
  call: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  fn: getCurrentRoundEntry()(uint256)
  from: '0x802ef755ce3af49b7a095f5f096d889ee9078dd3'
  is: '1000000000000000'
  says: the entry is player 0x802e...8dd3's
  for:
  - what
  - whose
- id: funds
  call: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  fn: getFunds()(uint256)
  is: '3773610000000000'
  says: the owner's booked funds for oracle fees
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  is: '3555563162223490'
  says: ETH held at the block
  for:
  - whose
- id: owner
  storage: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  slot: '0x5'
  is: '0x0000000000000000000000002debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  says: the owner (slot 5, set in the constructor)
  for:
  - action
- id: ownercode
  code: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: 134
  says: the owner has sent transactions
  for:
  - action
- id: destroyok
  call: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  fn: destroyContract()()
  from: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: ''
  says: a simulated destroyContract from the owner succeeds
  for:
  - action
- id: destroyx
  call: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  fn: destroyContract()()
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
- id: no-proxy
  storage: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: cbtx
  tx: '0x7740a022a2490b201b4cad4b3f064769d5c5e6431e4956e9d470d36fe03e1098'
  to: '0x436f46e5704121bfb0f98e01b30e84eb5969720b'
  ok: true
  says: a past Provable callback to this raffle
  for:
  - notes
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
- who: r-436f46e5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Raffle: the winner draw gives ecrecover a fixed 3,000 gas that nothing can change; the raffle
    is stopped with one player''s 0.001 ETH entry waiting, which the owner can refund with destroyContract. Re-rated
    MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

Raffle picks winners in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 no draw passes. It is stopped, with a 0.001 ETH entry awaiting a draw. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x436f46e5704121bfb0f98e01b30e84eb5969720b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x436f46e5704121bfb0f98e01b30e84eb5969720b#code) picks a winner only when the Ledger proof passes; a failed proof queries again, at most three times, then stops the raffle.

## Reviewer notes

### Mechanism

__callback (line 1505) checks the Provable sender (line 1508); when the round is finishing it calls oraclize_randomDS_proofVerify__returnCode (line 1516). Every signature of the Ledger proof goes through verifySig (line 837 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 998. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and the callback sends a new random query (line 1522, paid from the contract's balance to the Provable connector) up to three times, then sets running to false (line 1526). No winner is ever picked. The proof type is set only in the constructor (line 1126); the owner's setters change only gas, fees and round settings. At the block the raffle is stopped (isRunning false), its current round is finishing with one 0.001 ETH entry from 0x802e...8dd3, and the owner, an account with no code, can refund it and take the rest with destroyContract (simulated). The game's past callbacks came from Provable's first known sender (tx 0x7740a0...).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and no setter changes the proof type.
- Ruled out: locked funds: the owner's destroyContract refunds every entry and sends the rest to the owner without a signature (simulated).
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
