---
id: biddableescrow-1ce865c8-stipend-locked-payout
format: 2
title: 'BiddableEscrow returns a bidder''s deposit only by a 2,300-gas transfer'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the arbitrator releases a deposit, by transfer to the stored bidder; a bidder''s code that can''t take it blocks it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1ce865c81e76aafd2003e69acd2d196d19aac144"
  name: "BiddableEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1ce865c81e76aafd2003e69acd2d196d19aac144#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x084a7b13c968b3326242c1a33c380f3e1c39de58"
value:
  usd: 34817
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Release or move each bidder''s deposit before the bidder''s account takes code that can''t accept a 2,300-gas transfer.'
evidence_level: onchain
checks:
- id: only-arb
  source: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  file: BiddableEscrow.sol
  line: 215
  has: 'require(msg.sender == arbitrator);'
  says: 'onlyArbitrator requires the arbitrator'
  for: [what, evidence-1, justification]
- id: release
  source: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  file: BiddableEscrow.sol
  line: 292
  has: 'function release(string _id) external onlyArbitrator {'
  says: 'release is external and onlyArbitrator'
  for: [what, evidence-1, justification]
- id: bidder-stored
  source: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  file: BiddableEscrow.sol
  line: 277
  has: 'msg.sender,'
  says: 'deposit stores the depositor as the escrow''s bidder'
  for: [what, evidence-1, whose]
- id: push
  source: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  file: BiddableEscrow.sol
  line: 307
  has: 'bidder.transfer(amount);'
  says: 'release pays the stored bidder by a 2,300-gas transfer'
  for: [what, evidence-1, justification, action]
- id: fees-only
  source: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  file: BiddableEscrow.sol
  line: 322
  has: '_to.transfer(transferAmount);'
  says: 'the owner''s withdrawal moves only the accumulated gas fees'
  for: [what, whose, notes]
- id: arbitrator
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  fn: arbitrator()(address)
  is: '0x0879afcccdace4495b01bab6390979bba2f1c080'
  says: 'the arbitrator is 0x0879afcccdace4495b01bab6390979bba2f1c080'
  for: [evidence-1, notes]
- id: arb-eoa
  code: '0x0879afcccdace4495b01bab6390979bba2f1c080'
  is: empty
  says: 'the arbitrator is an account with no code'
  for: [notes]
- id: arb-nonce
  nonce: '0x0879afcccdace4495b01bab6390979bba2f1c080'
  is: 25
  says: 'the arbitrator has sent 25 transactions'
  for: [notes]
- id: arb-nonce-2020
  nonce: '0x0879afcccdace4495b01bab6390979bba2f1c080'
  is: 25
  at: 11557769
  says: 'the arbitrator had sent the same 25 transactions by December 2020'
  for: [notes]
- id: open-escrow
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  fn: getEscrowDeposit(string)(address,bytes,uint256)
  args: ['5fd3e4b2094a4c0c65ac2432']
  is: ['0x76c4bcfdfb5af14b8f2a8012ddb29da89434a72b', '0x386661616562303631613538316133366464616664623432326235386333346234323831653535626230666630653539353063313664656161633530376434336630326437383661303436353333303636653764636330393966613531373930646332353239633232613361626165343533363535656462616537366262646531663963336235643764663766333964626561343265396238326634366137366366623164306263313961356134616665366463323661643864323637616238', 1831959898624905472]
  says: 'escrow 5fd3e4b2094a4c0c65ac2432 holds 1.831959898624905472 ETH for bidder 0x76c4bcfdfb5af14b8f2a8012ddb29da89434a72b'
  for: [evidence-2, whose, notes]
- id: fees
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  fn: accumulatedGasFees()(uint256)
  is: 25155983000000000
  says: 'the accumulated gas fees are 0.025155983 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1ce865c81e76aafd2003e69acd2d196d19aac144']
  is: 23220477324425700058
  says: 'the contract holds 23.220477324425700058 ETH'
  for: [whose, notes]
- id: release-ok
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  data: '0xf34e3723000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000183566643365346232303934613463306336356163323433320000000000000000'
  from: '0x0879afcccdace4495b01bab6390979bba2f1c080'
  is: '0x'
  says: 'the arbitrator can release escrow 5fd3e4b2094a4c0c65ac2432 to its bidder'
  for: [what, evidence-2, justification]
- id: release-reverts-code
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  data: '0xf34e3723000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000183566643365346232303934613463306336356163323433320000000000000000'
  from: '0x0879afcccdace4495b01bab6390979bba2f1c080'
  override:
    '0x76c4bcfdfb5af14b8f2a8012ddb29da89434a72b':
      code: '0x600080fd'
  reverts: true
  says: 'with revert-only code at the bidder, the same release reverts'
  for: [what, evidence-2, justification, action]
