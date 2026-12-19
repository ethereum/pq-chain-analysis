---
id: drawticket-18dd9ae3-fixed-gas-recovery
format: 2
title: 'DrawTicket''s draws stop at EIP-8151: its proof check has a fixed 3,000 gas'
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
  address: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  name: DrawTicket
  code: verified
  code_url: https://etherscan.io/address/0x18dd9ae3383de623db1ea37d8da5dde1dc74d356#code
  copies: 2
  family: 0ad1d896a6df6860f380aee2cf45425e
  upgradeable: 'no'
  admin: '0x5f7efa06f6380885697683c874db4123f7a3827d'
value:
  usd: 985
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire DrawTicket and withdraw its 0.55 ETH with withdrawETH before EIP-8151 activates; the fixed gas cannot
  be changed.
evidence_level: source
checks:
- id: gas
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile a fixed 3,000 gas
  line: 1180
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas
  bytecode: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  line: 1019
  for:
  - evidence-1
  - what
- id: sig1
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
  says: every proof's session signature goes through verifySig
  line: 1125
  for:
  - what
- id: key
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same verifySig
  line: 1056
  for:
  - notes
- id: cb
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only the oracle's callback sender can deliver a draw
  line: 1273
  for:
  - what
- id: skip
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: a failed proof takes the empty branch
  line: 1275
  for:
  - evidence-2
  - what
- id: log
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: LogResults(_potName, _fromTicket, _toTicket, winningTicket);
  says: only a passed proof logs the winning ticket
  line: 1284
  for:
  - evidence-2
  - what
- id: oar
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: OAR = OraclizeAddrResolverI(0x1d3B2638a7cC9f2CB3D298A3DA7a90B67E5506ed);
  says: on mainnet the contract uses Provable's resolver 0x1d3b...06ed
  line: 327
  for:
  - what
- id: getwin
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: require(msg.sender == owner);
  says: only the owner starts a draw
  lines:
  - 1289
  - 1290
  for:
  - whose
- id: withdraw
  source: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  file: DrawTicket.sol
  has: owner.send(this.balance);
  says: withdrawETH lets the owner take the whole balance without any signature
  lines:
  - 1311
  - 1313
  for:
  - action
  - whose
- id: owner
  call: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  fn: owner()(address)
  is: '0x5f7efa06f6380885697683c874db4123f7a3827d'
  says: the owner is 0x5f7e...827d
  for:
  - action
  - whose
- id: ownercode
  code: '0x5f7efa06f6380885697683c874db4123f7a3827d'
  is: empty
  says: the owner is an account with no code, so a 2,300-gas send reaches it
  for:
  - action
- id: ownernonce
  nonce: '0x5f7efa06f6380885697683c874db4123f7a3827d'
  is: 11166
  says: the owner has sent 11,166 transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  is: '545655803878048050'
  says: the contract holds 0.5457 ETH
  for:
  - action
- id: no-proxy
  storage: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: no-setowner
  selector: '0x18dd9ae3383de623db1ea37d8da5dde1dc74d356'
  fn: setOwner(address)
  absent: true
  says: the code has no owner setter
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
- who: r-18dd9ae3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: DrawTicket: every proof signature (session, Ledger) recovers with a fixed 3,000 gas; no proxy,
    upgrade or switch to another randomness path; Provable dormant (senders silent since early 2022, unregistered);
    the owner takes the 0.5457 ETH with withdrawETH: liveness. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter
    agreed.'
related: []
---

## What happens

DrawTicket logs a winning ticket only if Provable's random proof passes; each proof signature check gets a fixed 3,000 gas, so under EIP-8151 no draw resolves. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x18dd9ae3383de623db1ea37d8da5dde1dc74d356#code) calls the precompile with a constant 3,000 gas; verifySig uses it for every proof signature.
- [__callback](https://etherscan.io/address/0x18dd9ae3383de623db1ea37d8da5dde1dc74d356#code) logs the winning ticket only when the proof verifies; a failed proof does nothing.

## Reviewer notes

### Mechanism

getWinningTicket (lines 1289-1307, owner only) stores the ticket range and asks Provable for random bytes with a Ledger proof. __callback (1271-1286) requires the connector's cbAddress as sender, then runs oraclize_randomDS_proofVerify__returnCode; only a 0 return computes and logs the winning ticket (LogResults, line 1284), a failed proof leaves an empty branch. The proof check verifies the session signature (line 1125), the app key and the fixed LEDGERKEY (line 1056) with verifySig, which recovers through safer_ecrecover: call(3000, 1, ...) at line 1180, bytecode PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, addr is read from the unwritten buffer, the key comparison fails, and no draw is ever logged. The draw result is only an event; the contract's ETH pays oracle fees and the owner takes it with withdrawETH (send to an account with no code).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an update path for the gas: 3,000 is a literal in safer_ecrecover (line 1180), the EIP-1967 slot is empty and the code has no upgradeTo; getWinningTicket always asks for a Ledger-proved random query, with no setting to skip the proof.
- Ruled out: funds locked: the owner 0x5f7e...827d (no code, 11,166 transactions) can take the whole 0.5457 ETH with withdrawETH without any signature.
- Ruled out: a direct path past the proof: __callback compares msg.sender only with the connector's cbAddress, then always runs the proof check; no branch logs a result without it.
- Ruled out: the fixed-signer row on this address: the fixed Ledger key is checked only inside this 3,000-gas recovery, so this card covers it.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again; no call reached the contract in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
