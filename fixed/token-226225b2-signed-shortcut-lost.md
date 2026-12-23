---
id: token-226225b2-signed-shortcut-lost
format: 2
title: FunnyToken permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit and signed delegation accept only ECDSA; approve and delegate stay open by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x226225b2ec73ba1aac8cafa01dfb5e416a5c9148'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x0b7f582492224fea76b91ae202c6bb56cd156406#code
  proxy_of: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9ccd89dee0a8988e8e696ec9734b3ffd20f75dab'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, after their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0x226225b2ec73ba1aac8cafa01dfb5e416a5c9148'
  fn: symbol()(string)
  args: []
  is: FNY
  says: the proxy is initialized as the FNY token
  for:
  - what
- id: supply
  call: '0x226225b2ec73ba1aac8cafa01dfb5e416a5c9148'
  fn: totalSupply()(uint256)
  args: []
  is: '500000000000000000000'
  says: the supply is 500 FNY
  for:
  - whose
- id: owner
  call: '0x226225b2ec73ba1aac8cafa01dfb5e416a5c9148'
  fn: owner()(address)
  args: []
  is: '0x9ccd89dee0a8988e8e696ec9734b3ffd20f75dab'
  says: the token's owner
  for:
  - whose
- id: owner-bal
  call: '0x226225b2ec73ba1aac8cafa01dfb5e416a5c9148'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ccd89dee0a8988e8e696ec9734b3ffd20f75dab'
  is: '500000000000000000000'
  says: the owner holds the whole supply
  for:
  - whose
- id: permit-recover
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg-recover
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 155
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - justification
  - what
- id: approve
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 133
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - evidence-1
  - what
- id: no1271s
  bytecode: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  has: 0b135d3f
  absent: true
  says: nor in its shifted form
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-226225b2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FunnyToken (FNY) proxy running the OpenZeppelin implementation 0x0b7f5824: permit and delegateBySig
    check ECDSA only (no ERC-1271); a holder whose account takes real code loses them but can still approve and
    delegate directly. The owner holds the whole supply, so whose is operator. PQ-19, INFORMATIONAL. Kept; the refuter
    agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable:62-63) and delegateBySig recover ECDSA only; approve (ERC20Upgradeable:141-143) and delegate (ERC20VotesUpgradeable:133) stay direct."
  claims: "d047afc0fb75ec197df9b163be61d5234cb8ef256726909a120345d8e6c016a5"
related: []
---

## What happens

FunnyToken (FNY) lets a holder approve a spender or delegate votes with an ECDSA signature, if the recovered address is the holder. A holder whose account takes real code loses these signed paths; approve and delegate by direct call still work, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0b7f582492224fea76b91ae202c6bb56cd156406#code) recovers the signer with ECDSA and requires it to equal the owner; the code has no ERC-1271 path.
- [approve and delegate](https://etherscan.io/address/0x0b7f582492224fea76b91ae202c6bb56cd156406#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation is the OpenZeppelin upgradeable Token (ERC20, ERC20Permit, ERC20Votes, Ownable, UUPS). permit (draft-ERC20PermitUpgradeable lines 47-66) hashes the EIP-712 Permit struct, recovers the signer with ECDSAUpgradeable.recover (ecrecover) and requires signer == owner before _approve. delegateBySig (ERC20VotesUpgradeable lines 139-156) recovers the signer and delegates its votes. Under EIP-8151 ecrecover returns nothing for an account with real code, so these calls revert for such a holder. approve (ERC20Upgradeable line 141) and delegate (ERC20VotesUpgradeable line 132) act for msg.sender and stay open. At the block the proxy is initialized as FunnyToken (FNY), its supply is 500 FNY, and the owner, an account without code, holds all of it. The owner can upgrade through upgradeTo (onlyOwner in _authorizeUpgrade).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor its shifted form 0b135d3f appears in the implementation's code.
- Ruled out: an unused implementation: this address is the proxy, initialized (name FunnyToken, supply 500 FNY); the implementation 0x0b7f5824 is not used alone.
- Ruled out: something that breaks with nobody migrating: recovery goes through the precompile with all gas forwarded by Solidity's ecrecover, no fixed gas amount; no signature held by another party is checked later.
- Ruled out: a rated issue: the same acts stay open by direct call, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
