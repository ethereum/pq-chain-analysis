---
id: auroratesttoken-7c726fb3-signed-shortcut-lost
format: 2
title: Aurtusd permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c726fb3911699b17d6d5e1f3134c9b80a49ab5a'
  name: AuroraTestToken
  code: verified
  code_url: https://etherscan.io/address/0x7c726fb3911699b17d6d5e1f3134c9b80a49ab5a#code
  copies: 5
  family: 8973953b6b2af6749b95bb333bb8cab7
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, before moving their account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x7c726fb3911699b17d6d5e1f3134c9b80a49ab5a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x7c726fb3911699b17d6d5e1f3134c9b80a49ab5a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x7c726fb3911699b17d6d5e1f3134c9b80a49ab5a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the total supply is zero at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c726fb3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aurtusd permit stops working for holders whose accounts take real code. A signed shortcut (permit,
    signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed as confirmed.
    Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer==owner (ERC20Permit.sol:59-62) with no ERC-1271 path; approve (ERC20.sol:120) is the direct twin; supply 0 stated; fits PQ-19"
  claims: "205a05b2f2977d33062d06c1f007e2827724ad9ca8a41260f931fe4e0db86d15"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:59 ECDSA.recover then signer==owner, ERC20.sol:120 approve by caller; name() is Aurtusd, supply 0, no 1271 selector in either form"
  claims: "205a05b2f2977d33062d06c1f007e2827724ad9ca8a41260f931fe4e0db86d15"
related: []
---

## What happens

Aurtusd lets a holder set an allowance by an ECDSA signature (permit). A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Direct approve still works. At the block the total supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x7c726fb3911699b17d6d5e1f3134c9b80a49ab5a#code) recovers the signer with ECDSA and requires it to equal the owner; no ERC-1271 path.

## Reviewer notes

### Mechanism

ERC20Permit.permit (lines 51-64) builds the typed hash, calls ECDSA.recover and reverts unless the signer equals owner, then calls _approve. ERC20.approve (line 120) sets the allowance for msg.sender with no signature. Under EIP-8151 a recovery for an owner with real code returns nothing, so permit reverts for that owner while approve is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: No ERC-1271 or SignatureChecker in ERC20Permit.permit (lines 51-64): contract owners are not asked.
- Ruled out: No fixed gas amount for the recovery: ECDSA.recover is a library call, no gas stipend set.
- Ruled out: Mint needs MINTER_ROLE and the constructor grants none (lines 33-35); who holds roles now needs logs, so not stated. Total supply is zero at the block, and transfers need a whitelisted party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
