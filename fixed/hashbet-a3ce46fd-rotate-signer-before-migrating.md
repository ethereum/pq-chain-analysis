---
id: hashbet-a3ce46fd-rotate-signer-before-migrating
format: 2
title: HashBet owner key must rotate before that account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: the signature path dies when the owner''s account takes real code; rotate the
  key first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  name: HashBet
  project: hashbet
  code: verified
  code_url: https://etherscan.io/address/0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b585cf2711f1711e93cd73e48b1db781909b325'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a fresh key before the current owner account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  file: HashBet.sol
  line: 335
  has: require (owner() == ecrecover(signatureHash, 27, r, s)
  says: placeBet accepts a bet only when the signature recovers the stored owner, with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  file: HashBet.sol
  lines:
  - 156
  - 159
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: transferOwnership writes the stored owner and only the current owner can call it
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  fn: owner()(address)
  is: '0x0b585cf2711f1711e93cd73e48b1db781909b325'
  says: the trusted key at the block
  for:
  - action
  - justification
  - what
- id: ownerclean
  code: '0x0b585cf2711f1711e93cd73e48b1db781909b325'
  is: empty
  says: the owner account holds no code today, so the notice still stands for this key
  for:
  - action
- id: locked
  call: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  fn: lockedInBets()(uint256)
  is: '0'
  says: no bet is open at the block, so nothing is owed to a player
  for:
  - what
  - whose
- id: dormant
  logs: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  topic: '0xe49dc342a2664c9376180e6cd7e3e53ba5d52541c470911b4b8f8a2fcb1b2c61'
  from: 25790999
  to: 26438999
  count: 0
  says: the contract's only bet event fired in no block of the 90 days to the pinned block
  for:
  - evidence-2
  - what
- id: lastbet
  tx: '0x4766c229e8c2ddfa8c2da07694bd41e787a5525f48f209f9519f8a6ffbc4358a'
  to: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  ok: true
  says: a real bet placed through placeBet and signed by the owner key in 2022
  for:
  - evidence-2
- id: sweep
  source: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  file: HashBet.sol
  lines:
  - 308
  - 312
  has: beneficiary.transfer(withdrawAmount)
  says: the owner can withdraw the balance minus open bets to any address it names
  for:
  - whose
- id: bankroll
  source: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  file: HashBet.sol
  lines:
  - 262
  - 266
  has: cumulativeDeposit += msg.value
  says: ETH sent to the contract is recorded as the house bankroll
  for:
  - whose
- id: settle
  source: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  file: HashBet.sol
  line: 403
  has: function settleBet(uint reveal, bytes32 transactionHash) external onlyOwner
  says: settlement checks the caller's address, not a signature, so it does not depend on the recovery
  for:
  - notes
- id: team
  source: '0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d'
  file: HashBet.sol
  line: 523
  has: hashbet support
  says: the verified source directs players with an unsettled bet to contact hashbet support, naming the project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3ce46fd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HashBet: placeBet (the only betting path) requires owner() to equal the ecrecover of a stored,
    owner-replaceable key, which dies when that account takes real code; an EIP-7702 delegation keeps working. INFORMATIONAL
    PQ-17 notice, not LOW. Idle at the block (zero BetPlaced events in the 90 days, lockedInBets 0, the 167 recoveries
    in the study''s table all name the same owner so the key never rotated) but not closed: the owner can top the
    bankroll and betting restarts, which the card states. whose operator (the owner-only sweeps; settlement gates
    the caller, not a signature, so nothing locks). project hashbet from the verified-source contact line. Refuter
    agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: placeBet requires owner() to equal the recovery with no ERC-1271 path, transferOwnership can replace that live key, and the dormancy (no bet events in 90 days, restartable by topping the bankroll) is stated"
  claims: "f515da2d7cf43a22d329ac7f5d0fd3cf8555cbccaed4d8d03f1477a84b2382de"
related: []
---

## What happens

Betting goes through placeBet, which takes a bet only when its signature recovers the contract's owner. If that account takes real code, the recovery returns nothing and every bet is rejected; an EIP-7702 delegation still works. No bet has been placed in the 90 days to the block, and none is open.

## Evidence

- [placeBet](https://etherscan.io/address/0xa3ce46fdff75a20758aa59fb81c9bc484f7a0f3d#code) takes a bet only when the signature recovers the stored owner, and transferOwnership can replace that key.
- The owner's key signed [this bet](https://etherscan.io/tx/0x4766c229e8c2ddfa8c2da07694bd41e787a5525f48f209f9519f8a6ffbc4358a) in 2022; no bet event exists in the 90 days to the block.

## Reviewer notes

### Mechanism

placeBet (line 322) hashes uint40(commitLastBlock) and commit and requires owner() == ecrecover(signatureHash, 27, r, s) (line 335); v is fixed at 27 and there is no ERC-1271 path. The compared value is Ownable's stored _owner; transferOwnership (lines 156-159), callable by the current owner only, writes it. Under EIP-8151 the recovery returns nothing for an account with real code, so the require fails and the signature path stops; an EIP-7702 delegation is still recovered. The owner's other powers check the caller's address, not a signature: settleBet (line 403), settleBetUncleMerkleProof (line 421), withdrawFunds (line 308), the setters and kill (line 713) keep working for a migrated owner. withdrawFunds pays any named beneficiary through a 2,300-gas transfer and kill sends the whole balance to the owner, so the operator's money stays reachable after a migration. At the block the owner is 0x0b585cf2711f1711e93cd73e48b1db781909b325, an account with no code; lockedInBets is 0 and the contract holds 0.0038 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: the source has one ecrecover (line 335) and no isValidSignature anywhere, so a migrated owner has no way to answer the check.
- Ruled out: The key rotated since the bets: all 167 recoveries in the study's table (blocks 14,765,252 to 15,350,006) return the address owner() still returns at the block, so the trusted key is unchanged.
- Ruled out: Funds stranded by a migration: settlement and withdrawal gate the caller's address, not a signature (settleBet line 403, withdrawFunds line 308), withdrawFunds pays any beneficiary it is given, and kill (line 713) sends the balance to the owner.
- Ruled out: A retired or unused copy: one address runs this code, and this address took and paid bets, so the notice reaches a live if idle contract.
- Ruled out: A fixed gas stipend on the recovery: placeBet calls the precompile plainly with no gas argument, so a sender's own gas limit is the only bound; the study's replay list for this family is empty and no replay is cited.
- Ruled out: The key already migrated: a code check shows the owner's account with no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