- id: release-other
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  data: '0xf34e3723000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000183566643365346232303934613463306336356163323433320000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody but the arbitrator can release it'
  for: [what, evidence-1, justification]
- id: owner
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  fn: owner()(address)
  is: '0x084a7b13c968b3326242c1a33c380f3e1c39de58'
  says: 'the owner is 0x084a7b13c968b3326242c1a33c380f3e1c39de58'
  for: [notes]
- id: set-arb
  source: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  file: BiddableEscrow.sol
  line: 228
  has: 'function setArbitrator(address _newArbitrator) external onlyOwner {'
  says: 'the owner can replace the arbitrator with setArbitrator'
  for: [notes]
- id: set-arb-owner
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  fn: 'setArbitrator(address)()'
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x084a7b13c968b3326242c1a33c380f3e1c39de58'
  is: '0x'
  says: 'the owner can set another arbitrator'
  for: [notes]
- id: set-arb-other
  call: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  fn: 'setArbitrator(address)()'
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody else can set the arbitrator'
  for: [notes]
- id: transfer-owner
  source: '0x1ce865c81e76aafd2003e69acd2d196d19aac144'
  file: BiddableEscrow.sol
  line: 95
  has: 'function transferOwnership(address newOwner) public onlyOwner {'
  says: 'the owner can transfer ownership with transferOwnership'
  for: [notes]

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-179, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release is onlyArbitrator and pays the stored bidder by transfer; the arbitrator is live and the bidder is no code; with revert-only code at the bidder it reverts; 23.22 ETH held."
  claims: "e805753252f4f0ad93640dc861797ff92cb7556ebd09b6d6f5998c86eabe3bc2"
related:
- biddableescrow-1ce865c8-rotate-signer-before-migrating
---

## What happens

BiddableEscrow holds auction deposits for the bidder who sent them. Only the arbitrator can release one, and it pays the stored bidder with transfer. If the bidder's account has code that can't take the 2,300-gas stipend, the release reverts and the deposit stays.

## Evidence

- [release](https://etherscan.io/address/0x1ce865c81e76aafd2003e69acd2d196d19aac144#code) is onlyArbitrator and pays bidder.transfer(amount) to the bidder that deposit stored; no bidder can withdraw.
- Escrow 5fd3e4b2094a4c0c65ac2432 holds 1.83 ETH: [release](https://etherscan.io/address/0x1ce865c81e76aafd2003e69acd2d196d19aac144#code) succeeds from the arbitrator and reverts with revert-only code at its bidder.

## Reviewer notes

### Mechanism

deposit (lines 247-282) checks the arbitrator's signature over the escrow id, amount and data, then stores msg.sender as the bidder with msg.value (lines 275-279). release(string _id) (lines 292-314) is external onlyArbitrator (line 215): it deletes the escrow, books RELEASE_GAS_FEES times tx.gasprice as accumulatedGasFees, and pays bidder.transfer(amount) (line 307). A failed transfer reverts the whole release, so the escrow stays stored and its ETH stays in the contract; the arbitrator loses nothing by the failure. There is no bidder withdrawal or cancel. The owner 0x084a7b13c968b3326242c1a33c380f3e1c39de58 can move only accumulatedGasFees with withdrawAccumulatedFees(address) (lines 318-323), replace the arbitrator with setArbitrator(address) (line 228), move ERC-20 tokens with reclaimToken (line 119), or transfer ownership with transferOwnership(address) (line 95). The contract is not a proxy.

At block 26,660,000 the contract holds 23.220477324425700058 ETH, of which 0.025155983 ETH is accumulated gas fees and the rest bidder deposits; the balance is mixed. Escrow 5fd3e4b2094a4c0c65ac2432 holds 1.831959898624905472 ETH for bidder 0x76c4bcfdfb5af14b8f2a8012ddb29da89434a72b, an account with no code. The arbitrator 0x0879afcccdace4495b01bab6390979bba2f1c080 is an account with no code whose nonce has been 25 since block 11,557,769 (December 2020), when the last release ran: the path is dormant, but a quiet key is presumed live and can still release.

### Checks

- Header facts: this address alone, at block 26,660,000.
- release of escrow 5fd3e4b2094a4c0c65ac2432 from the arbitrator returns; with revert-only code at its bidder it reverts; from another caller it reverts.
- Ruled out: another exit for a deposit (no bidder withdraw, the owner's withdrawal is capped at the fees, no upgrade path).
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path; the signature is checked on deposit, not on release.
- The arbitrator's own signature on deposit is a separate issue, filed on its own card.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant arbitrator does not take it out.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
