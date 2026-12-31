---
id: optimismportal2-7f82f57f-kailua-blob-opening
format: 2
title: MegaETH withdrawals can stall on a forged Kailua blob opening
status: confirmed
severity: LOW
justification: A forged opening faults honest proposals; the guardian can already switch to the registered permissioned game.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-14
block: 26628000
contract:
  address: "0x7f82f57f0dd546519324392e408b01fcc7d709e8"
  name: "OptimismPortal2"
  project: megaeth
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f82f57f0dd546519324392e408b01fcc7d709e8#code
  proxy_of: "0x55400445e384393f9c1be23e7e734e8d44ed9fd9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x15fcb0120d414f246ead019ca4bdf97447cd8d90"
value:
  usd: 2689113
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the guardian switch to the registered permissioned game; Kailua proposals already posted stay open to forged faults until resolved.
evidence_level: source
primitive: kzg
checks:
- id: project-docs
  ref: "https://github.com/megaeth-labs/documentation/blob/e87c97995eb8353b9fe3bb74c0e6bb32b62628e5/docs/user/force-inclusion.md?plain=1#L29"
  says: "MegaETH's own documentation at this commit names this address as its mainnet OptimismPortal (line 29)"
  for: [project]
- id: respected-type
  call: "0x7f82f57f0dd546519324392e408b01fcc7d709e8"
  fn: respectedGameType()(uint32)
  is: 1337
  says: "the portal accepts withdrawal proofs only against games of type 1337"
  for: [what, evidence-2]
- id: factory
  call: "0x7f82f57f0dd546519324392e408b01fcc7d709e8"
  fn: disputeGameFactory()(address)
  is: "0x8546840adf796875cd9aacc5b3b048f6b2c9d563"
  says: "the portal's dispute game factory"
  for: [what, notes]
- id: kailua-impl
  call: "0x8546840adf796875cd9aacc5b3b048f6b2c9d563"
  fn: gameImpls(uint32)(address)
  args: [1337]
  is: "0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84"
  says: "the factory clones KailuaGame 0x8c0ed8dd for every type-1337 proposal"
  for: [what, evidence-2, notes]
- id: permissioned-impl
  call: "0x8546840adf796875cd9aacc5b3b048f6b2c9d563"
  fn: gameImpls(uint32)(address)
  args: [1]
  is: "0xb2e4d20ecf58f2ce6a8d3bf0c982c2c77be42152"
  says: "type 1, a PermissionedDisputeGame, is already registered on the same factory"
  for: [justification, action]
- id: guardian
  call: "0x7f82f57f0dd546519324392e408b01fcc7d709e8"
  fn: guardian()(address)
  is: "0xb2a9eb0c7b729c3ec704e843ef260084b3cae67f"
  says: "the guardian, a Safe, is the one account that can change the respected game type"
  for: [justification, action]
- id: set-type
  source: "0x55400445e384393f9c1be23e7e734e8d44ed9fd9"
  file: src/L1/OptimismPortal2.sol
  lines: [510, 511]
  has: "if (msg.sender != guardian()) revert Unauthorized();"
  says: "only the guardian sets the respected game type"
  for: [justification, action]
- id: prove-type
  source: "0x55400445e384393f9c1be23e7e734e8d44ed9fd9"
  file: src/L1/OptimismPortal2.sol
  lines: [314, 318]
  has: "if (gameType.raw() != respectedGameType.raw()) revert InvalidGameType();"
  says: "a withdrawal is proven only against a game of the respected type"
  for: [what, notes]
- id: kzg-call
  source: "0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84"
  file: src/KailuaLib.sol
  lines: [184, 188]
  has: "(bool _success, bytes memory kzgResult) = KZG.call(kzgCallData);"
  says: "verifyKZGBlobProof sends the opening to the point-evaluation precompile, whose address is 0x0a (line 129)"
  for: [what, evidence-1]
