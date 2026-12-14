---
id: jberc20-099b2cff-signed-shortcut-lost
format: 2
title: GARDEN holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x099b2cff93432d13981897bc48cc412e949a1aa5'
  name: JBERC20
  code: verified
  code_url: https://etherscan.io/address/0x920f1c48f04430d4c68a1be1fa853f3828c7256a#code
  proxy_of: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  copies: 72
  family: 45fa8e7f7f3b68d00c9d57c41f7e72b5
  upgradeable: 'no'
  admin: '0xa59e9f424901fb9dbd8913a9a32a081f9425bf36'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: recover-permit
  source: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
  - whose
- id: recover-deleg
  source: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deleg-signer
  source: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's own votes
  for:
  - evidence-2
  - what
  - whose
- id: delegate-body
  source: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines:
  - 135
  - 137
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 127
  has: function approve(address spender, uint256 value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x920f1c48f04430d4c68a1be1fa853f3828c7256a'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x099b2cff93432d13981897bc48cc412e949a1aa5'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at this address at the block
  for:
  - what
- id: symbol
  call: '0x099b2cff93432d13981897bc48cc412e949a1aa5'
  fn: symbol()(string)
  is: ⚘GARDEN
  says: the token's symbol is GARDEN
  for:
  - what
- id: token-of
  call: '0xa59e9f424901fb9dbd8913a9a32a081f9425bf36'
  fn: tokenOf(uint256)(address)
  args:
  - 31
  is: '0x099b2cff93432d13981897bc48cc412e949a1aa5'
  says: the owner contract names this address the token of project 31
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-099b2cff, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: JBERC20 clone (GARDEN, owned by the JBTokens contract): permit and delegateBySig accept only the
    holder''s ECDSA signature, no ERC-1271; approve and delegate act for the caller directly. PQ-19, INFORMATIONAL.
    Supply is 0 at the block; the owner contract can mint. Kept as the author wrote it; the refuter agreed on every
    part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:61-62 and Votes.sol:154-161 recover with ECDSA only (no 1626ba7e or 0b135d3f); approve (ERC20.sol:127) and delegate (Votes.sol:135-137) stay; supply 0 on node"
  claims: "e4ba9fb60d4564db773298f1612b5ffb1f70f1f059bfcccd94dd742fefa612ca"
related: []
---

## What happens

This token lets a holder approve a spender or delegate votes by ECDSA signature (permit, delegateBySig) or by a direct call (approve, delegate). A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. No tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x920f1c48f04430d4c68a1be1fa853f3828c7256a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x920f1c48f04430d4c68a1be1fa853f3828c7256a#code) delegates the recovered signer's votes; delegate and approve act for the caller without a signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of JBERC20 (0x920f1c48...), initialized with name and symbol GARDEN and owned by 0xa59e9f42..., whose tokenOf(31) returns this address. permit (ERC20Permit.sol, lines 44-67) recovers the signer with ECDSA.recover on line 61 and requires it to equal owner (line 62) before setting the allowance. delegateBySig (Votes.sol, lines 143-162) recovers the signer on line 154 and delegates that signer's votes (line 161). ECDSA.tryRecover calls ecrecover (ECDSA.sol, line 148). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. approve (ERC20.sol, line 127) and delegate (Votes.sol, lines 135-138) act for msg.sender with no signature, so the holder keeps both acts. totalSupply() is 0 at the block; the owner contract can mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 72 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 1626ba7e nor its shifted form 0b135d3f is in the implementation's code, and the permit and delegateBySig sources have no code-size branch.
- Ruled out: a rated issue: no fixed gas is given to the precompile (ECDSA.sol uses the ecrecover builtin, line 148), and nobody else holds a signature that the contract checks later.
- Ruled out: an unused address: the clone is initialized (symbol GARDEN, owner set), and its owner's tokenOf(31) names it; its supply is 0 at the block, which the card states.
- Ruled out: other copies of this code (72 addresses in the family): each has its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
