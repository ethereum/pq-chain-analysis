---
id: crookzombies-af7cd97a-rotate-signer-before-migrating
format: 2
title: Mints stop if the CrookZombies signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A mint needs the stored signer's ECDSA signature; the owner can replace that key before it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf7cd97a48e6966223904f3448a2606e2d0c103c'
  name: CrookZombies
  code: verified
  code_url: https://etherscan.io/address/0xaf7cd97a48e6966223904f3448a2606e2d0c103c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x80580d6c8950956fd624322664cbd5ee36171f50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with updateSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaf7cd97a48e6966223904f3448a2606e2d0c103c'
  file: contracts/CrookZombies.sol
  lines:
  - 39
  - 41
  has: return (ecrecover(hash, v, r, s) == signer);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xaf7cd97a48e6966223904f3448a2606e2d0c103c'
  file: contracts/CrookZombies.sol
  line: 51
  has: 'require(_verify(_hash(msg.sender, crookz), v, r, s, _signer), "CONTRACT ERROR: Invalid signature");'
  says: the mint is the entry point that reads the signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0xaf7cd97a48e6966223904f3448a2606e2d0c103c'
  file: contracts/CrookZombies.sol
  lines:
  - 31
  - 33
  has: function updateSigner(address signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-set
  source: '0xaf7cd97a48e6966223904f3448a2606e2d0c103c'
  file: contracts/CrookZombies.sol
  line: 13
  has: address private _signer;
  says: the signer is one address kept in storage
  for:
  - justification
- id: owner
  call: '0xaf7cd97a48e6966223904f3448a2606e2d0c103c'
  fn: owner()(address)
  is: '0x80580d6c8950956fd624322664cbd5ee36171f50'
  says: the owner that can rotate the signer
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-af7cd97a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CrookZombies checks a mint signature with ecrecover against a private _signer that updateSigner
    replaces under onlyOwner. PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL. The
    refuter agreed: the signer has no code at the block, the owner is live, and the mint is enabled.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the mint recovers the signature with ecrecover and requires the stored signer, which updateSigner replaces under a live owner"
  claims: "f0a822100c9497ab10a95b1b11cc2d7f404c227366e2a0198793c97086ab4395"
related: []
---

## What happens

CrookZombies checks a mint signature over the caller and the collection that must recover to the stored signer. If that key takes real code the recovery returns nothing and every signed mint is refused until the owner sets a new signer.

## Evidence

- [CrookZombies.sol](https://etherscan.io/address/0xaf7cd97a48e6966223904f3448a2606e2d0c103c#code) recovers the mint signature with ecrecover and requires it to equal the stored signer.
- [updateSigner](https://etherscan.io/address/0xaf7cd97a48e6966223904f3448a2606e2d0c103c#code) lets the owner replace the key at any time.

## Reviewer notes

### Mechanism

CrookZombies.sol line 51 requires _verify(_hash(msg.sender, crookz), v, r, s, _signer), and _verify (lines 39-41) returns ecrecover(hash, v, r, s) == signer. _signer is a private storage address (line 13) replaced by updateSigner under onlyOwner (lines 31-33).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check compares ecrecover's answer with the stored address and asks no signature check on it.
- Ruled out: no way to rotate: updateSigner (lines 31-33) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the mint state flag can be switched on by the owner, and the signature check is unchanged.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signer is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
