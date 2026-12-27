---
id: hatoken-188f7073-signed-shortcut-lost
format: 2
title: Milady Maker token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses the signed approval; approve by a direct call
  stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x188f7073e4b956d7bb475a9e3bab49bc82aa6876'
  name: HaToken
  code: verified
  code_url: https://etherscan.io/address/0x188f7073e4b956d7bb475a9e3bab49bc82aa6876#code
  copies: 9
  family: 5a122b743ec840f6bea05e523a32028d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x188f7073e4b956d7bb475a9e3bab49bc82aa6876'
  file: src/token/HaToken.sol
  line: 218
  has: ERC20.permit(owner, spender, value, deadline, v, r, s);
  says: HaToken.permit forwards to Solady's ERC20 permit
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0x188f7073e4b956d7bb475a9e3bab49bc82aa6876'
  file: lib/solady/src/tokens/ERC20.sol
  line: 444
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x188f7073e4b956d7bb475a9e3bab49bc82aa6876'
  file: lib/solady/src/tokens/ERC20.sol
  line: 450
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x188f7073e4b956d7bb475a9e3bab49bc82aa6876'
  file: src/token/HaToken.sol
  lines:
  - 192
  - 196
  has: return ERC20.approve(spender, amount);
  says: approve lets the holder set the same allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: launched
  call: '0x188f7073e4b956d7bb475a9e3bab49bc82aa6876'
  fn: pool()(address)
  is: '0x000000000004444c5dc75cB358380D2e3dE08A90'
  says: 'the token is launched: its pool is set to the Uniswap V4 PoolManager'
  for:
  - what
- id: clone
  bytecode: '0x188f7073e4b956d7bb475a9e3bab49bc82aa6876'
  has: 735f544c2685ae4c3b769a7502d06bcd776736796a5af4
  says: the code is a minimal clone that delegate-calls the fixed implementation 0x5f544c26…
  for:
  - upgradeable
- id: clone-size
  code: '0x188f7073e4b956d7bb475a9e3bab49bc82aa6876'
  is: contract
  bytes: 44
  says: the code is the 44-byte clone and nothing else, so the implementation cannot be changed
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-188f7073, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Milady Maker HaToken, a minimal clone: permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL.
    The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the ecrecover result with the holder and has no other path; approve stays open; a clone of fixed code, launched: PQ-19, INFORMATIONAL."
  claims: "f69007946e9c8b7e72909e778a0358e783f1a65cd9e8cd7769ea2e3e02eb81bd"
related: []
---

## What happens

This launched token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve itself. Permit compares the recovered address with the holder, so a holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x188f7073e4b956d7bb475a9e3bab49bc82aa6876#code) recovers the signer with ecrecover and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0x188f7073e4b956d7bb475a9e3bab49bc82aa6876#code) sets the same allowance for the caller without any signature.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegates every call to the HaToken implementation 0x5f544c26…; the implementation address is part of the clone's code, so nothing can change it. HaToken.permit (lines 209-218) forwards to Solady ERC20.permit, which builds the EIP-2612 digest, calls the ecrecover precompile with all gas (line 444) and reverts with InvalidPermit unless the returned address equals owner (line 450); it then sets the allowance. HaToken.approve (lines 192-196) forwards to Solady ERC20.approve, which sets the caller's allowance with no signature. At the block the token is initialized and launched: name Milady Maker, total supply 10,000 tokens, pool set to the Uniswap V4 PoolManager.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: Solady ERC20.permit has none, it only compares the ecrecover result with owner (line 450).
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 444), so nothing breaks with nobody migrating.
- Ruled out: a signature another party relies on later: permit sets the allowance at once and the holder can already change it with approve, so this is a notice, not a rated finding.
- Ruled out: the amended text: a holder sending permit itself, or a spender that loses by its failure, can have the holder's wallet vouch first in the same transaction, so no unfixed reason applies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
