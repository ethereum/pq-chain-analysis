---
id: wittypixelstokenvault-462b5720-rotate-signer-before-migrating
format: 2
title: WittyPixels vault curator must hand over its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Unredeemed players need the curator's signature; the curator can name a new curator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x462b572089d3176c1b916aabe24bc23de459f5e1'
  name: WittyPixelsTokenVault
  code: verified
  code_url: https://etherscan.io/address/0x0e3bc27a9c450f50536b36e6350226a933193a04#code
  proxy_of: '0x0e3bc27a9c450f50536b36e6350226a933193a04'
  copies: 2
  family: be2d4251a8108bc9874a6cfc3c69ef5f
  upgradeable: 'no'
value:
  usd: 3617
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setCurator to name a new curator key before moving the curator's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e3bc27a9c450f50536b36e6350226a933193a04'
  file: contracts/WittyPixelsTokenVault.sol
  line: 192
  has: WittyPixelsLib.recoverAddr(_deedshash, _deeds.signature) == __wpx20().curator
  says: redeem accepts a deed only if its recovered signer is the curator
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: setcurator
  source: '0x0e3bc27a9c450f50536b36e6350226a933193a04'
  file: contracts/WittyPixelsTokenVault.sol
  lines:
  - 42
  - 48
  has: __wpx20().curator = newCurator;
  says: the curator can name a new curator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: curator
  call: '0x462b572089d3176c1b916aabe24bc23de459f5e1'
  fn: curator()(address)
  is: '0x00188e28a896053329ecdf83a68ab88c13da86ca'
  says: the curator at the block
  for:
  - action
  - what
- id: curatorcode
  code: '0x00188e28a896053329ecdf83a68ab88c13da86ca'
  is: empty
  says: the curator is an account without code
  for:
  - action
  - what
- id: acquired
  call: '0x462b572089d3176c1b916aabe24bc23de459f5e1'
  fn: acquired()(bool)
  is: true
  says: the NFT has been sold
  for:
  - what
- id: vaultbal
  call: '0x462b572089d3176c1b916aabe24bc23de459f5e1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x462b572089d3176c1b916aabe24bc23de459f5e1'
  is: 28482000000000000000000
  says: the vault still holds 28,482 unredeemed tokens
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x462b572089d3176c1b916aabe24bc23de459f5e1'
  is: 2004422687373396361
  says: the vault holds about 2 ETH
  for:
  - what
  - whose
- id: oc
  source: '0x0e3bc27a9c450f50536b36e6350226a933193a04'
  file: contracts/WittyPixelsTokenVault.sol
  lines:
  - 32
  - 37
  has: msg.sender == __wpx20().curator
  says: onlyCurator checks the caller, not a signature
  for:
  - what
- id: curnonce
  nonce: '0x00188e28a896053329ecdf83a68ab88c13da86ca'
  is: 10
  says: the curator key is live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-462b5720, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be liveness, not funds-locked; setCurator checks msg.sender, so a curator that
    migrated unprepared can still name a new key and re-sign deeds (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WittyPixelsTokenVault proxy (verified): players redeem share tokens only with a deed the curator
    (a live key account) signed (no ERC-1271, all gas); withdraw pays only against tokens already held. A held deed
    is not PQ-15 (a new curator can sign it again). Re-rated from LOW to INFORMATIONAL PQ-17. The refuter''s objection
    is taken: impact is liveness, not funds-locked, because setCurator checks the caller, so a curator with real
    code can still name a new key.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show redeem requires the ecrecover signer to equal a stored curator, which is a live code-less key that setCurator (onlyCurator, a direct call) can replace; this is PQ-17, INFORMATIONAL with liveness impact, and the action is backed. The rules confirm that an EIP-7702 delegation still signs under EIP-8151."
  claims: "8d2a4e5b6c33d07e2b01cdfa859f5669959b667f52b3631e5813d4a552fb2a26"
related: []
---

## What happens

Players redeem share tokens of this sold NFT only with a deed signed by the curator, an ordinary key account. The vault still holds unredeemed tokens and about 2 ETH. If the curator's account takes real code, new deeds fail until it names a new curator directly; an EIP-7702 delegation keeps working.

## Evidence

- [redeem](https://etherscan.io/address/0x0e3bc27a9c450f50536b36e6350226a933193a04#code) requires the recovered signer of the deed to equal the stored curator; setCurator lets the curator replace itself.

## Reviewer notes

### Mechanism

redeem (WittyPixelsTokenVault.sol 140-227) checks the deed's token, the player's Merkle proof against the parent token, then recovers the deed hash with ecrecover (WittyPixelsLib.recoverAddr) and requires it to equal the stored curator (line 192), then transfers playerPixels*1e18 tokens from the vault to the player. withdraw pays ETH per token once the NFT is acquired (acquired() is true). setCurator (42-48) is onlyCurator: the curator replaces itself by a direct call. This address is an EIP-1167 clone of 0x0e3bc27a9c450f50536b36e6350226a933193a04.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a curator with code: recoverAddr is plain ecrecover, no isValidSignature in the vault.
- Ruled out: fixed gas: recoverAddr uses the solidity ecrecover builtin, which forwards all gas.
- Ruled out: closed path: the vault still holds 28,482 unredeemed tokens and 35 players redeemed; there is no deadline in redeem.
- Ruled out: withdraw uses a 2,300-gas transfer to players; that concerns players' own accounts, not the curator's key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
