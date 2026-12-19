---
id: governancetoken-ae3b0fb2-signed-shortcut-lost
format: 2
title: Signed vote delegation stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation is lost when a holder moves to real code; a direct delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  name: GovernanceToken
  code: verified
  code_url: https://etherscan.io/address/0xae3b0fb22cffd8929a3a0bab446f596ea78849bb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes by calling delegate from the holder's own account before or after moving it to real code.
evidence_level: source
checks:
- id: sig
  source: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 142
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: sig-delegate
  source: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 149
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
- id: direct
  source: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 127
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-call
  call: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000003'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a direct delegate call from an account succeeds at the block
  for:
  - action
  - justification
  - what
- id: nontransfer
  source: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  file: contracts/alloyx/governance/GovernanceToken.sol
  line: 26
  has: revert("token is not transferable");
  says: _transfer always reverts, so the token cannot be transferred
  for:
  - what
- id: transfer-reverts
  call: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: token is not transferable
  says: transferFrom reverts at the block
  for:
  - what
- id: supply
  call: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ae3b0fb2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "9c031293347a85a5cce9935eb9add06a03b8f71e829233094e07e2d096d6433a"
related: []
---

## What happens

This non-transferable voting token lets a holder delegate its votes by an ECDSA signature or by a direct call. A holder whose account takes real code loses the signed path only; an EIP-7702 delegation keeps working. No tokens exist at this block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xae3b0fb22cffd8929a3a0bab446f596ea78849bb#code) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (ERC20Votes.sol, lines 133-150) checks the expiry, recovers the signer with ECDSA.recover, consumes its nonce and calls _delegate(signer, delegatee). The only guards are the caller-chosen expiry and the signer's nonce; there is no pause or role check. delegate (line 126-128) calls _delegate(msg.sender, delegatee), so an account with real code can delegate by calling it. permit (draft-ERC20Permit.sol, lines 49-68) also recovers the owner with ECDSA, but it only sets an allowance, which approve also sets, and transferFrom always reverts because _transfer is overridden to revert (GovernanceToken.sol, line 26). totalSupply is 0 at the block; mint and burn are restricted to holders of DEFAULT_ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig and permit call ECDSA.recover only (ERC20Votes.sol line 142, draft-ERC20Permit.sol line 64).
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the code cannot change.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover with all remaining gas.
- Ruled out: permit as a separate loss: allowances cannot be spent because every transfer reverts (transfer and transferFrom calls revert with 'token is not transferable').

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
