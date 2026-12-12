---
id: sweepmultiround-seaportstrategy-v1-f418c639-rotate-signer-before-migrating
format: 2
title: Sweep strategy's keeper key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: the action fails only when the keeper''s own account takes real code; the owner
  can rotate first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  name: SweepMultiRound_SeaportStrategy_v1
  project: sweepmultiround
  code: bytecode
  code_url: https://etherscan.io/address/0xf418c63987cfa67fdecc7f8d98806fb89cfd970c#code
  proxy_of: '0xf86f9e02a72cfb29aece290ef024274f424aa1ac'
  copies: 2
  family: aaebc6c6572493a2e70dc865a6501eba
  upgradeable: 'yes'
  admin: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Set a fresh keeper with setKeeper before the current keeper key's account takes real code.
evidence_level: bytecode
checks:
- id: keeper
  call: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  fn: keeper()(address)
  is: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  says: the address the contract stores as keeper
  for:
  - what
- id: keeper-slot
  storage: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  slot: 50
  is: '0x00000000000000000000000094d84a02448856005124c678dd435fe3b87f54c7'
  says: the keeper sits in plain storage slot 50, the slot the signature check reads
  for:
  - evidence-1
  - what
- id: keeper-code
  code: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the keeper's account today holds an EIP-7702 delegation, which the change still recovers
  for:
  - evidence-3
  - justification
  - what
- id: keeper-nonce
  nonce: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  is: 1805
  says: the keeper account is live
  for:
  - evidence-3
- id: owner
  call: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  fn: owner()(address)
  is: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  says: the owner account whose guard setKeeper checks
  for:
  - notes
- id: owner-code
  code: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  is: delegation
  target: '0x69007702764179f14f51cdce752f4f775d74e139'
  says: the owner's account also holds an EIP-7702 delegation and is live
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  is: 828
  says: the owner account is live
  for:
  - evidence-3
- id: owner-can-set
  call: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  data: '0x748747e60000000000000000000000000000000000000000000000000000000000000001'
  from: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  is: ''
  says: simulated at the block, the owner's setKeeper call succeeds (setKeeper(address) calldata with a placeholder
    new keeper)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other-cannot-set
  call: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  fn: setKeeper(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000001234'
  says: 'any caller but the owner is refused: only the owner can replace the keeper'
  for:
  - action
  - evidence-2
  - what
- id: sig-compare
  bytecode: '0xf86f9e02a72cfb29aece290ef024274f424aa1ac'
  has: '0x615839565b6032546001600160a01b03908116911603'
  says: after the signature-recovery helper call the code reads storage slot 50, the keeper, and compares it with
    the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-gas
  bytecode: '0xf86f9e02a72cfb29aece290ef024274f424aa1ac'
  has: '0x60015afa'
  says: the recovery precompile at address 1 is called with GAS, all remaining gas, so no fixed gas amount fails
    under the change
  for:
  - justification
- id: no-erc1271
  selector: '0xf86f9e02a72cfb29aece290ef024274f424aa1ac'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: 'the ERC-1271 isValidSignature selector is absent: a keeper account with code is never asked another way'
  for:
  - what
- id: paused
  call: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: version
  call: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  fn: version()(string)
  is: SweepMultiRound_SeaportStrategy_v1
  says: 'the on-chain name of the strategy: a SweepMultiRound sweep system'
  for:
  - name
  - project
- id: proxy-impl
  storage: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f86f9e02a72cfb29aece290ef024274f424aa1ac'
  says: the proxy runs the implementation whose bytecode the other checks read
  for:
  - notes
- id: setup-tx
  tx: '0x7b96965e7930c37a8e9efa5453f686201a228d4cf4a50d592cdfd6a90f949a23'
  to: '0xf418c63987cfa67fdecc7f8d98806fb89cfd970c'
  ok: true
  says: the owner's last recorded transaction (a configuration call) succeeded at block 25,946,099
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f418c639, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A SweepMultiRound sweep-strategy proxy (unverified implementation; the recovered-address comparison
    is backed by a bytecode check, with ecrecover at all gas and no ERC-1271 selector): its fundTickets path runs
    only with an ECDSA signature of the keeper key stored in slot 50, which setKeeper (owner-only; simulated calls
    at the block succeed from the owner and revert OwnableUnauthorizedAccount otherwise) replaces; both keeper and
    owner are live EIP-7702-delegated EOAs and the contract is unpaused. PQ-17 migration notice, INFORMATIONAL (the
    row was LOW), kept a candidate by its bytecode evidence with the refuter''s re-run as the second check: nothing
    breaks until the keeper key''s account takes real code; a delegation keeps verifying; the keeper''s direct keeper-only
    functions and owner-authorized ticket sources survive migration, so the notice covers only the keeper-signed
    funding path. The funding path already reverts RoundNotActive on the current round with nobody migrating, so
    nothing fails under the change by itself. Refuter agreed with no objections; reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the EIP-1967 proxy's implementation slot names the 23,089-byte unverified code the checks read (re-read), storage slot 50 holds the keeper exactly as the signature check compares it (bytecode check re-read; the refuter's slot-50 override changed keeper() accordingly), setKeeper writes that slot behind the owner guard (simulated calls succeed from the namespaced owner and revert with the ownable error for another caller), both keeper and owner are live EIP-7702-delegated EOAs that still recover under the change, and the ERC-1271 selector is absent so a keeper with real code is never asked another way. The funding path hands the precompile all remaining gas (not PQ-14), and the card correctly notes that the path already reverts RoundNotActive on the current round with nobody migrating - nothing fails under the change by itself. The keeper's direct keeper-only functions and owner-authorized ticket sources surviving migration are named, so the notice covers only the keeper-signed funding path. PQ-17 and INFORMATIONAL fit; the card stays a candidate on its bytecode evidence with the refuter's re-run as the second check. project=sweepmultiround comes from the contract's own version() string. No other card covers this address."
  claims: "2d58a7b535ad72ec1bb7a350ee87a6227fec71376417aa0960a779ce7c453aa4"
