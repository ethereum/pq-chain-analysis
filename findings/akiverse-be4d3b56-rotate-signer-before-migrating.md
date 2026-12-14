---
id: akiverse-be4d3b56-rotate-signer-before-migrating
format: 2
title: Whitelisted mints stop if the Akiverse signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A whitelisted mint needs the stored signer's ECDSA signature; the owner can replace that key before
  it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe4d3b56424ce0d7d755b6e8264559c845117c44'
  name: Akiverse
  code: verified
  code_url: https://etherscan.io/address/0xbe4d3b56424ce0d7d755b6e8264559c845117c44#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0201f18efb4718d79690e7cef5af967d978cf268'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setWhitelistSignerAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe4d3b56424ce0d7d755b6e8264559c845117c44'
  file: contracts/Akiverse.sol
  lines:
  - 142
  - 144
  has: whitelistSignerAddress ==
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xbe4d3b56424ce0d7d755b6e8264559c845117c44'
  file: contracts/Akiverse.sol
  lines:
  - 138
  - 146
  has: ECDSA.toEthSignedMessageHash(_hash).recover(signature);
  says: the whitelisted mint is the entry point that reads the signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbe4d3b56424ce0d7d755b6e8264559c845117c44'
  file: contracts/ERC721Template.sol
  lines:
  - 194
  - 196
  has: function setWhitelistSignerAddress(address _newSigner) external onlyOwner {
  says: the owner replaces the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-now
  call: '0xbe4d3b56424ce0d7d755b6e8264559c845117c44'
  fn: whitelistSignerAddress()(address)
  is: '0x5ab45455bb13654a6de164b501aacc3f7b4aebf4'
  says: the whitelist signer set at the block
  for:
  - evidence-2
- id: owner
  call: '0xbe4d3b56424ce0d7d755b6e8264559c845117c44'
  fn: owner()(address)
  is: '0x0201f18efb4718d79690e7cef5af967d978cf268'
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
- who: r-be4d3b56, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Akiverse checks a whitelist signature with ECDSA and requires it to equal the stored whitelistSignerAddress,
    which setWhitelistSignerAddress replaces under onlyOwner. PQ-17 migration notice, severity moved from the study''s
    LOW to INFORMATIONAL. The refuter agreed: the signer is a code-less account, the owner is live, and the free
    mint is open (234 of 1,111 minted).'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the whitelisted mint recovers the signature with ECDSA and requires the stored signer, which setWhitelistSignerAddress replaces under a live owner; the mint is open"
  claims: "9719236f423d5dc9b0013b4619f93821088c0159ff8ca6ee5b448f49da6450c3"
related: []
---

## What happens

Akiverse checks a whitelist signature with ECDSA and requires the recovered address to equal the stored whitelist signer. If that key takes real code the recovery returns nothing and every whitelisted mint is refused until the owner sets a new signer.

## Evidence

- [Akiverse.sol](https://etherscan.io/address/0xbe4d3b56424ce0d7d755b6e8264559c845117c44#code) recovers the whitelist signature and requires it to equal the stored signer.
- [setWhitelistSignerAddress](https://etherscan.io/address/0xbe4d3b56424ce0d7d755b6e8264559c845117c44#code) lets the owner replace the key; at the block it is 0x5Ab4…EBf4.

## Reviewer notes

### Mechanism

Akiverse.sol line 143 requires whitelistSignerAddress == ECDSA.toEthSignedMessageHash(_hash).recover(signature). whitelistSignerAddress is a public storage address (ERC721Template.sol line 24) set in the constructor (line 45) and replaced by setWhitelistSignerAddress under onlyOwner (lines 194-196).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the stored address, with no signature check on that address.
- Ruled out: no way to rotate: setWhitelistSignerAddress (lines 194-196) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the mint has no pause on this check.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signer is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
