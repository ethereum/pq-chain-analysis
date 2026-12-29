---
id: cryptocyte-9d106215-signed-shortcut-lost
format: 2
title: CryptoCyte holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for a holder whose account takes real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  name: CryptoCyte
  code: verified
  code_url: https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code
  proxy_of: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  lines:
  - 4747
  - 4748
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  lines:
  - 698
  - 700
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: totalSupply()(uint256)
  args: []
  is: 736873000000
  says: tokens are in supply at this proxy
  for:
  - what
- id: not-paused
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: paused()(bool)
  args: []
  is: false
  says: transfers at this proxy are not paused
  for:
  - what
- id: proxy-impl
  storage: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  says: this proxy runs the CryptoCyte code whose transfer gate the source checks show
  for:
  - evidence-2
  - what
- id: impl-unused
  ref: https://github.com/ethereum/pq-chain-analysis/blob/e13c0e712e7b282b858fc88857f0820f9adae34c/implementation-removals/README.md#L52
  says: 'the search of storage and calls over all blocks: only this proxy runs the implementation; its one direct call set it up'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-95"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner (permit-ecdsa); approve direct (approve-direct); the proxy runs 0x7ff43e65 (proxy-impl); supply and pause read"
  claims: "22a548237b45ad54fb469ae9c6bc4382011125d4f3121fa7cdd615a74c557ea7"
related: []
---

## What happens

This CryptoCyte token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; a direct approve call keeps working. Tokens are in supply here and transfers are not paused.

## Evidence

- [permit](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy whose implementation is CryptoCyte 0x7ff43e65 (OpenZeppelin v5 upgradeable ERC-20 with permit, UUPS). permit (lines 4730-4753) recovers the signer with ECDSA.recover and requires it to equal owner, then approves; approve (line 698) sets the caller's own allowance with no signature. Under EIP-8151 a holder whose account has real code no longer recovers, so permit stops for it; an EIP-7702 delegation still recovers. _update (lines 5850-5870) refuses a sender (line 5861) or recipient (line 5866) whose account has any code (line 5876, a delegation included) unless it is on the contract whitelist, which only DEFAULT_ADMIN_ROLE fills (line 5807) and only for an address that already has code (line 5809). So a holder that moves to code cannot transfer, or be sent tokens, until the admin whitelists it. initialize (line 5678) grants every role to initialOwner; at the block the implementation's initial owner 0x06cd2a24 does not hold the admin role at this proxy, and . A separate root issue, filed on its own row: _update (lines 5860-5876) refuses transfers from or to any account with code unless the admin role whitelists it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4730-4753).
- Ruled out: the guardian freeze and unfreeze functions (lines 5718-5738) use no signature; they only lock balances.
- Ruled out: not-affected as an unused address: the proxy runs this code and tokens are in supply at the block (supply check).
- Ruled out: the implementation 0x7ff43e65, which nobody uses on its own; this card covers the proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: the note on the implementation is corrected, because its own card is removed: its address is not used on its own (#6053).
