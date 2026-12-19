---
id: bonusroll-46403e94-fixed-gas-recovery
format: 2
title: 'Bonus Roll raffle stops at EIP-8151: its proof check has a fixed 3,000 gas'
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
  address: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  name: BONUSROLL
  label: Fortunity
  code: verified
  code_url: https://etherscan.io/address/0x46403e94529fc04d04c9c393beab1d050ef06409#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4468bab1b1d16ee3b9610f7e16eb25af80f85a39'
value:
  usd: 41467
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire the raffle and withdraw its balance with takeAll before EIP-8151 activates; the fixed gas cannot
  be changed.
evidence_level: source
checks:
- id: fixed-gas-src
  source: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  file: BONUSROLL.sol
  line: 1136
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas
  bytecode: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verifysig
  source: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  file: BONUSROLL.sol
  lines:
  - 974
  - 978
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: verifySig recovers each proof signature through safer_ecrecover and compares it with the key's address
  for:
  - evidence-1
  - what
- id: callback
  source: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  file: BONUSROLL.sol
  lines:
  - 1404
  - 1418
  has: if(oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0){
  says: the raffle starts only when the proof verifies
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-upgrade
  selector: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: receivegame
  source: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  file: BONUSROLL.sol
  lines:
  - 1338
  - 1340
  has: function receiveFromGame() public payable {
  says: the ETH arrives from the operator's games
  for:
  - whose
- id: takeall
  source: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  file: BONUSROLL.sol
  lines:
  - 1445
  - 1446
  has: msg.sender.transfer(address(this).balance);
  says: the owner can take the whole balance at any time
  for:
  - action
  - whose
- id: owner
  call: '0x46403e94529fc04d04c9c393beab1d050ef06409'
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
- id: oar
  source: '0x46403e94529fc04d04c9c393beab1d050ef06409'
  file: BONUSROLL.sol
  line: 287
  has: OAR = OraclizeAddrResolverI(0x1d3B2638a7cC9f2CB3D298A3DA7a90B67E5506ed);
  says: on mainnet the contract uses Provable's resolver 0x1d3b...06ed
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
- who: r-46403e94, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Bonus Roll: a raffle starts only after Provable''s random proof, each signature check given a
    fixed 3,000 gas that nothing can change, so under EIP-8151 no raffle starts; Provable''s two known senders are
    silent since early 2022 and unregistered (dormant; its admin can register one). The owner can still take the
    22.98 ETH with takeAll: liveness, whose operator. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (no update path,
    whatever it holds). Refuter agreed.'
related: []
---

## What happens

Bonus Roll starts a raffle only after checking Provable's random proof, giving each signature check a fixed 3,000 gas; under EIP-8151 every check fails and no raffle starts. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x46403e94529fc04d04c9c393beab1d050ef06409#code) calls the precompile with a constant 3,000 gas; verifySig uses it for every proof signature.
- [__callback](https://etherscan.io/address/0x46403e94529fc04d04c9c393beab1d050ef06409#code) starts the raffle only when the proof verifies; otherwise it asks the oracle again, then stops.

## Reviewer notes

### Mechanism

roll (lines 1390-1399) takes the player's BNS and asks Provable for a random number with a Ledger proof. __callback (1404-1420) requires the sender to be the connector's cbAddress, then calls oraclize_randomDS_proofVerify__returnCode; only a 0 return starts startRaffle, which pays half the balance to a winner. The proof check (proofVerify__main, 1049-1089, and __sessionKeyValidity, 982-1015) verifies the session key, the app key and the fixed LEDGERKEY with verifySig (954-980), which recovers through safer_ecrecover (1116-1141): call(3000, 1, ...) at line 1136, bytecode PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, addr is read from the unwritten buffer, the key comparison fails, the return code is 2, and __callback re-requests up to three times, then emits LedgerFailed(Stopping). The path is dormant, not closed for good, because the connector's admin can register a callback sender; no update path in this contract can change the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: 3,000 is a literal in safer_ecrecover (line 1136), the EIP-1967 slot is empty and the code has no upgradeTo.
- Ruled out: funds locked: the owner 0x4468...5a39 (no code, live) can take the whole ETH balance with takeAll (lines 1445-1446) without any signature.
- Ruled out: a direct path past the proof: __callback compares msg.sender only with the connector's cbAddress, then always runs the proof check; no branch starts a raffle without it.
- Ruled out: the fixed-signer row on this address: the fixed Ledger key is checked only inside this 3,000-gas recovery, so this card covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
