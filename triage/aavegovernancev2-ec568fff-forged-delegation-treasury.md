---
id: aavegovernancev2-ec568fff-forged-delegation-treasury
format: 2
title: Forged Aave delegations pass payloads that move the ecosystem reserve
status: candidate
severity: MEDIUM
justification: A forged delegation passes any payload and moves the reserve's AAVE; the fix is a governance upgrade.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  name: "AaveGovernanceV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec568fffba86c094cf06b22134b23074dfe2252c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x79426a1c24b2978d90d7a5070a46c65b07bc4299"
value:
  usd: 48658030
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Aave votes and delegations to post-quantum signatures before a CRQC can forge the largest holders' keys.
evidence_level: source
checks:
- id: sigvote
  source: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  file: AaveGovernanceV2.sol
  lines:
  - 1125
  - 1141
  has: address signer = ecrecover(digest, v, r, s);
  says: a signed vote is counted for the address ecrecover returns, with no ERC-1271 step
  for:
  - what
  - evidence-1
  - justification
- id: directvote
  source: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  file: AaveGovernanceV2.sol
  line: 1113
  has: function submitVote(uint256 proposalId, bool support) external override {
  says: the same act works by a direct call, so a migrated voter can still vote from their own address
  for:
  - action
- id: delegateby
  source: "0x5d4aa78b08bc7c530e21bf7447988b1be7991322"
  file: src/BaseDelegation.sol
  lines:
  - 173
  - 193
  has: require(delegator == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: the token's signed delegation recovers the holder with ECDSA and moves both voting and proposition power to the delegatee
  for:
  - what
  - evidence-1
- id: strategy
  call: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  fn: getGovernanceStrategy()(address)
  is: "0xb7e383ef9b1e9189fc0f71fb30af8aa14377429e"
  says: voting power comes from the governance strategy, which reads the token's balances
  for:
  - what
- id: execauth
  call: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  fn: isExecutorAuthorized(address)(bool)
  args:
  - "0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7"
  is: true
  says: the long executor is authorized, so passed payloads reach it
  for:
  - what
- id: execdelay
  call: "0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7"
  fn: getDelay()(uint256)
  is: 604800
  says: the authorized executor queues payloads with a seven-day delay
  for:
  - notes
- id: execadmin
  call: "0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7"
  fn: getAdmin()(address)
  is: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  says: the executor answers to this governance alone
  for:
  - what
- id: reservebal
  call: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  fn: balanceOf(address)(uint256)
  args:
  - "0x25F2226B597E8F9514B3F68F00f494cF4f286491"
  is: 553530337761831703506263
  says: the ecosystem reserve holds 553,530.34 AAVE, the pot a treasury payload reaches
  for:
  - what
  - whose
- id: fundsadmin
  call: "0x25f2226b597e8f9514b3f68f00f494cf4f286491"
  fn: getFundsAdmin()(address)
  is: "0x3d569673daa0575c936c7c67c4e6aeda69cc630c"
  says: the reserve's funds move only through the reserve controller
  for:
  - what
- id: ctrlowner
  call: "0x3d569673daa0575c936c7c67c4e6aeda69cc630c"
  fn: owner()(address)
  is: "0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"
  says: the reserve controller answers to the governance executor stack, which the same AAVE voting power steers
  for:
  - what
- id: aaveprice
  call: "0x547a514d5e3769680ce22b2361c10ea13619e8a9"
  data: "0xfeaf968c"
  is: "0x0000000000000000000000000000000000000000000000050000000000006ccb000000000000000000000000000000000000000000000000000000020bf43c6c000000000000000000000000000000000000000000000000000000006b201a19000000000000000000000000000000000000000000000000000000006b201a2f0000000000000000000000000000000000000000000000050000000000006ccb"
  says: the AAVE / USD feed answers 87.9049022 at the block, which prices the escrow
  for:
  - notes
sources:
- who: "skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: submitVoteBySignature and the token's metaDelegate recover with ECDSA only, the long executor is the authorized path with a seven-day delay, and the reserve's controller answers to the governance executor stack."
  claims: "89d20b0fb9a8c752c73918175bd89600bc10a10c02cadb5dbb116db4aeb679b8"
related:
- aavegovernancev2-ec568fff-signed-shortcut-lost
---

## What happens

The governance counts a vote the voter sends or one signed with ECDSA, and the token moves a holder's voting power on a signed message the same way. Forged holder keys pass any payload, and the executor chain then moves the ecosystem reserve's 553,530 AAVE after a seven-day delay.

## Evidence

- [submitVoteBySignature](https://etherscan.io/address/0xec568fffba86c094cf06b22134b23074dfe2252c#code) recovers the voter with ecrecover, and the token's [metaDelegate](https://etherscan.io/address/0x5d4aa78b08bc7c530e21bf7447988b1be7991322#code) moves power on a signed message.

## Reviewer notes

### Mechanism

submitVoteBySignature (AaveGovernanceV2.sol 1125-1142) rebuilds the EIP-712 digest of (proposalId, support), recovers the signer with ecrecover, and _submitVote (1327+) records the signer's power at the proposal's start block, read through the governance strategy (getGovernanceStrategy = 0xb7e383ef, which adds the token's balances). submitVote (1113) is the same act from the caller. create (954-1000) accepts a proposal only from a sender with enough proposition power and only on an authorized executor (972); queue (1067-1085) hands the passed payload to the executor after executor.getDelay() (1070), and the authorized long executor (0x61910ecd, seven-day delay, admin = this governance) executes it.

The second signature path is the token: the AAVE proxy 0x7fc66500 runs AaveTokenV3 (implementation 0x5d4aa78b), whose metaDelegate (BaseDelegation.sol 173-194) recovers the holder with ECDSA.recover and moves both VOTING and PROPOSITION power to the delegatee the signature names, so forged holder keys build any delegation without holding the tokens.

The escrow is the ecosystem reserve (0x25F2226B, implementation AaveEcosystemReserveV2): 553,530.34 AAVE (reservebal). Its funds move only through the reserve controller (fundsadmin), which answers to the governance executor stack (ctrlowner), so the same AAVE voting power steers the release; the governance v2's long executor is the authorized path on this contract. The escrow's dollar figure prices the reserve at the registry's AAVE / USD feed (aaveprice): 553,530.34 AAVE at 87.9049022 is 48,658,030 dollars. The protocol collector's aTokens were not priced here and are on top of this figure.

### Checks

- Header facts: this address alone, at block 26,630,000; the scaffold read the name AaveGovernanceV2 from verified source, upgradeable no, admin 0x79426a1c (a V2-construction admin, not the executor chain), and 14 dollars of ETH held.
- Ruled out: an ERC-1271 step on the vote path: submitVoteBySignature recovers straight with ecrecover (1125-1142).
- Ruled out: the short executor: isExecutorAuthorized answers false for 0xEE56e2b3, so payloads cannot use its zero delay.
- Ruled out: copies: the dossier lists one address for this code.
- Who can change the rules: the governance is not a proxy (the scaffold read no proxy slots); the voting rules live in this contract's code and the strategy address, changeable by a payload through the governance itself, which an attacker who forges the delegate keys also controls. The token's implementation is upgradeable through its proxy admin.

### Questions

- The protocol collector (the aTokens of the v2 and v3 pools) is treasury value on top of the reserve priced here; its size is not established.
- The strategy contract's own trust path (AAVE plus stkAAVE balances) was read as an address only; a card on the strategy itself would restate this one.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
