---
id: whitelistsendassetsgate-14607843-signed-shortcut-lost
format: 2
title: Whitelister signatures stop counting once a whitelister has real code
status: candidate
severity: INFORMATIONAL
justification: A whitelister with real code loses only the signed shortcut; the direct whitelisting call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1460784324f78c293f6f4668a9ba047a5925e264'
  name: WhitelistSendAssetsGate
  code: verified
  code_url: https://etherscan.io/address/0x1460784324f78c293f6f4668a9ba047a5925e264#code
  copies: 5
  family: 9090393fe21c8ed5ea395e599e43974c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: Have any whitelister whose account takes real code call setIsWhitelisted directly instead of signing.
evidence_level: source
checks:
- id: ecrec
  source: '0x1460784324f78c293f6f4668a9ba047a5925e264'
  file: lib/vault-v2/src/periphery/gates/WhitelistSendAssetsGate.sol
  line: 98
  has: address recovered = ecrecover(digest, v, r, s);
  says: setIsWhitelistedWithSig recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x1460784324f78c293f6f4668a9ba047a5925e264'
  file: lib/vault-v2/src/periphery/gates/WhitelistSendAssetsGate.sol
  line: 99
  has: recovered == whitelister && isWhitelister[recovered]
  says: the recovered address must be the named whitelister and be listed as a whitelister
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x1460784324f78c293f6f4668a9ba047a5925e264'
  file: lib/vault-v2/src/periphery/gates/WhitelistSendAssetsGate.sol
  lines:
  - 63
  - 66
  has: require(isWhitelister[msg.sender], NotWhitelister());
  says: setIsWhitelisted lets a whitelister set the same flag by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x1460784324f78c293f6f4668a9ba047a5925e264'
  file: lib/vault-v2/src/periphery/gates/WhitelistSendAssetsGate.sol
  lines:
  - 57
  - 60
  has: isWhitelister[account] = newIsWhitelister;
  says: the role setter adds and removes whitelisters
  for:
  - notes
- id: rs
  call: '0x1460784324f78c293f6f4668a9ba047a5925e264'
  fn: roleSetter()(address)
  args: []
  is: '0xc007eb51e3d3285d192f43a35a7a5dacc35a8d99'
  says: the role setter at the block
  for:
  - notes
- id: rscode
  code: '0xc007eb51e3d3285d192f43a35a7a5dacc35a8d99'
  is: empty
  says: the role setter has no code
  for:
  - notes
- id: rsnonce
  nonce: '0xc007eb51e3d3285d192f43a35a7a5dacc35a8d99'
  min: 74
  says: the role setter has sent transactions and is live
  for:
  - notes
- id: tx
  tx: '0xcefc3e6e0be2c4cfc0c71e48afb61a806235c0373fae4d92c710421ddb77b653'
  to: '0x1460784324f78c293f6f4668a9ba047a5925e264'
  ok: true
  says: the role setter's setIsWhitelister call for 0x31bbd7a2... succeeded
  for:
  - evidence-3
- id: wl
  call: '0x1460784324f78c293f6f4668a9ba047a5925e264'
  fn: isWhitelister(address)(bool)
  args:
  - '0x31bbd7a242a38372de92ca304fe29c12c90a382c'
  is: true
  says: 0x31bbd7a2... is a whitelister at the block
  for:
  - evidence-3
- id: wlcode
  code: '0x31bbd7a242a38372de92ca304fe29c12c90a382c'
  is: contract
  says: that whitelister's account has real code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14607843, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WhitelistSendAssetsGate (verified, Morpho vault-v2 code): setIsWhitelistedWithSig checks with ecrecover
    only; the same whitelister sets the same flag by direct setIsWhitelisted. The live role setter can add whitelisters,
    so the path is dormant, not closed. Moved from rotate-signer-before-migrating (PQ-17, LOW) to signed-shortcut-lost
    (PQ-19), INFORMATIONAL, candidate (which accounts are whitelisters needs a log scan). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setIsWhitelistedWithSig requires ecrecover == named whitelister with no ERC-1271 branch (lines 98-99); setIsWhitelisted (63-67) does the same act by direct call; tx is roleSetter's setIsWhitelister"
  claims: "c97fabab11d68aa7cd4c8c4a330e16336b224dad44987a266a4b8e42d52e41a5"
related: []
---

## What happens

This gate lets a whitelister add accounts to its deposit whitelist by a direct call or by an ECDSA signature that anyone can submit. A whitelister whose account takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation keeps working.

## Evidence

- [setIsWhitelistedWithSig](https://etherscan.io/address/0x1460784324f78c293f6f4668a9ba047a5925e264#code) recovers the signer with ecrecover and requires it to be the named whitelister.
- [setIsWhitelisted](https://etherscan.io/address/0x1460784324f78c293f6f4668a9ba047a5925e264#code) lets a whitelister set the same flag by a direct call.
- [This transaction](https://etherscan.io/tx/0xcefc3e6e0be2c4cfc0c71e48afb61a806235c0373fae4d92c710421ddb77b653) made a whitelister of an account that has real code.

## Reviewer notes

### Mechanism

setIsWhitelistedWithSig (lines 77-102) builds an EIP-712 digest over whitelister, account, flag, a per-pair nonce and a deadline, recovers it with the ecrecover precompile (line 98) and requires the result to be non-zero, equal to the named whitelister and listed in isWhitelister (line 99); it then sets isWhitelisted[account]. There is no ERC-1271 branch. setIsWhitelisted (lines 63-67) sets the same flag when msg.sender is a whitelister, so a whitelister with real code keeps the act by calling it. The whitelister list is kept by roleSetter through setIsWhitelister (lines 57-61); roleSetter is an account without code at the block with nonce 74, so it is live and can add whitelisters that sign. The one whitelister seen (added in tx 0xcefc3e6e..., by roleSetter) is an account with real code (a proxy), so it can only use the direct call today.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: PQ-17 (rotate the signer): the act stays open by a direct call (setIsWhitelisted, lines 63-67), so 'Choosing between patterns' step 3 picks the signed-shortcut pattern.
- Ruled out: an ERC-1271 path for whitelisters with code: setIsWhitelistedWithSig has none (lines 98-99).
- Ruled out: path closed for good: roleSetter is a live account without code and setIsWhitelister (lines 57-61) can add whitelisters that sign, so the signed path can be used again.
- Ruled out: a fault that breaks with nobody migrating: the recovery is a plain ecrecover with all gas forwarded; no replay is listed for this code.

### Questions

- Which accounts are whitelisters at block 26,438,999 (SetIsWhitelister logs of this address)? The one seen, 0x31bbd7a242a38372de92ca304fe29c12c90a382c, has real code; if no whitelister without code exists, the card should say the signed path is dormant until roleSetter adds one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
