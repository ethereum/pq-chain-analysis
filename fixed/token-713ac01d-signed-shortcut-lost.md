---
id: token-713ac01d-signed-shortcut-lost
format: 2
title: USUD holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; a direct approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x713ac01d6121c2a3141879fe2e041f8dd3e04a83'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x713ac01d6121c2a3141879fe2e041f8dd3e04a83#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x713ac01d6121c2a3141879fe2e041f8dd3e04a83'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and requires it to be the owner before setting the owner's allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x713ac01d6121c2a3141879fe2e041f8dd3e04a83'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x713ac01d6121c2a3141879fe2e041f8dd3e04a83'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x713ac01d6121c2a3141879fe2e041f8dd3e04a83'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x713ac01d6121c2a3141879fe2e041f8dd3e04a83'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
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
- who: r-713ac01d, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USUD: permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only with no other path; approve needs no signature, so only the signed approval is lost: PQ-19, INFORMATIONAL."
  claims: "6c6a17184c055ba5d0ff55d6345a1e92dc0f68004a2e46fa0ff3513e2c23a69a"
related: []
---

## What happens

The USUD token lets a holder approve a spender with an ECDSA-signed permit, and the recovered signer must be the holder. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x713ac01d6121c2a3141879fe2e041f8dd3e04a83#code) recovers the signer with ECDSA and requires it to equal the owner before setting the allowance.
- [approve](https://etherscan.io/address/0x713ac01d6121c2a3141879fe2e041f8dd3e04a83#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Token (src/Token.sol) is an OpenZeppelin ERC20Permit with AccessControl. permit (ERC20Permit.sol lines 49-68) builds the EIP-712 hash, recovers the signer with ECDSA.recover, which calls ecrecover (ECDSA.sol line 139), requires signer == owner and calls _approve. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts with an invalid signature. approve (ERC20.sol lines 136-140) sets the caller's allowance without a signature, so the same act stays open. Under the amended text the holder's wallet can vouch for the signature in the transaction that uses it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 49-68).
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and upgradeTo(address) is absent from the code.
- Ruled out: something that breaks with nobody migrating: permit forwards all gas to ecrecover, with no fixed gas amount; no other function recovers a signature.
- Ruled out: a signature another party holds and relies on later: a permit is used once, and the holder can change the allowance directly at any time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
