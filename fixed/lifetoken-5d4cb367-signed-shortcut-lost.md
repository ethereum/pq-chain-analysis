---
id: lifetoken-5d4cb367-signed-shortcut-lost
format: 2
title: ManageLife token holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and delegations stop for a holder that moves to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  name: LifeToken
  code: verified
  code_url: https://etherscan.io/address/0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and delegate by direct call, not by signature, once a holder's account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: delegatebysig
  source: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the ECDSA-recovered signer
  for:
  - justification
  - what
- id: approve
  source: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sym
  call: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  fn: symbol()(string)
  is: MLIFE
  says: the token's symbol is MLIFE
  for:
  - what
- id: supply
  call: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000000000'
  says: 5 billion tokens are minted and held by holders
  for:
  - whose
- id: no1271
  selector: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token has no ERC-1271 path
  for:
  - what
- id: noowner
  selector: '0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933'
  fn: owner()
  absent: true
  says: the token has no owner function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5d4cb367, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit and delegateBySig are ECDSA-only, and approve and delegate stay open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only; approve and delegate do both acts by a direct call: PQ-19, INFORMATIONAL."
  claims: "22eed9d6e9dfba41cb9ebd80c82650f17131de409477022c72ff91dce67fff73"
related: []
---

## What happens

The MLIFE token lets holders approve spenders and delegate votes by an ECDSA signature, or by a direct call. A holder whose account takes real code can no longer use the signed permit or delegation; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve and delegate](https://etherscan.io/address/0x5d4cb367eacdfeb9b42f86cd6f98f5a7c43bf933#code) act for the caller directly, with no signature.

## Reviewer notes

### Mechanism

LifeToken inherits OpenZeppelin 4.9 ERC20Permit and ERC20Votes. permit (ERC20Permit.sol, lines 64-65) recovers the signer of the EIP-712 permit with ECDSA.recover and requires it to equal owner, then approves. delegateBySig (ERC20Votes.sol, lines 176-183) recovers the signer and delegates its votes. Under EIP-8151 the recovery returns nothing for an account with real code, so both fail for such a holder. approve (ERC20.sol, lines 136-139) and delegate (ERC20Votes.sol, lines 160-161) do the same acts for msg.sender with no signature, so nothing is locked. The whole supply of 5 billion MLIFE is minted; the code has no owner function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature selector (0x1626ba7e), and permit compares only the recovered address.
- Ruled out: a rated issue: the recovery goes through ECDSA.recover with all gas forwarded, and no signature that another party already holds is checked later.
- Ruled out: an upgrade or admin path: the code has no owner() selector; the tool read no proxy slot.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
