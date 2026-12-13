---
id: usdo-8238884e-signed-shortcut-lost
format: 2
title: USDO holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8238884ec9668ef77b90c6dff4d1a9f4f4823bfe'
  name: USDO
  project: openeden
  code: verified
  code_url: https://etherscan.io/address/0x87e3ba929c71c0e28fc1c817d107a888a59c523e#code
  proxy_of: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x8238884ec9668ef77b90c6dff4d1a9f4f4823bfe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000087e3ba929c71c0e28fc1c817d107a888a59c523e'
  says: the proxy runs the USDO implementation
  for:
  - what
- id: no-1271
  bytecode: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  file: contracts/tokens/USDO.sol
  line: 742
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  file: contracts/tokens/USDO.sol
  lines:
  - 744
  - 748
  has: if (signer != owner) {
  says: the recovered signer must equal the named holder before the allowance is set
  for:
  - evidence-1
- id: approve-body
  source: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  file: contracts/tokens/USDO.sol
  lines:
  - 562
  - 568
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x8238884ec9668ef77b90c6dff4d1a9f4f4823bfe'
  fn: totalSupply()(uint256)
  is: '12573057191312474144896206'
  says: 'the token has holders'' supply at this address: it is in use here'
  for:
  - what
  - whose
- id: symbol
  call: '0x8238884ec9668ef77b90c6dff4d1a9f4f4823bfe'
  fn: name()(string)
  is: OpenEden Open Dollar
  says: the token at this address is OpenEden Open Dollar
  for:
  - what
- id: unpaused
  call: '0x8238884ec9668ef77b90c6dff4d1a9f4f4823bfe'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: team
  source: '0x87e3ba929c71c0e28fc1c817d107a888a59c523e'
  file: contracts/tokens/USDO.sol
  line: 19
  has: '@title OpenEden Protocol USDO Token Contract'
  says: the verified source names OpenEden as the token's team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-8238884e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenEden USDO proxy (verified implementation): permit recovers with ECDSA and requires the holder,
    no ERC-1271 selectors, no fixed gas; direct approve needs no signature. In use (about 12.57M USDO), not paused.
    Re-rated LOW to INFORMATIONAL, PQ-19; project openeden from the source title. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: USDO permit ECDSA against holder, no 1271 selectors; approve direct; not paused"
  claims: "fe036ca20f0d970c4abe558422759ca51d7be6f842857a2560cde7a7173afc6e"
related: []
---

## What happens

OpenEden's USDO token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x87e3ba929c71c0e28fc1c817d107a888a59c523e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x87e3ba929c71c0e28fc1c817d107a888a59c523e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (USDO.sol, lines 727-749) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (line 742, which calls ecrecover) and reverts unless it equals the named owner (line 744) before setting the allowance. approve (lines 562-568) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the implementation's code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers. The proxy runs this implementation (EIP-1967 slot) and is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 727-749).
- Ruled out: another signed function: permit is the only function in USDO.sol that recovers a signature.
- Ruled out: an unused address: totalSupply() at this proxy is 12,573,057.19 USDO at the block, and paused() is false.
- Ruled out: a break with nobody migrating: ECDSAUpgradeable calls ecrecover with all gas forwarded by the compiler; no fixed gas amount is in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
