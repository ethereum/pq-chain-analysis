---
id: rngoracle-5a4e4b5e-fixed-gas-recovery
format: 2
title: 'RNGOracle stops resolving requests at EIP-8151: fixed 3,000 gas'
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
  address: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  name: RNGOracle
  project: oraclize
  label: RNGOracle
  code: verified
  code_url: https://etherscan.io/address/0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1462
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell depositors to pull their balance with withdrawAllQueryBalance before EIP-8151 activates; the gas cannot
  be changed.
evidence_level: source
checks:
- id: fixed-gas-src
  source: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  file: RNGOracle.sol
  line: 1289
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas
  bytecode: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verifysig
  source: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  file: RNGOracle.sol
  lines:
  - 1154
  - 1158
  has: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);
  says: verifySig recovers each proof signature through safer_ecrecover
  for:
  - evidence-1
  - what
- id: callback
  source: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  file: RNGOracle.sol
  lines:
  - 1500
  - 1507
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0) {
  says: the request resolves only when the proof verifies
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-upgrade
  selector: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: querywallet
  source: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  file: RNGOracle.sol
  lines:
  - 1412
  - 1414
  has: function addQueryBalance() public payable {
  says: the ETH held is the sum of each caller's own prepaid query balance
  for:
  - whose
- id: withdrawall
  source: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  file: RNGOracle.sol
  lines:
  - 1416
  - 1424
  has: function withdrawAllQueryBalance() public {
  says: any depositor withdraws their own query balance directly, with no signature and no owner
  for:
  - action
  - whose
- id: oar
  source: '0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819'
  file: RNGOracle.sol
  line: 337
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
- who: r-5a4e4b5e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: RNG oracle (no owner): the Provable proof''s recovery gets a fixed 3,000 gas with no update path;
    Provable dormant (senders silent since early 2022, unregistered); depositors withdraw their prepaid query balances
    directly with withdrawAllQueryBalance. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

RNGOracle delivers a random number only after checking a Ledger proof, giving each signature check a fixed 3,000 gas; EIP-8151 fails every check so no request ever resolves. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819#code) calls the precompile with a constant 3,000 gas; verifySig uses it for every proof signature.
- [__callback](https://etherscan.io/address/0x5a4e4b5e2e78bf2d9df2cd916106862e5873f819#code) delivers the result to the caller only when the proof verifies, else reports the request failed.

## Reviewer notes

### Mechanism

randomRequest/modulusRequest/seriesRequest (1467-1493) charge the caller's queryWallet and ask Provable for randomness. __callback (1500-1507) requires the sender to be the connector's cbAddress, then calls oraclize_randomDS_proofVerify__returnCode; only a 0 return runs _handleCallback, which delivers the result to the requester. The proof check (verifySig, 1139-1161) recovers the session key, the app key and the fixed Ledger key through safer_ecrecover (1272-1293), which calls the precompile with a constant 3,000 gas (line 1289, bytecode PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so every recovery fails and no request ever resolves again. The contract has no owner: the ETH held is depositors' own queryWallet balances, and each depositor can pull theirs out directly with withdrawAllQueryBalance (1416-1418), no signature needed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: 3,000 is a literal in safer_ecrecover (line 1289), the EIP-1967 slot is empty and the code has no upgradeTo.
- Ruled out: funds locked: queryWallet balances leave through withdrawAllQueryBalance/withdrawQueryBalance (1416-1424), a direct call with no signature, open to any depositor regardless of the proof path.
- Ruled out: a direct path past the proof: __callback compares msg.sender only with the connector's cbAddress, then always runs the proof check before delivering a result; no branch resolves a request without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
