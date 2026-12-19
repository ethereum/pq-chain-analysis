---
id: snakexgenesis-25aea00e-rotate-signer-before-migrating
format: 2
title: 'SnakeXGenesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'All three sales are off. If the owner turns one on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  name: SnakeXGenesis
  code: verified
  code_url: https://etherscan.io/address/0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07e4380939063ad10f6265a273a0e44779c8ec88'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  line: 2003
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  line: 2004
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  line: 1997
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  fn: signerAddress()(address)
  is: '0x3bca17512c9c2fcbfe8bb35a874ee1aa4d04a041'
  says: The signer it keeps in storage is 0x3bca17512c9c2fcbfe8bb35a874ee1aa4d04a041 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3bca17512c9c2fcbfe8bb35a874ee1aa4d04a041'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: og-condition
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  line: 1942
  has: 'require(OGSale, "Sale paused!");'
  says: mintOG needs OGSale
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: wl-condition
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  line: 1950
  has: 'require(WLSale, "Sale paused!");'
  says: mintWL needs WLSale
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: public-condition
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  line: 1958
  has: 'require(publicSale, "Sale paused!");'
  says: mintPublic needs publicSale
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: og-off
  call: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  fn: OGSale()(bool)
  is: 'false'
  says: OGSale is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: wl-off
  call: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  fn: WLSale()(bool)
  is: 'false'
  says: WLSale is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: public-off
  call: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  fn: publicSale()(bool)
  is: 'false'
  says: publicSale is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: og-setter
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  lines:
  - 1969
  - 1970
  has: 'function updateOGSale(bool status) public onlyOwner { OGSale = status;'
  says: The owner can turn the OG sale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: wl-setter
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  lines:
  - 1973
  - 1974
  has: 'function updateWLSale(bool status) public onlyOwner { WLSale = status;'
  says: The owner can turn the WL sale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: public-setter
  source: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  file: SnakeXGenesis.sol
  lines:
  - 1977
  - 1978
  has: 'function updatePublicSale(bool status) public onlyOwner { publicSale = status;'
  says: The owner can turn the public sale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad'
  fn: owner()(address)
  is: '0x07e4380939063ad10f6265a273a0e44779c8ec88'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x07e4380939063ad10f6265a273a0e44779c8ec88'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x07e4380939063ad10f6265a273a0e44779c8ec88'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three mints need their sale flags (all off) then signer ECDSA (SnakeXGenesis.sol:2003-2004); owner codeless with update setters and setSigner"
  claims: "4777f9fd5b6a7f8ba0bc3d685d714bd55a43387b3efb21afa31bc1d5e31687f2"
related: []
---

## What happens

SnakeXGenesis's signed mintOG, mintWL and mintPublic are dormant: all three sales are off. The owner can reopen them; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSigner can replace the signer first.

## Evidence

- [mintOG, mintWL and mintPublic](https://etherscan.io/address/0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad#code) need its sale flag on before their ECDSA signature against the stored signer is accepted.
- [updateOGSale, updateWLSale and updatePublicSale](https://etherscan.io/address/0x25aea00e569824c4a11fe6fbf0cf89af4e1f67ad#code) reopen the path; only the owner can call them. setSigner replaces the signer.
- OGSale, WLSale and publicSale are off; the owner is [0x07e4…ec88](https://etherscan.io/address/0x07e4380939063ad10f6265a273a0e44779c8ec88), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (SnakeXGenesis.sol, line 2001) recovers a signer on line 2003 and tests it on line 2004 against the signer it keeps in storage (signerAddress() returns 0x3bca17512c9c2fcbfe8bb35a874ee1aa4d04a041). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (SnakeXGenesis.sol, line 1997) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: OGSale, WLSale and publicSale are off; mintOG, mintWL and mintPublic (lines 1942, 1950, 1958) each revert on its flag. The owner, an account without code that has sent transactions, can reopen it with updateOGSale, updateWLSale and updatePublicSale (lines 1969, 1973, 1977); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the three sale flags that are off and the owner's setters that reopen them; migration notice and rating stand.
