---
id: contract-ff68a48e-rotate-signer-before-migrating
format: 2
title: Bot treasury's signed swaps stop if its verifier key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier moves to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  code: bytecode
  code_url: https://etherscan.io/address/0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
value:
  usd: 28146
  basis: held
activity: {}
impact: liveness
action: From owner 0x3bf77324, set a new verifier before moving 0xf606400a to real code.
evidence_level: bytecode
checks:
- id: balance
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  is: 28184773637405256030194
  says: the contract holds about 28,184.8 USD1
  for:
  - what
- id: no-erc1271
  bytecode: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector exists in the runtime code
  for:
  - evidence-1
  - what
- id: owner-call
  call: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  fn: owner()(address)
  is: '0x3bf77324EC75C24107077D90275DDaa14eFc866f'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  min: 1
  says: the owner is a live EOA (nonce 76 at the block), not dead or unset
  for:
  - action
  - what
- id: setverifier-sel
  selector: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  fn: setVerifier(address)
  says: the code has an owner-only setter for the verifier address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verifier-call
  call: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  fn: verifier()(address)
  is: '0xf606400aE814677c9685BE3D60bBA070374C8cEC'
  says: the current verifier key is this EOA
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bot treasury''s signed swaps stop if its verifier key takes real code. This contract swaps its
    USD1 on Uniswap only on parameters signed with ECDSA by its verifier key, 0xf606400a…, and has no ERC-1271 path.
    If that key''s account takes real code, signed swaps revert until the owner, a live account, sets a new verifier.
    From owner 0x3bf77324, set a new verifier before moving 0xf606400a to real code. INFORMATIONAL PQ-17 (candidate),
    re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This contract swaps its USD1 on Uniswap only on parameters signed with ECDSA by its verifier key, 0xf606400a…, and has no ERC-1271 path. If that key's account takes real code, signed swaps revert until the owner, a live account, sets a new verifier.

## Evidence

- [The contract](https://etherscan.io/address/0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7#code) has a verifier setter and no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified, non-proxy contract. The signed-swap functions recover the signer with ecrecover and require it to equal verifier() (0xf606400a, an account without code). The owner (0x3bf77324, live, nonce 76) can set a new verifier and can disable signed swaps with setSwapEnabled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: no isValidSignature selector.
- Ruled out: a dead owner: the owner has sent 76 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
