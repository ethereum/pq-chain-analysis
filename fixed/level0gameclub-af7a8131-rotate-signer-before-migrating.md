---
id: level0gameclub-af7a8131-rotate-signer-before-migrating
format: 2
title: Presale mints stop if the club eyewitness moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A presale mint needs the stored eyewitness key's ECDSA signature; the owner can replace that key
  before it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf7a813155024b273f7a8f2935d0405f46eb8b65'
  name: LEVEL0GAMECLUB
  code: verified
  code_url: https://etherscan.io/address/0xaf7a813155024b273f7a8f2935d0405f46eb8b65#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa0a92b06b128440adc15841dd7d76c1375d222af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the eyewitness with setEyewitness before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaf7a813155024b273f7a8f2935d0405f46eb8b65'
  file: contracts/level0.sol
  line: 23
  has: require(ecrecover(keccak256(abi.encodePacked(msg.sender)), v, r, s) == eyewitness, 'INVALID_SIGNATURE');
  says: the recovered address must equal the stored eyewitness
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xaf7a813155024b273f7a8f2935d0405f46eb8b65'
  file: contracts/level0.sol
  lines:
  - 18
  - 25
  has: ecrecover(keccak256(abi.encodePacked(msg.sender)), v, r, s)
  says: the presale mint is the entry point that reads the signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0xaf7a813155024b273f7a8f2935d0405f46eb8b65'
  file: contracts/level0.sol
  lines:
  - 54
  - 57
  has: function setEyewitness(address addr) public onlyOwner {
  says: the owner replaces the eyewitness
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eyewitness-now
  call: '0xaf7a813155024b273f7a8f2935d0405f46eb8b65'
  fn: eyewitness()(address)
  is: '0xf1b025679e530a6484b3c00aaf1006fd47eafa7a'
  says: the eyewitness set at the block
  for:
  - evidence-2
  - justification
- id: owner
  call: '0xaf7a813155024b273f7a8f2935d0405f46eb8b65'
  fn: owner()(address)
  is: '0xa0a92b06b128440adc15841dd7d76c1375d222af'
  says: the owner that can rotate the key
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-af7a8131, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LEVEL0GAMECLUB''s presale requires ecrecover(keccak256(abi.encodePacked(msg.sender))) == eyewitness,
    a public storage key that setEyewitness replaces under onlyOwner. PQ-17 migration notice, severity moved from
    the study''s LOW to INFORMATIONAL. The refuter agreed: the eyewitness has no code at the block, the owner is
    live, and the mint is open (477 of 9,999 minted).'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the presale recovers the caller's signature and requires the stored eyewitness, which setEyewitness replaces under a live owner"
  claims: "3cce2a1b51186271f27cc44a374af5d15d002e3ebb67ce492cfb0553f9bc0adc"
related: []
---

## What happens

LEVEL0GAMECLUB's presale checks a signature over the caller that must recover to the stored eyewitness address. If that key takes real code the recovery returns nothing and every presale mint is refused until the owner sets a new eyewitness.

## Evidence

- [level0.sol](https://etherscan.io/address/0xaf7a813155024b273f7a8f2935d0405f46eb8b65#code) recovers the presale signature and requires it to equal the stored eyewitness.
- [setEyewitness](https://etherscan.io/address/0xaf7a813155024b273f7a8f2935d0405f46eb8b65#code) lets the owner replace the key; at the block it is 0xF1B0…FA7a.

## Reviewer notes

### Mechanism

level0.sol line 23 requires ecrecover(keccak256(abi.encodePacked(msg.sender)), v, r, s) == eyewitness inside the presale mint. eyewitness is a public storage address (line 15) replaced by setEyewitness under onlyOwner (lines 54-57).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check compares ecrecover's answer with the stored address and asks no signature check on it.
- Ruled out: no way to rotate: setEyewitness (lines 54-57) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the presale has no pause on this check.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the eyewitness is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
