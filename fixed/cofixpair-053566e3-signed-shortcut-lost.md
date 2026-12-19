---
id: cofixpair-053566e3-signed-shortcut-lost
format: 2
title: CoFiX pool token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x053566e3ce929a85c85b2a3417514cd49687bafb'
  name: CoFiXPair
  code: verified
  code_url: https://etherscan.io/address/0x053566e3ce929a85c85b2a3417514cd49687bafb#code
  copies: 3
  family: 1fb3368686c55e8ff25dd57f6c40881d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x053566e3ce929a85c85b2a3417514cd49687bafb'
  file: CoFiXPair.sol
  lines:
  - 462
  - 463
  has: recoveredAddress == owner
  says: permit recovers the signer with ecrecover and requires it to equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x053566e3ce929a85c85b2a3417514cd49687bafb'
  file: CoFiXPair.sol
  line: 435
  has: function approve(address spender, uint value) external override returns (bool)
  says: approve sets an allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x053566e3ce929a85c85b2a3417514cd49687bafb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: supply-zero
  call: '0x053566e3ce929a85c85b2a3417514cd49687bafb'
  fn: totalSupply()(uint256)
  is: 0
  says: no liquidity tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-053566e3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Read the card, checks and refuter''s attempts: permit (CoFiXERC20 453-465) accepts only ECDSA by
    owner, approve stays open; dormant pool (supply 0) stated; migration notice as filed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecover requires recovered==owner (CoFiXPair.sol:462-463); direct approve at 435; no ERC-1271; checks ok"
  claims: "6172959c909dd1f61dce1427813a6bb5db3b616e68bbac2e8bf9446f2226f90e"
related: []
---

## What happens

This CoFiX pool's liquidity token has an EIP-2612 style permit that accepts only an ECDSA signature from the named owner. A holder whose account takes real code cannot approve by signature; a direct approve and an EIP-7702 delegation keep working. At the block the pool has no liquidity tokens.

## Evidence

- [permit](https://etherscan.io/address/0x053566e3ce929a85c85b2a3417514cd49687bafb#code) recovers the signer with ecrecover and requires it to equal the named owner.
- [approve](https://etherscan.io/address/0x053566e3ce929a85c85b2a3417514cd49687bafb#code) sets an allowance for the caller with no signature.

## Reviewer notes

### Mechanism

CoFiXERC20.permit (lines 453-465) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to the owner argument, then sets the allowance. It never asks the owner's account through ERC-1271. approve (line 435) sets the caller's own allowance, so a holder keeps the act by a direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime code holds neither isValidSignature selector.
- Ruled out: a rated issue: the permit is the only recovery in the code and passes no fixed gas amount; there is no other signed path.
- Ruled out: owner or admin functions: the contract says it has no owner or governance, and the factory only calls initialize.
- Ruled out: in use: the pool has zero supply and no reserves at the block, so no holder has a permit to lose yet; the card states the dormancy. Other copies of the code (the family has two more addresses) are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
