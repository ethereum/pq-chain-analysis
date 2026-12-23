---
id: fractionai-70ae9c0c-signed-shortcut-lost
format: 2
title: Fraction AI token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70ae9c0c5dcce2bcc72864f507fece6d1cd3c9dd'
  name: FractionAI
  code: verified
  code_url: https://etherscan.io/address/0xf32878d63ea514cbddf916fc7d9737dd5aea5b27#code
  proxy_of: '0xf32878d63ea514cbddf916fc7d9737dd5aea5b27'
  copies: 2
  family: 254e29b855ce9348be4360310b89f217
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their accounts take real code, and to call approve directly
  instead.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf32878d63ea514cbddf916fc7d9737dd5aea5b27'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf32878d63ea514cbddf916fc7d9737dd5aea5b27'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0x70ae9c0c5dcce2bcc72864f507fece6d1cd3c9dd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf32878d63ea514cbddf916fc7d9737dd5aea5b27'
  says: the proxy runs the FractionAI implementation
  for:
  - what
- id: name
  call: '0x70ae9c0c5dcce2bcc72864f507fece6d1cd3c9dd'
  fn: name()(string)
  is: Fraction AI
  says: the token at this address is named Fraction AI
  for:
  - what
- id: supply
  call: '0x70ae9c0c5dcce2bcc72864f507fece6d1cd3c9dd'
  fn: totalSupply()(uint256)
  is: '7000000001000000000000000000'
  says: the token is initialized and has holders' supply
  for:
  - notes
- id: unpaused
  call: '0x70ae9c0c5dcce2bcc72864f507fece6d1cd3c9dd'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: init
  storage: '0x70ae9c0c5dcce2bcc72864f507fece6d1cd3c9dd'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy has been initialized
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
- who: r-70ae9c0c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Fraction AI (FRAC) proxy, OpenZeppelin ERC20PermitUpgradeable permit ECDSA-only,
    approve open; supply 7e9, not paused. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fractionai-70ae9c0c-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "e97f2b8333b43288589caa97388c5d5743c2a093fb0ac1e4178355676b9cc83f"
related: []
---

## What happens

The Fraction AI token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xf32878d63ea514cbddf916fc7d9737dd5aea5b27#code) recovers the signer with ECDSA and requires it to equal the owner; approve needs no signature.

## Reviewer notes

### Mechanism

The proxy delegates to FractionAI (EIP-1967 slot). permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (ecrecover) and reverts unless the recovered address equals owner, then calls _approve. approve (ERC20Upgradeable.sol, lines 143-147) sets the same allowance for msg.sender with no signature. Neither path is gated by the pause flag (only _update is whenNotPaused); paused() is false at the block anyway. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; it can still call approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (lines 47-70), so none exists.
- Ruled out: unused implementation: the proxy is initialized (Initializable slot 1), names itself Fraction AI and has a supply of 7,000,000,001 tokens at the block.
- Ruled out: a pause closing the path: paused() is false at the block, and permit and approve do not check it.
- Ruled out: a rated issue: permit forwards all gas to the recovery, and no other party holds a permit it relies on later; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
