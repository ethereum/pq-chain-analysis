---
id: dao-eebe6f7f-rotate-signer-before-migrating
format: 2
title: DAO members must move their voting tokens before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a member's account takes real code; a vote can move that member's tokens to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  name: Dao
  label: 'created by XDAO: Factory'
  code: verified
  code_url: https://etherscan.io/address/0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782#code
  copies: 712
  family: 6fff5ce63b9c3d0c5b6ef913ee26a23a
  upgradeable: 'no'
value:
  usd: 28084
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move a member's voting tokens to a new address with a vote calling move before that member's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  file: contracts/core/Dao.sol
  line: 273
  has: address signer = ethSignedHash.recover(_sigs[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: share
  source: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  file: contracts/core/Dao.sol
  lines:
  - 280
  - 286
  has: share * 100 < totalSupply() * quorum
  says: the recovered signers' token balances must reach the quorum share of the supply
  for:
  - evidence-1
  - justification
  - what
- id: move
  source: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  file: contracts/core/Dao.sol
  lines:
  - 416
  - 423
  has: external onlyDao returns (bool)
  says: move, callable by the DAO through a vote, reassigns a member's tokens
  for:
  - action
  - justification
- id: notransfer
  source: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  file: contracts/core/Dao.sol
  line: 581
  has: 'GT: transfer is prohibited'
  says: members cannot transfer the voting tokens themselves
  for:
  - action
- id: payout
  source: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  file: contracts/core/Dao.sol
  line: 347
  has: payable(_recipient).sendValue((address(this).balance * _share) / 1e18);
  says: the treasury is paid out to members by share when they burn LP
  for:
  - whose
- id: permitted-fn
  source: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  file: contracts/core/Dao.sol
  line: 151
  has: 'require(permitted.contains(msg.sender), "DAO: only for permitted");'
  says: a permitted address executes calls without signatures
  for:
  - what
- id: permitted
  call: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  fn: getPermitted()(address[])
  args: []
  is:
  - '0xa04ad441e0402f5bcd4551b85282bc0fdea4d762'
  says: one address is permitted
  for:
  - what
- id: supply
  call: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  fn: totalSupply()(uint256)
  args: []
  is: 2000000000000000000
  says: the voting token supply is 2e18
  for:
  - what
- id: quorum
  call: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  fn: quorum()(uint8)
  args: []
  is: 49
  says: the quorum is 49%
  for:
  - what
- id: bal1
  call: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc44bbab8b97f1e9576a06ef6b0d2c9d691c2095'
  is: 1000000000000000000
  says: one member holds half
  for:
  - what
- id: bal2
  call: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08e5f6377ec3f36d80f5218ab3f37dad920bf749'
  is: 1000000000000000000
  says: another member holds the other half
  for:
  - what
- id: votes-now
  storage: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  slot: '0xb'
  is: '0x000000000000000000000000000000000000000000000000000000000000004b'
  says: 75 votes executed at the block
  for:
  - what
- id: votes-24m
  storage: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  slot: '0xb'
  at: 24000000
  is: '0x000000000000000000000000000000000000000000000000000000000000004b'
  says: 75 votes executed already at block 24,000,000
  for:
  - what
- id: votes-before
  storage: '0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782'
  slot: '0xb'
  at: 23867964
  is: '0x000000000000000000000000000000000000000000000000000000000000004a'
  says: the 75th vote ran at block 23,867,965 (2025-11-24)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eebe6f7f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An XDAO Dao (one of 712 copies; this address only): a call runs when members holding 49% of its
    non-transferable voting tokens sign it with ECDSA; two members hold half each, so either alone passes a vote,
    and a vote can move a member''s tokens to a new address. A member that takes real code stops counting: a migration
    notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. Dormant: the last vote ran at block 23,867,965 (November
    2025), shown by the executed-vote count at three blocks. whose users rests on the payout line paying the treasury
    to members by share. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSigs (Dao.sol:273-286) recovers each signer with ECDSA against balances; move (416-423) reassigns tokens by vote; no direct per-member call path exists besides signing"
  claims: "2d3fac44ac5b2446a1f67b2b8c1691d92d88a93b04fe6b2e73702e0b49f48d81"
related: []
---

## What happens

This DAO runs a call when members holding 49% of its voting tokens sign it with ECDSA; two members hold half each. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working. One permitted address acts without votes. Its last vote ran in November 2025.

## Evidence

- [_checkSigs](https://etherscan.io/address/0xeebe6f7fd87ed28748f5e4d3e339ba0f28e90782#code) recovers each signature with ECDSA and sums the signers' token balances against the quorum.

## Reviewer notes

### Mechanism

execute (Dao.sol 178-238) requires a member caller, then _checkSigs (261-289) recovers each signature over the call's hash with OpenZeppelin ECDSA, sums balanceOf of the recovered addresses and requires share*100 >= totalSupply*quorum. The tokens cannot be transferred (580-590); only move (416-423), callable by the DAO itself through a vote, reassigns them. At the block two holders hold 1e18 each of 2e18 and the quorum is 49, so either holder alone passes a vote; if both accounts took real code no vote could pass. executePermitted (144-176) lets the one permitted address act without signatures. The executed-vote count (slot 11) went 74 to 75 at block 23,867,965 (2025-11-24) and stays 75 at blocks 24,000,000 and 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 712 addresses run this code.
- Ruled out: an ERC-1271 path for members with code: _checkSigs has none (lines 261-289).
- Ruled out: a fixed gas for the recovery: it uses OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: both holders' accounts have no code at the block (nonces 128 and 111).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
