---
id: usadv2-7ec90ed9-signed-shortcut-lost
format: 2
title: USAD holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ec90ed9297dbc5702b1e616a938235afd20a1de'
  name: USADv2
  code: verified
  code_url: https://etherscan.io/address/0x36db4952dc75a4bf5f9a0fec62504155eb7cd469#code
  proxy_of: '0x36db4952dc75a4bf5f9a0fec62504155eb7cd469'
  copies: 1
  upgradeable: config-only
  admin: '0x23272b7cc4742302b3a02154ea560594a9958d57'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once your account runs real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x36db4952dc75a4bf5f9a0fec62504155eb7cd469'
  file: src/USADv2.sol
  line: 126
  has: address signer = ECDSAUpgradeable.recover(digest, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x36db4952dc75a4bf5f9a0fec62504155eb7cd469'
  file: src/USADv2.sol
  line: 127
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the token owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x36db4952dc75a4bf5f9a0fec62504155eb7cd469'
  file: src/USADv2.sol
  lines:
  - 80
  - 82
  has: return super.approve(spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0x7ec90ed9297dbc5702b1e616a938235afd20a1de'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: through the proxy, permit passes the pause, v2 and deadline checks and reaches the signature check
  for:
  - notes
- id: not-paused
  call: '0x7ec90ed9297dbc5702b1e616a938235afd20a1de'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x7ec90ed9297dbc5702b1e616a938235afd20a1de'
  fn: totalSupply()(uint256)
  is: 1000000000000000
  says: 1e15 units of USAD are in circulation
  for:
  - notes
- id: admin-owner-zero
  call: '0x23272b7cc4742302b3a02154ea560594a9958d57'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the proxy admin's owner is the zero address, so nobody can upgrade the token
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7ec90ed9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: ''Upgradeable: yes'' is wrong; the ProxyAdmin''s owner is the zero address so nobody can
    upgrade; the card should show upgradeable no (config-only: the token owner can pause and blacklist) (the card
    was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USAD token proxy: permit accepts only an ECDSA signature from the holder; approve stays open; through
    the proxy the token is set up and not paused, so permit is live. INFORMATIONAL PQ-19. The refuter objected that
    upgradeable read yes while the proxy admin''s owner is the zero address; the reader confirmed owner() is zero
    at the block and set upgradeable to config-only (the token owner can still pause and blacklist) with a call
    check.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner, no ERC-1271 branch (USADv2.sol:114-131); approve (80-82) remains; permit-live revert shows the path is live"
  claims: "553a88b9f3b06e7a3ded6ff397d05098028600527bffaa352c35d0311c87c1e9"
related: []
---

## What happens

The USAD token lets a holder approve a spender with a permit: an ECDSA signature whose recovered address must equal the holder. A holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working, and a direct approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x36db4952dc75a4bf5f9a0fec62504155eb7cd469#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The proxy delegates to USADv2. permit (USADv2.sol lines 114-131) requires the v2 domain to be set, the deadline not passed and a non-zero owner, builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 126, plain ecrecover, reverts on a zero result) and requires signer == owner (line 127), then bumps the nonce and approves. There is no ERC-1271 branch. At block 26,438,999 the token is not paused, initializeV2 has run (a permit call with a bad signature reverts with 'ERC20Permit: invalid signature', past the 'v2 not initialized' check), and the supply is 1e15 units (1e9 USAD at 6 decimals). approve (lines 80-82) sets the caller's own allowance with no signature, under the same pause and blacklist guards as permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 114-131).
- Ruled out: the old note that permit reverts before any signature check: that holds for the implementation, whose initializers are disabled; through this proxy initializeV2 has run and a bad signature reaches the signature check.
- Ruled out: a rated issue: the recovery goes through Solidity's ecrecover with all gas forwarded, so no fixed gas amount; no other party rechecks a permit later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