- id: kzg-addr
  source: "0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84"
  file: src/KailuaLib.sol
  line: 129
  has: "address internal constant KZG = address(0x0a);"
  says: "the precompile called is 0x0a"
  for: [what, evidence-1]
- id: intermediate
  source: "0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84"
  file: src/KailuaGame.sol
  lines: [219, 226]
  has: "KailuaKZGLib.verifyKZGBlobProof(proposalBlobHash, blobPosition, outputFe, blobCommitment, kzgProof);"
  says: "a proposal's intermediate outputs are read from its own blob only through that KZG check"
  for: [what, evidence-1]
- id: trail-fault
  source: "0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84"
  file: src/KailuaTournament.sol
  lines: [605, 611]
  has: "updateProofStatus(payoutRecipient, childContract.signature(), ProofStatus.FAULT);"
  says: "proveTrailFault marks a proposal faulty once one KZG opening shows a nonzero trailing value, with no ZK proof"
  for: [what, evidence-1]
- id: proven-once
  source: "0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84"
  file: src/KailuaTournament.sol
  lines: [224, 226]
  has: "revert AlreadyProven();"
  says: "a proposal's status is set once, so a validity proof cannot undo a fault"
  for: [what, notes]
- id: output-count
  call: "0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84"
  fn: PROPOSAL_OUTPUT_COUNT()(uint64)
  is: 3600
  says: "each proposal publishes 3,600 outputs in one 4,096-element blob; the rest must be zero"
  for: [notes]
- id: treasury
  call: "0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84"
  fn: KAILUA_TREASURY()(address)
  is: "0x01853f268b170d4a15d0c3ae905757b5ec8375f3"
  says: "the treasury that holds proposers' bonds and lets them propose"
  for: [notes]
- id: vanguard
  call: "0x01853f268b170d4a15d0c3ae905757b5ec8375f3"
  fn: vanguard()(address)
  is: "0x6644d495d22b0d25e904098d61520c95befc8ec5"
  says: "a vanguard is set, whose advantage keeps other proposers out"
  for: [what, notes]
- id: vanguard-advantage
  call: "0x01853f268b170d4a15d0c3ae905757b5ec8375f3"
  fn: vanguardAdvantage()(uint64)
  is: 1152921504606846975
  says: "the vanguard's advantage never runs out at this setting"
  for: [what, notes]
- id: eliminated-out
  source: "0x01853f268b170d4a15d0c3ae905757b5ec8375f3"
  file: src/KailuaTreasury.sol
  lines: [343, 346]
  has: "revert BadAuth();"
  says: "an eliminated proposer can never propose again"
  for: [what, notes]
- id: vanguard-gate
  source: "0x01853f268b170d4a15d0c3ae905757b5ec8375f3"
  file: src/KailuaTreasury.sol
  lines: [367, 373]
  has: "revert VanguardError(address(tournament.parentGame()));"
  says: "anyone but the vanguard is refused while its advantage lasts"
  for: [what, notes]
- id: permissioned-proposer
  call: "0xb2e4d20ecf58f2ce6a8d3bf0c982c2c77be42152"
  fn: proposer()(address)
  is: "0x6644d495d22b0d25e904098d61520c95befc8ec5"
  says: "the registered permissioned game names the same proposer as the Kailua vanguard, so a switch leaves a working proposer"
  for: [justification, action]
- id: guardian-threshold
  call: "0xb2a9eb0c7b729c3ec704e843ef260084b3cae67f"
  fn: getThreshold()(uint256)
  is: 1
  says: "the guardian Safe acts on one signature"
  for: [justification, notes]
- id: guardian-owner
  call: "0xb2a9eb0c7b729c3ec704e843ef260084b3cae67f"
  fn: getOwners()(address[])
  is: ["0x0a383ff8387cf07315f476d1686e95b1a97adc97"]
  says: "its one owner, an account with no code, is the one known operator who switches the game type"
  for: [justification, notes]
