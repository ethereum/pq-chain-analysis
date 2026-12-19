---
id: game-e150b693-fixed-gas-recovery
format: 2
title: 'GAME lottery stops drawing at EIP-8151: its proof check has a fixed 3,000 gas'
status: confirmed
severity: CRITICAL
justification: 'The 3,000 gas is a constant in code that cannot change: the address is no proxy and has no upgrade
  function.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  name: GAME
  code: verified
  code_url: https://etherscan.io/address/0xe150b693404a433b1c822c113f3fa84fe8e2c255#code
  copies: 19
  family: f64ec9dc7ee4a1b1d99cb88f1a3f38d9
  upgradeable: 'no'
  admin: '0x4468bab1b1d16ee3b9610f7e16eb25af80f85a39'
value:
  usd: 1732
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire the lottery and withdraw its 0.96 ETH jackpot with takeAll before EIP-8151 activates; the fixed gas
  cannot be changed.
evidence_level: source
checks:
- id: fixed-gas-src
  source: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  file: GAME.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a constant 3,000 gas
  line: 1136
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas
  bytecode: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verifysig
  source: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  file: GAME.sol
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: verifySig recovers each proof signature through safer_ecrecover
  lines:
  - 974
  - 978
  for:
  - evidence-1
  - what
- id: callback
  source: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  file: GAME.sol
  has: if(oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0){
  says: the draw runs only when the proof verifies; otherwise it asks again up to three times, then stops
  lines:
  - 1457
  - 1473
  for:
  - evidence-2
  - what
- id: cbcheck
  source: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  file: GAME.sol
  has: require (msg.sender == oraclize_cbAddress());
  says: __callback accepts only the connector's callback sender, then always runs the proof check
  line: 1458
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: takeall
  source: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  file: GAME.sol
  has: msg.sender.transfer(address(this).balance);
  says: the owner can take the whole balance at any time without a signature
  lines:
  - 1544
  - 1546
  for:
  - action
  - whose
- id: owner
  call: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  fn: owner()(address)
  is: '0x4468bab1b1d16ee3b9610f7e16eb25af80f85a39'
  says: the owner is 0x4468...5a39
  for:
  - action
  - whose
- id: ownercode
  code: '0x4468bab1b1d16ee3b9610f7e16eb25af80f85a39'
  is: empty
  says: the owner is an account with no code that can call takeAll
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  is: 960000000000000000
  says: the game holds 0.96 ETH
  for:
  - action
  - whose
- id: jackpot
  call: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  fn: jackpot()(uint256)
  is: 960000000000000000
  says: the whole balance is the jackpot
  for:
  - whose
- id: tickets
  call: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  fn: ticketsBought()(uint256)
  is: 0
  says: no ticket is open in the current round
  for:
  - whose
- id: queue
  call: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  fn: queueFunds()(uint256)
  is: 0
  says: no queued buyer's money is held
  for:
  - whose
- id: oar
  source: '0xe150b693404a433b1c822c113f3fa84fe8e2c255'
  file: GAME.sol
  has: OAR = OraclizeAddrResolverI(0x1d3B2638a7cC9f2CB3D298A3DA7a90B67E5506ed);
  says: on mainnet the contract uses Provable's resolver 0x1d3b...06ed
  line: 287
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: Provable's first sender had sent 584,553 transactions by block 12,000,000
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e150b693, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Oraclize lottery: a winner is paid only after Provable''s random proof, each signature check
    given a fixed 3,000 gas, no proxy or upgrade; Provable''s two known senders are silent since early 2022 and
    unregistered (dormant). The 0.96 ETH is the operator''s jackpot, taken by the owner with takeAll. Re-rated MEDIUM
    to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

The lottery pays a winner only after checking Provable's random proof, with a fixed 3,000 gas per signature check; under EIP-8151 every check fails and no draw pays. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xe150b693404a433b1c822c113f3fa84fe8e2c255#code) calls the precompile with a constant 3,000 gas; verifySig uses it for every proof signature.
- [__callback](https://etherscan.io/address/0xe150b693404a433b1c822c113f3fa84fe8e2c255#code) draws a winner only when the proof verifies; otherwise it asks the oracle again, then stops.

## Reviewer notes

### Mechanism

buyTicket (1414-1450) sells tickets; when the pool of 10 fills it asks Provable for a random number with a Ledger proof (getRandom, 1475-1485). __callback (1457-1473) requires the connector's cbAddress, then calls oraclize_randomDS_proofVerify__returnCode; only a 0 return runs startRaffle (1493-1532), which pays the winner and the jackpot share. The proof check verifies the session key, the app key and the fixed LEDGERKEY with verifySig (954-980), which recovers through safer_ecrecover (1116-1141): call(3000, 1, ...) at line 1136, bytecode PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL. Under EIP-8151 a recovery costs more than 3,000 gas, so the call fails and every proof is rejected; after three re-requests the callback stops. At the block the round is empty (ticketsBought 0, queueFunds 0), the 0.96 ETH balance is the jackpot, and nobody called the game in 90 days. The path is dormant, not closed for good: anyone can buy tickets and the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an update path for the gas: 3,000 is a literal in safer_ecrecover (line 1136), the EIP-1967 slot is empty and the code has no upgradeTo.
- Ruled out: funds locked: the owner 0x4468...5a39 (no code, live) can take the whole ETH balance with takeAll (lines 1544-1546) without any signature.
- Ruled out: a direct path past the proof: __callback compares msg.sender only with the connector's cbAddress, then always runs the proof check; buyTicket and forceRoll only request randomness, and no branch draws a winner without the proof.
- Ruled out: the fixed-signer row on this address: the fixed Ledger key is checked only inside this 3,000-gas recovery, so this card covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
