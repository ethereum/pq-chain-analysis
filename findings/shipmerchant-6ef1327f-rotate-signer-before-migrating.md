---
id: shipmerchant-6ef1327f-rotate-signer-before-migrating
format: 2
title: Ship mint verifiers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no verifier is set. Signed mints would stop only for a verifier with real code; the owner
  can replace it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  name: ShipMerchant
  code: verified
  code_url: https://etherscan.io/address/0x42b476874bb3f1de61e6e9f02d0fab82d948ce39#code
  proxy_of: '0x42b476874bb3f1de61e6e9f02d0fab82d948ce39'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3f46a70adb395cddb81ff9bfe3b62adae1b44816'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a verifier with setVerifier before that verifier's account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x42b476874bb3f1de61e6e9f02d0fab82d948ce39'
  file: contracts/ShipMerchant.sol
  line: 153
  has: address signedAddress = ECDSAUpgradeable.recover(messageHash, _signature);
  says: buildDamagedShip recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x42b476874bb3f1de61e6e9f02d0fab82d948ce39'
  file: contracts/ShipMerchant.sol
  line: 154
  has: 'require(verifiers[signedAddress], ''Mint: Invalid Signature.'');'
  says: the recovered address must be a stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x42b476874bb3f1de61e6e9f02d0fab82d948ce39'
  file: contracts/ShipMerchant.sol
  line: 159
  has: IStarship(starship).mint(_to, current, _archetype == 11);
  says: the signed path mints a starship to the address in the message
  for:
  - what
- id: setv
  source: '0x42b476874bb3f1de61e6e9f02d0fab82d948ce39'
  file: contracts/ShipMerchant.sol
  lines:
  - 394
  - 396
  has: verifiers[_verifier] = _isVerifier;
  says: setVerifier, onlyOwner, adds or removes a verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gift
  source: '0x42b476874bb3f1de61e6e9f02d0fab82d948ce39'
  file: contracts/ShipMerchant.sol
  lines:
  - 179
  - 194
  has: IStarship(starship).mint(_to, current, _archetype == 11);
  says: giftShip, onlyOwner, mints a ship to any address without a signature
  for:
  - notes
- id: onlyowner
  source: '0x42b476874bb3f1de61e6e9f02d0fab82d948ce39'
  file: contracts/helpers/WarpBaseUpgradeable.sol
  lines:
  - 17
  - 19
  has: 'require(owner == msg.sender, ''Ownable: caller is not the owner'');'
  says: onlyOwner requires the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  fn: owner()(address)
  args: []
  is: '0x9afc2b8403145c24145e4b1a3cefc00ebc16d983'
  says: the proxy's owner
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0x9afc2b8403145c24145e4b1a3cefc00ebc16d983'
  is: 45
  says: the owner has sent transactions
  for:
  - action
