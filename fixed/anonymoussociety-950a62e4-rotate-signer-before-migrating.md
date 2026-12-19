---
id: anonymoussociety-950a62e4-rotate-signer-before-migrating
format: 2
title: Presale mints stop if the whitelist signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A presale mint needs the stored whitelist key's ECDSA signature; the owner can replace that key before
  it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x950a62e4328e5263a3ef041f4c637b2289d5ac88'
  name: AnonymousSociety
  code: verified
  code_url: https://etherscan.io/address/0x950a62e4328e5263a3ef041f4c637b2289d5ac88#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32321d66ef9c760b00dd320c52d4000bd0c2186a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the whitelist key with setWhitelistAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x950a62e4328e5263a3ef041f4c637b2289d5ac88'
  file: AnonymousSociety.sol
  lines:
  - 110
  - 118
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the reference address
  for:
  - evidence-1
  - justification
  - what
- id: usage
  source: '0x950a62e4328e5263a3ef041f4c637b2289d5ac88'
  file: AnonymousSociety.sol
  lines:
  - 139
  - 145
  has: whitelistAddress,
  says: the presale mint passes the stored whitelist address as the signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x950a62e4328e5263a3ef041f4c637b2289d5ac88'
  file: AnonymousSociety.sol
  lines:
  - 77
  - 80
  has: function setWhitelistAddress(address _newAddress) public onlyOwner {
  says: the owner replaces the whitelist key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x950a62e4328e5263a3ef041f4c637b2289d5ac88'
  fn: owner()(address)
  is: '0x32321d66ef9c760b00dd320c52d4000bd0c2186a'
  says: the owner that can rotate the key
  for:
  - action
  - justification
- id: whitelist-now
  source: '0x950a62e4328e5263a3ef041f4c637b2289d5ac88'
  file: AnonymousSociety.sol
  line: 18
  has: address private whitelistAddress = 0xC71a6328F29CA9A1bF8D6243c6544fd8E0552071;
  says: the whitelist key is this address in storage
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-950a62e4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AnonymousSociety''s presale mint requires a signature over the buyer and the cap that recovers
    to the stored whitelist address, which setWhitelistAddress replaces under onlyOwner. PQ-17 migration notice,
    severity moved from the study''s LOW to INFORMATIONAL. The refuter agreed and confirmed the path is open (not
    paused, sale started, 259 of 999 minted) and the key and owner are live.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint recovers the buyer's signature and requires the stored whitelist address, which setWhitelistAddress replaces under a live owner"
  claims: "a979d5dcb196c09a89155d60942e143571e2821ec7482b01f813c6899239b5c6"
related: []
---

## What happens

AnonymousSociety's presale mint requires a signature over the buyer and the cap that must recover to the stored whitelist address. If that key's account takes real code the recovery returns nothing and every presale mint is refused until the owner sets a new whitelist address.

## Evidence

- [presaleMint](https://etherscan.io/address/0x950a62e4328e5263a3ef041f4c637b2289d5ac88#code) verifies the buyer's signature against the stored whitelist address.
- [setWhitelistAddress](https://etherscan.io/address/0x950a62e4328e5263a3ef041f4c637b2289d5ac88#code) lets the owner replace the key, which the contract initializes to 0xC71a…2071.

## Reviewer notes

### Mechanism

presaleMint (AnonymousSociety.sol line 132) calls verifyAddressSigner(whitelistAddress, hashMessage(max, msg.sender), signature) (lines 140-144). verifyAddressSigner (lines 110-118) returns true only when the recovered address equals the reference address passed in. whitelistAddress is a private storage address (line 18) replaced by setWhitelistAddress under onlyOwner (lines 77-80).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the stored address, with no signature check on that address.
- Ruled out: no way to rotate: setWhitelistAddress (lines 77-80) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the presale has a start time and a pause flag, but the owner can reopen both, and the signature check is unchanged.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the whitelist address is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