sources:
- who: "skylenet:T-01a274d6-a249-76c4-a28a-403a444228aa"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "misilva73:be0f9cfd-4db2-4f1f-9a15-9b1349508c67, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Source and checks back every claim: proveTrailFault (KailuaTournament:567-611) faults on one 0x0a opening, status set once (219-226), vanguard gate (Treasury 367-373); no void or duplicate found."
  claims: "8de9570a19e8503a66155b23dfb542dd723056938f5cc95b29bcbbc0ea5f2bd2"
related: [preimageoracle-70a3e311-fault-proof-blob-opening, onestepproverhostio-a07cd154-fault-proof-blob-opening, safe-92e0e0b1-admin-owner-keys]
---

## What happens

MegaETH's portal pays withdrawals on Kailua proposals, which publish their outputs in a blob. A proposal is marked faulty on one KZG opening of a nonzero value where zeros must be. A forged opening faults the sole proposer's honest proposals for good, so withdrawals stall until the Safes act.

## Evidence

- [KailuaLib](https://sourcify.dev/server/repo-ui/1/0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84) lines 184-188 send openings to precompile 0x0a, and KailuaTournament lines 605-611 mark a proposal faulty on one.
- The [portal](https://etherscan.io/address/0x7f82f57f0dd546519324392e408b01fcc7d709e8#readProxyContract) accepts withdrawal proofs only on game type 1337, which the factory runs as [KailuaGame](https://etherscan.io/address/0x8c0ed8dd0ccf6d596e321d81ed895ad51fe30b84#code) clones.

## Reviewer notes

### Mechanism

The portal (proxy of OptimismPortal2 0x55400445) proves withdrawals only on games of its respected type, 1337 (lines 314-318). Its factory 0x8546840a clones KailuaGame 0x8c0ed8dd for each proposal; the clones are the per-proposal games, created through KailuaTreasury 0x01853f26. Each proposal posts 3,600 outputs in one blob, its trailing 496 field elements zero. `proveTrailFault` (KailuaTournament 567-611) takes a field element and opening, checks it through `verifyIntermediateOutput` (KailuaGame 219-226, KailuaLib 170-190, precompile 0x0a) and marks the proposal FAULT with no ZK proof. With the KZG setup's secret, anyone opens a zero to a nonzero value. Status is set once (224-226), so `proveValidity` cannot undo it; `pruneChildren` eliminates the proposer, who can never propose again (Treasury 343-346). The vanguard 0x6644d495 has an advantage that never runs out, so nobody else can propose (367-373): new proposals and new withdrawal proofs stop until the factory's owner Safe 0x92e0e0b1 assigns a new vanguard or the guardian switches the type.

### Checks

- Ruled out theft through this path: a false proposal is still faulted by `proveOutputFault`, which needs a RISC Zero proof; and only the vanguard proposes.
- Withdrawals already proven on a resolved Kailua game still finalize after a switch (checkWithdrawal 528-595 checks only that the type was respected at creation), so the switch costs the windows of proposals already posted.
- Guardian: `superchainConfig().guardian()` is Safe 0xb2a9eb0c. Factory owner: Safe 0x92e0e0b1. Factory games at the block: 9,738.
- Value: what the portal holds (1,849.80 ETH and one priced token), users' deposits.
- Other Kailua copies: BOB and Ronin register type 1337 but respect type 1; SOON's portal uses an output oracle.

- Second reading (#2690): the guardian Safe is 1 of 1, owner 0x0a383ff8 (no code); the permissioned game's proposer is the vanguard 0x6644d495, so a switch to type 1 keeps a proposer. Rating LOW holds: one known operator changes a setting.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26628000.
- 2026-12-14: reported for #2635; address and rating LOW per the lead's ruling on #2635 (one known operator switches to the registered permissioned game).
- 2026-12-14: confirmed by a second reader (#2690); permissioned proposer and guardian Safe owners added as checks; LOW kept.