- id: ownereoa
  code: '0x9afc2b8403145c24145e4b1a3cefc00ebc16d983'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: setvok
  call: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  fn: setVerifier(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0x9afc2b8403145c24145e4b1a3cefc00ebc16d983'
  is: ''
  says: setVerifier succeeds from the owner
  for:
  - action
  - justification
  - what
- id: setvother
  call: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  fn: setVerifier(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: setVerifier reverts from anyone else
  for:
  - action
- id: notpaused
  call: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the merchant is not paused
  for:
  - notes
- id: starship
  storage: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  slot: 4
  is: '0x000000000000000000000000d1d4bec1d85e435b65dbdbd0502eacb440a1155c'
  says: the Starship contract the merchant mints on
  for:
  - notes
- id: canmint
  call: '0xd1d4bec1d85e435b65dbdbd0502eacb440a1155c'
  data: '0xd1a1beb4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000009896820000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  is: 0x
  says: a mint on Starship from this merchant succeeds
  for:
  - what
- id: canmintother
  call: '0xd1d4bec1d85e435b65dbdbd0502eacb440a1155c'
  data: '0xd1a1beb4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000009896820000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: Must be a caller
  says: a mint from another address is refused
  for:
  - notes
- id: deploy
  tx: '0x433555587175b7e5fc5dc017a5f64d0737fdb6dd5fb2aa60ec371139daf433bc'
  ok: true
  says: the owner's transaction with nonce 7 deploys this proxy
  for:
  - what
- id: noncepre
  nonce: '0x9afc2b8403145c24145e4b1a3cefc00ebc16d983'
  at: 15948979
  is: 7
  says: before the deployment block the owner had sent 7 transactions
  for:
  - what
- id: noncedep
  nonce: '0x9afc2b8403145c24145e4b1a3cefc00ebc16d983'
  at: 15948980
  is: 8
  says: the deployment is the owner's nonce 7
  for:
  - justification
  - what
- id: noncenow
  nonce: '0x9afc2b8403145c24145e4b1a3cefc00ebc16d983'
  is: 45
  says: the owner has sent 37 transactions since the deployment
  for:
  - justification
  - what
- id: cfg1
  tx: '0x864092193ef13361a353c73617a36cc3d4d2e2679b2007213a2a1df01ff5839d'
  to: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  ok: true
  says: 'owner nonce 13 to this proxy: setAllowedPrinciples'
  for:
  - justification
  - what
- id: cfg2
  tx: '0xb42792ed8c719e46f37b0b2cdbb91b8e7dddf7bc6ab9224ef0191d38f70ef6e5'
  to: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  ok: true
  says: 'owner nonce 15 to this proxy: setAddress'
  for:
  - justification
  - what
- id: cfg3
  tx: '0x3f7bd265e3018f1e6c14a6a2400ba34106a62354fd101b1771be296d0d0e91d8'
  to: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  ok: true
  says: 'owner nonce 21 to this proxy: setFactoryParts'
  for:
  - justification
  - what
- id: gifttx
  tx: '0x7e08f718a1e42c5c7c125b2b0d7cff7bf669ac37c1f626016f040dc5c8774405'
  to: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  ok: true
  says: 'owner nonce 33: giftShip, which minted token 10,000,001 to the owner'
  for:
  - evidence-2
  - what
- id: cur0
  storage: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  slot: 8
  at: 15963411
  is: '0x0000000000000000000000000000000000000000000000000000000000989680'
  says: the token counter was 10,000,000 before the gift
  for:
  - evidence-2
  - what
- id: cur1
  storage: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  slot: 8
  is: '0x0000000000000000000000000000000000000000000000000000000000989681'
  says: 'the token counter is 10,000,001 at the block: one mint in all'
  for:
  - evidence-2
  - what
- id: vown
  storage: '0x6ef1327f1bff6af8948271ab99a2837c007abf8d'
  slot: '0xecbb441f93e245aa63af958997d328a8dd73ea9b727fed6554d193a5d53e15a4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the owner is not a verifier
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6ef1327f-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ShipMerchant proxy: buildDamagedShip needs an ECDSA signature from a verifier; no verifier was
    ever added (all 37 owner txs walked; no upgrade; initialize sets none), so the signed mint is dormant until
    the owner adds one with setVerifier. Migration notice, INFORMATIONAL (was LOW). Card check asked for the path''s
    state; redrafted; new refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: ShipMerchant.sol:153-154,394-396 match; owner nonces 8-44 re-read: none of the four proxy calls is setVerifier (0xac9b5671), so the dormant state holds; owner is a live EOA."
  claims: "a51122fefbd2ad1c3a39c79ae1dbe51d1bc1a284436a6c5bf25baac41384e29d"
related: []
---

## What happens

This merchant mints a starship to anyone holding a message signed with ECDSA by a stored verifier. No verifier has been added, so the path is dormant; the owner can add or replace verifiers. A verifier whose account moves to real code would not count; an EIP-7702 delegation still works.

## Evidence

- [buildDamagedShip](https://etherscan.io/address/0x42b476874bb3f1de61e6e9f02d0fab82d948ce39#code) recovers the signer with ECDSA and requires a stored verifier; setVerifier, owner only, changes them.
- [The merchant's only mint](https://etherscan.io/tx/0x7e08f718a1e42c5c7c125b2b0d7cff7bf669ac37c1f626016f040dc5c8774405) is an owner gift; no signed mint has happened.

## Reviewer notes

### Mechanism

The proxy runs ShipMerchant (EIP-1967 implementation 0x42b47687 since deployment). buildDamagedShip (lines 134-171) hashes the mint terms with SHA-256, recovers the signer with ECDSAUpgradeable.recover (line 153), requires verifiers[signer] (line 154) and mints the next id on Starship (slot 4). Only setVerifier (owner only) writes verifiers, and it emits no event. The owner 0x9afc...d983 deployed the proxy with its nonce 7 at block 15,948,980 and has sent nonces 8 to 44 since. Each was located by nonce and read: its calls to this proxy are setAllowedPrinciples (nonce 13), setAddress (15), setFactoryParts (21) and giftShip (33); the rest went to Starship, other Warp contracts or were deployments and transfers. None is setVerifier, transferOwnership or an upgrade, so no verifier was ever added. The token counter (slot 8) was 10,000,000 at deployment and up to block 15,963,411, and is 10,000,001 at the block: the giftShip of block 15,963,412 is the only mint, so no signed mint ever happened.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a verifier with code: buildDamagedShip has only ECDSAUpgradeable.recover and the verifiers mapping (lines 153-154).
- Ruled out: A fixed gas amount: the OpenZeppelin library calls ecrecover with all gas.
- Ruled out: A public function doing the same mint without the verifier's signature: giftShip and migrateShip are onlyOwner; buyShip and buyShipPayable mint to the payer for payment, not a damaged ship to a third party.
- Ruled out: A paused path: paused() is false at the block, and buildDamagedShip has no whenNotPaused modifier anyway.
- Ruled out: The minter right on Starship: a mint from this proxy succeeds in a simulated call (canmint).
- Ruled out: Implementation 0x42b47687 is a separate row, found not affected alone; this card is the proxy in use.
- Ruled out: A past signed mint to recover a signer from: none exists; the counter rose once, by the owner's giftShip.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
