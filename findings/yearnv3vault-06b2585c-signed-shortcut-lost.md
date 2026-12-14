---
id: yearnv3vault-06b2585c-signed-shortcut-lost
format: 2
title: Share holders with real code lose signed permit on this Yearn-derived vault
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c#code
  copies: 4
  family: 6d44c9538d95242dd62d4cedc0e8df86
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  file: YearnV3Vault.vy
  lines:
  - 384
  - 386
  has: ) == owner, "invalid signature"
  says: permit accepts only a signature whose ecrecover equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  file: YearnV3Vault.vy
  line: 1880
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's allowance by a direct call without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-open
  source: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  file: YearnV3Vault.vy
  line: 309
  has: assert self.asset == empty(address), "initialized"
  says: initialize runs while asset is unset, with no caller check
  for:
  - notes
- id: asset-zero
  call: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  fn: asset()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the vault has no asset: it was never initialized'
  for:
  - what
- id: supply-zero
  call: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist
  for:
  - what
- id: rm-zero
  call: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  fn: role_manager()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no role manager is set
  for:
  - notes
- id: modified-copy
  source: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  file: YearnV3Vault.vy
  line: 282
  has: Modified from original Yearn implementation to allow direct deployment
  says: the verified source states it is a modified copy of Yearn's code
  for:
  - what
- id: init-open-own
  source: '0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c'
  file: YearnV3Vault.vy
  line: 309
  has: assert self.asset == empty(address), "initialized"
  says: initialize only checks that asset is unset, no caller check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-06b2585c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: not a Yearn vault; source line 282 says it is modified from Yearn''s code for direct
    deployment, and Yearn''s 3.0.4 factory uses a different, locked original; say ''a vault running a modified copy
    of Yearn v3 code''; what-3: should add that initialize has no caller check, so anyone can set it up and become
    role manager; there are no share holders today (the card was edited after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): permit accepts only ecrecover == owner, approve stays.
    Refuter objections adopted: the contract is a modified copy of Yearn v3 code (source line 282), not a Yearn
    vault, and its initialize has no caller check (line 309), so anyone can set it up; it has no asset and no shares
    at the block.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; an ECDSA-only permit with a direct approve, a PQ-19 notice at INFORMATIONAL; the open initialize and the modified Yearn code are stated."
  claims: "7bbdadc6ec2f4b21f450a3b3b6d1b3113fe416924a6ed37b9bd1f8f8deceb5cd"
related: []
---

## What happens

This vault runs a modified copy of Yearn v3 code; a share holder approves by ECDSA-signed permit or by approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. It is not set up (no asset, no shares), and anyone may call initialize and become its role manager.

## Evidence

- [permit](https://etherscan.io/address/0x06b2585ca4ccb1bfa6d66529092f8f029fa24c3c#code) requires that ecrecover of the signed digest equals the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 1908-1929) calls _permit (lines 356-391), which builds the EIP-712 digest and asserts ecrecover(digest, v, r, s) == owner (lines 384-386), then sets the allowance and bumps the nonce. There is no ERC-1271 path. approve (lines 1873-1880) sets the allowance of msg.sender without a signature, so a holder with real code keeps the same act by a direct call. At block 26,438,999 the vault was never initialized: asset() and role_manager() are zero and totalSupply() is 0. Its constructor was changed to allow direct deployment, and initialize (lines 288-321) only asserts that asset is unset, so it can still be set up at this address, after which the permit applies to its share holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path or a second recovery: the source has one ecrecover (line 384) and no isValidSignature.
- Ruled out: implementation behind proxies: the constructor comment (lines 282-284) says it was modified for direct deployment and initialize stays open, so this is not locked implementation code; no proxy pointing here is on record in the dossier.
- Ruled out: a rated issue: permit forwards no fixed gas to ecrecover (Vyper builtin), and no signature is rechecked later on chain.
- Ruled out: holdings: the tool read 0 ETH and 0 priced tokens; unpriced tokens were not listed (no transfer table available), so the card says nothing about holding nothing.
- Ruled out: copies: the row names 3 more addresses with this code; the dossier lists none, so they were not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
