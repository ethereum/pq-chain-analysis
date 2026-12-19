---
id: rng-bf43a3f0-fixed-gas-recovery
format: 2
title: RNG's Oraclize proof fails at EIP-8151; the owner can switch to randao
status: confirmed
severity: LOW
justification: The owner can turn Oraclize off and set a randao source, which resolves rounds without the broken
  proof.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  name: RNG
  project: oraclize
  label: RNG
  code: verified
  code_url: https://etherscan.io/address/0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x974655285b84a7042513b99714e3907991ab7aab'
value:
  usd: 1581
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Switch to randao with setUseOraclize(false) and setRandao before EIP-8151, or withdraw the ETH balance.
evidence_level: source
checks:
- id: fixed-gas-src
  source: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  file: RNG.sol
  line: 1287
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a constant 3,000 gas
  for:
  - evidence-1
  - what
- id: fixed-gas
  bytecode: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - evidence-1
  - justification
  - what
- id: verifysig
  source: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  file: RNG.sol
  lines:
  - 1152
  - 1156
  has: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);
  says: verifySig recovers each proof signature through safer_ecrecover
  for:
  - evidence-1
  - what
- id: callback
  source: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  file: RNG.sol
  lines:
  - 1427
  - 1437
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: the Oraclize path resolves the round only when the proof verifies
  for:
  - what
- id: randaocb
  source: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  file: RNG.sol
  lines:
  - 1439
  - 1446
  has: if (msg.sender != randao) revert("");
  says: a second __callback resolves the round with no proof when sent by the randao address
  for:
  - evidence-2
  - justification
  - what
- id: switch
  source: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  file: RNG.sol
  lines:
  - 1474
  - 1482
  has: function setUseOraclize(bool _useOraclize) public onlyOwner {
  says: the owner can turn Oraclize off; setRandao sets any non-zero randao address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-use
  selector: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  fn: setUseOraclize(bool)
  says: the setter is in the deployed code
  for:
  - action
  - justification
- id: sel-randao
  selector: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  fn: setRandao(address)
  says: the setter is in the deployed code
  for:
  - action
  - justification
- id: no-proxy
  storage: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: withdraw-src
  source: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  file: RNG.sol
  lines:
  - 1465
  - 1468
  has: function withdraw(address payable _to, uint256 _value) public onlyOwner {
  says: the owner can withdraw any amount at any time
  for:
  - action
  - whose
- id: owner
  call: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  fn: owner()(address)
  is: '0x974655285b84a7042513b99714e3907991ab7aab'
  says: the owner is 0x9746...b7aab
  for:
  - action
  - whose
- id: ownercode
  code: '0x974655285b84a7042513b99714e3907991ab7aab'
  is: empty
  says: the owner is an account with no code that can call withdraw and the setters
  for:
  - action
- id: withdraw-works
  call: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  data: '0xf3fef3a3000000000000000000000000974655285b84a7042513b99714e3907991ab7aab0000000000000000000000000000000000000000000000000c27d57bf8c960fe'
  from: '0x974655285b84a7042513b99714e3907991ab7aab'
  is: 0x
  says: a simulated call to withdraw the full ETH balance (875903380978491646 wei) to the owner succeeds
  for:
  - action
  - whose
- id: oar
  source: '0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7'
  file: RNG.sol
  line: 344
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
- who: r-bf43a3f0-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: RNG: the Provable proof''s recovery gets a fixed 3,000 gas, but the live owner can call setUseOraclize(false)
    and setRandao, after which rounds resolve through the randao callback with no proof and no recovery: an update
    path, LOW by the PQ-14 rule; the owner withdraws the ETH directly. Re-rated MEDIUM to LOW. The first refuter
    found the switch; the author applied it; a second round agreed.'
related: []
---

## What happens

RNG's Oraclize path checks a Ledger proof with a fixed 3,000 gas that fails under EIP-8151; a second callback resolves rounds via randao with no proof once the owner switches to it. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7#code) calls the precompile with a constant 3,000 gas; verifySig uses it for every proof signature.
- [setRandao](https://etherscan.io/address/0xbf43a3f0777bf04f9820380b6e4df6e692f7ddb7#code) and setUseOraclize route rounds to the randao callback, which needs no proof.

## Reviewer notes

### Mechanism

update (lines 1448-1463) asks Provable for a random number per round when useOraclize is true; __callback(bytes32,string,bytes) (1427-1437) requires the sender to be the connector's cbAddress, then checks the Ledger proof through verifySig (1137-1159), which recovers each signature through safer_ecrecover (1270-1291) at a constant 3,000 gas (line 1287, bytecode PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL); under EIP-8151 that recovery fails, so this path stops resolving rounds. But the owner (live, no code) can call setUseOraclize(false) (line 1474) and setRandao (line 1478, any non-zero address) so that update instead calls iRandao.newCampaign; the resulting response reaches the second __callback(bytes32,uint) (1439-1446), which only checks msg.sender == randao and resolves the round with no proof and no ecrecover at all. The owner can also just withdraw the ETH balance directly at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the gas itself ever changing: 3,000 is a literal in safer_ecrecover (line 1287), the EIP-1967 slot is empty and the code has no upgradeTo; the update path is routing around the broken function, not fixing it.
- Ruled out: funds locked: the owner 0x9746...b7aab (no code, live, nonce 19) can take the whole ETH balance with withdraw(address,uint256) (lines 1465-1468) without any signature; confirmed by a simulated call for the full balance.
- Ruled out: the game staying dead for good: the randao __callback (1439-1446) resolves rounds with no proof once the owner switches useOraclize off and sets a randao source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
