---
id: jarvistokenimplementation-bd8fdda0-signed-shortcut-lost
format: 2
title: JARVIS holders whose accounts take real code lose permit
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
  address: '0xbd8fdda057de7e0162b7a386bec253844b5e07a5'
  name: JarvisTokenImplementation
  code: verified
  code_url: https://etherscan.io/address/0x3b05b902fe763ad87aa755fab70f86c76bf331f4#code
  proxy_of: '0x3b05b902fe763ad87aa755fab70f86c76bf331f4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xeb04e2b446cde583f900daff3dd9917fcf6f0586'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xbd8fdda057de7e0162b7a386bec253844b5e07a5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003b05b902fe763ad87aa755fab70f86c76bf331f4'
  says: the proxy runs the code of 0x3b05b902fe763ad87aa755fab70f86c76bf331f4
  for:
  - what
- id: supply
  call: '0xbd8fdda057de7e0162b7a386bec253844b5e07a5'
  fn: totalSupply()(uint256)
  is: 42000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-fn
  selector: '0x3b05b902fe763ad87aa755fab70f86c76bf331f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3b05b902fe763ad87aa755fab70f86c76bf331f4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3b05b902fe763ad87aa755fab70f86c76bf331f4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3b05b902fe763ad87aa755fab70f86c76bf331f4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: ECDSAUpgradeable.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply-early
  call: '0xbd8fdda057de7e0162b7a386bec253844b5e07a5'
  fn: totalSupply()(uint256)
  at: 20000000
  is: 42000000000000000000000000
  says: supply was the same at block 20,000,000 as at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bd8fdda0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state: the card does not say the token looks idle (supply 4.2e25 unchanged since block 20,000,000,
    activity not established); it should say so, backed by supply-early (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter objected that the card did not say the token looks idle (supply unchanged since block
    20,000,000): the sentence and its check were added.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSAUpgradeable.recover and requires signer==owner (draft-ERC20PermitUpgradeable.sol:71-72); approve (ERC20Upgradeable.sol:141) is direct; no 1271, no pause; supply live."
  claims: "5a188b2c4d65d92f111f40aabc60674c6d0e74c09670379b4d2c985f1cb03f4a"
related: []
---

## What happens

The JARVIS token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The supply is unchanged since block 20,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x3b05b902fe763ad87aa755fab70f86c76bf331f4#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x3b05b902fe763ad87aa755fab70f86c76bf331f4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This is the live proxy of the JARVIS token; its EIP-1967 implementation slot names 0x3b05b902...f4, the implementation of the earlier row (a bare implementation with zero supply). permit (draft-ERC20PermitUpgradeable.sol, OpenZeppelin 4.8 upgradeable) recovers the signer with ECDSAUpgradeable.recover at line 71 and requires it to equal the owner at line 72; approve (ERC20Upgradeable.sol line 141) sets the caller's allowance. Under EIP-8151 recovery returns nothing for an account with real code, so permit reverts for it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (lines 71-72) and the implementation holds no 0x1626ba7e selector.
- Ruled out: an unused address: totalSupply() at the proxy is 42,000,000 tokens of 18 decimals at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
