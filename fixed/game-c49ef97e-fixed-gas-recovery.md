---
id: game-c49ef97e-fixed-gas-recovery
format: 2
title: 'GAME lottery stops drawing at EIP-8151: its proof check has a fixed 3,000 gas'
status: candidate
severity: CRITICAL
justification: 'The 3,000 gas is a constant in code that cannot change: the address is no proxy and has no upgrade
  function.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
  name: GAME
  code: verified
  code_url: https://etherscan.io/address/0xc49ef97efe9955ed7acb03645ca96a07a75af2e1#code
  copies: 19
  family: f64ec9dc7ee4a1b1d99cb88f1a3f38d9
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 812
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: null
evidence_level: source
checks:
- id: fixed-gas-src
  source: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
  file: GAME.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a constant 3,000 gas
  line: 1137
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas
  bytecode: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - evidence-1
  - justification
  - what
- id: verifysig
  source: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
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
  source: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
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
  source: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
  file: GAME.sol
  has: require (msg.sender == oraclize_cbAddress());
  says: __callback accepts only the connector's callback sender, then always runs the proof check
  line: 1459
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: oar
  source: '0xc49ef97efe9955ed7acb03645ca96a07a75af2e1'
  file: GAME.sol
  has: OAR = OraclizeAddrResolverI(0x1d3B2638a7cC9f2CB3D298A3DA7a90B67E5506ed);
  says: on mainnet the contract uses Provable's resolver 0x1d3b...06ed
  line: 288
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
reviews: []
related:
- game-e150b693-fixed-gas-recovery
---

## What happens

The lottery pays a winner only after checking Provable's random proof, with a fixed 3,000 gas per signature check; under EIP-8151 every check fails and no draw pays. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xc49ef97efe9955ed7acb03645ca96a07a75af2e1#code) calls the precompile with a constant 3,000 gas; verifySig uses it for every proof signature.
- [__callback](https://etherscan.io/address/0xc49ef97efe9955ed7acb03645ca96a07a75af2e1#code) draws a winner only when the proof verifies; otherwise it asks the oracle again, then stops.

## Reviewer notes

### Mechanism

The same code family as 0xe150b693404a433b1c822c113f3fa84fe8e2c255 (code hash 0xcb17c23d2a3be1672114ea378abf9fd3b9a76292b0fe802ea06c0d869454cc9c), whose reviewed card (game-e150b693-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: whose, because its balance, 0.45 ETH, is not the card's, on which whose money it is was judged.
- Left out here: check jackpot and what rests on it (whose), because it gives FAIL: 1180000000000000000.
- Left out here: check tickets and what rests on it (whose), because it gives FAIL: 9.
- Left out here: action, because it names what the card's address holds, which this copy holds differently.
- Left out with those parts: check takeall.
- Left out with those parts: check owner.
- Left out with those parts: check ownercode.
- Left out with those parts: check balance.
- Left out with those parts: check queue.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (game-e150b693-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