related: []
---

## What happens

Its ticket-funding call reverts unless the funding batch carries the stored keeper key's signature. If the keeper's account takes real code, the recovery returns nothing and funding reverts; an EIP-7702 delegation still recovers. The owner can set a new keeper; it is not paused.

## Evidence

- [The code](https://etherscan.io/address/0xf86f9e02a72cfb29aece290ef024274f424aa1ac#code) recovers a funding batch's signature and reverts unless it yields the keeper in storage slot 50.
- [setKeeper](https://etherscan.io/address/0xf418c63987cfa67fdecc7f8d98806fb89cfd970c#code) writes that slot, refuses every caller but the owner, and simulated calls confirm both at the block.
- The [keeper](https://etherscan.io/address/0x94d84a02448856005124c678dd435fe3b87f54c7) and owner are live delegated accounts; the owner's last recorded transaction succeeded at block 25,946,099.

## Reviewer notes

### Mechanism

An EIP-1967 UUPS proxy runs an unverified implementation (23,089 bytes); version() reads SweepMultiRound_SeaportStrategy_v1. Storage slot 50 holds the keeper; setKeeper(address) writes it and emits KeeperUpdated(address,address). setKeeper runs the owner guard first: the namespaced owner slot (read at the block: 0xfe93d561a66c7f71862219bbd640bddb9f7eb1be) is required, and a simulated setKeeper from that owner succeeds while one from another account reverts OwnableUnauthorizedAccount. The keeper-signed path is fundTickets at selector 0x606a5283. After round-state, caller, time and value checks it hashes the batch, calls the precompile at address 1 with all remaining gas to recover, and reverts unless the recovered address equals slot 50. The isValidSignature selector is absent, so a keeper account with code is never asked by ERC-1271. Slot 50's only other writer is initialize (set at deployment). At the block both the keeper's and the owner's accounts hold EIP-7702 delegations (nonces 1,805 and 828) and still recover under the change. If the keeper's account takes real code, the recovery returns nothing and fundTickets reverts until the owner sets a new keeper. The keeper keeps direct keeper-only functions (openRound, attemptPurchase need msg.sender == keeper, which survives), and sources the owner authorizes can add tickets directly. Not paused; the activity table shows 14 transactions in the 90 days to the block, the last on 2026-09-10.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No fixed gas amount: the recovery precompile is called with GAS (all remaining gas), so no call layer fails on a fixed 3,000-gas recovery under the change.
- Ruled out: No replay evidence exists for this family (the dossier lists none), and the three latest transactions traced made no recoveries, so no sender-gas-limit finding is added here.
- Ruled out: No ERC-1271 fallback for a keeper account with code: the isValidSignature selector is absent from the code, and the recovery result is only compared with the keeper slot.
- Ruled out: Not a signature-rechecked path: the batch signature is checked in the same call that uses it, so this is a notice about the stored key, not a rated finding.
- Ruled out: The path is not closed: the contract is not paused, the keeper is set, and the owner account is live at the block, so the signed path can run and can be re-keyed.
- Ruled out: This row stands for two addresses with the same code; this card covers this proxy alone and no other address's state was read.
- Ruled out: beside the signed path, ticket sources the owner authorizes can add tickets directly; that owner-set path does not replace the keeper-signed one for ordinary callers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
