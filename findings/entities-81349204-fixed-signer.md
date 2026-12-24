---
id: entities-81349204-fixed-signer
format: 2
title: Art edition's cartridge registrations stop if its artist key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Cartridge owners need the fixed artist key to register; they can''t make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x813492045b2ace94219ff67744da02aea02671cc"
  name: "Entities"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x813492045b2ace94219ff67744da02aea02671cc#code
  proxy_of:
  copies: 2
  family: "0xa34719db608a4e946210eda51d303a35176398713bb36853fef673123e23afcc"
  upgradeable: "no"
  admin: "0xfffbf521b5b7cf1a37b1dd5bdf16dae31f423fff"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Register every cartridge before the artist key's account takes real code; the artist cannot be replaced.
evidence_level: source
checks:
- id: recover
  source: "0x813492045b2ace94219ff67744da02aea02671cc"
  file: "src/Entities.sol"
  line: 94
  has: "if (!DeviceKeys.signedBy(certDigest, certSig, artist)) revert BadCertificate();"
  says: register requires a cartridge certificate signed by the artist
  for: [what, evidence-1]
- id: signed-other-key
  call: "0x813492045b2ace94219ff67744da02aea02671cc"
  data: "0xa3747fef0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000ce54474d494e5432020000000000000000000001010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032070707070707070702050505050505050505050505050505050505050505050505050505050505050500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f878f0aed86ec3325322550ee753e4ed5b302ad5a9150f97b1e325fbe17577d4120f49dd56946ca08cb05b648b94a27acda8bef4fb219220ae906b9cb345c4e31c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x66cadbb4"
  says: a well-formed registration whose certificate another key signed is refused (BadCertificate)
  for: [what, evidence-1]
- id: signer
  call: "0x813492045b2ace94219ff67744da02aea02671cc"
  fn: "artist()(address)"
  is: "0x7a7d237e4cc1ca279ffebcd7068ee35911e3f4d5"
  says: the signer is 0x7a7d...f4d5
  for: [evidence-2]
- id: signer-code
  code: "0x7a7d237e4cc1ca279ffebcd7068ee35911e3f4d5"
  is: "empty"
  says: the signer is a plain key
  for: [justification, action]
- id: no-1271
  bytecode: "0x813492045b2ace94219ff67744da02aea02671cc"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: immutable
  source: "0x813492045b2ace94219ff67744da02aea02671cc"
  file: "src/EntitiesAdmin.sol"
  line: 48
  has: "address public immutable artist;"
  says: the artist is an immutable
  for: [what, justification, evidence-2, action]
- id: ecdsa
  source: "0x813492045b2ace94219ff67744da02aea02671cc"
  file: "src/libraries/DeviceKeys.sol"
  line: 21
  has: "return ecrecover(digest, v, r, s) == expected;"
  says: signedBy compares an ecrecover result with the expected key
  for: [what]
- id: registered
  call: "0x813492045b2ace94219ff67744da02aea02671cc"
  fn: "totalRegistered()(uint256)"
  is: "3"
  says: 3 of the 110 cartridges are registered
  for: [evidence-2]
- id: edition
  call: "0x813492045b2ace94219ff67744da02aea02671cc"
  fn: "editionSize()(uint256)"
  is: "110"
  says: the edition has 110
  for: [evidence-2]
- id: claim-device
  source: "0x813492045b2ace94219ff67744da02aea02671cc"
  file: "src/Entities.sol"
  line: 165
  has: "if (!DeviceKeys.signedBy(digest, deviceSig, device)) revert BadSignature();"
  says: a claim needs a signature recovered as the cartridge's device key
  for: [notes]
- id: session-direct
  source: "0x813492045b2ace94219ff67744da02aea02671cc"
  file: "src/Entities.sol"
  line: 178
  has: "if (!sessions.isFull(tokenId, msg.sender)) revert NotSession();"
  says: moveBySession checks the calling session address, with no signature
  for: [notes]
- id: session-sig
  source: "0x813492045b2ace94219ff67744da02aea02671cc"
  file: "src/Entities.sol"
  line: 187
  has: "if (!DeviceKeys.signedBy(digest, sig, session)) revert BadSignature();"
  says: moveBySessionWithSig needs a signature recovered as the session key
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: who-sends
  source: '0x813492045b2ace94219ff67744da02aea02671cc'
  file: 'src/Entities.sol'
  lines: [82, 94]
  has: 'if (!DeviceKeys.signedBy(certDigest, certSig, artist)) revert BadCertificate();'
  says: 'register is open to anyone holding a cartridge record: no caller check'
  for:
  - what
  - justification
  - notes
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register checks the cert with ecrecover against the immutable artist (Entities.sol:94, DeviceKeys.sol:21, EntitiesAdmin.sol:48); no other register path or 1271; artist codeless, 3 of 110 on node"
  claims: "73f21051d4524a1dbee0ec9d13aa387edc460092bedcd01825d55e54904049e8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register needs the immutable artist's certificate and has no caller check: the cartridge's holder sends it and loses the registration; only the artist's own code could vouch"
  claims: "f4daa2501f7d023e687e4f548c4ea9334b6cdc28210c6fb2e6fae8d85f82f15f"
related: []
---

## What happens

Each physical cartridge of this edition gets its on-chain token only with a certificate signed by the artist's key, which is fixed in the code. If that key's account takes real code, the owner of an unregistered cartridge can't register it and can't make the key vouch. 3 of 110 are registered.

## Evidence

- [register](https://etherscan.io/address/0x813492045b2ace94219ff67744da02aea02671cc#code) requires a certificate whose ecrecover result is the artist.
- [The edition](https://etherscan.io/address/0x813492045b2ace94219ff67744da02aea02671cc#readContract) names the artist, a plain key fixed in the code; 3 of 110
  cartridges are registered.

## Reviewer notes

### Mechanism

register (Entities.sol, lines 81-118) checks the cartridge certificate with DeviceKeys.signedBy against the immutable
artist (line 94), then the record's signature by the cartridge's device key. signedBy recovers with ecrecover only
(DeviceKeys.sol, lines 10-24). Under EIP-8151 an artist whose account has real code is not recovered, so no cartridge
registers again. The device keys are chips' keys; claim (line 165) checks them the same way, and
moveBySessionWithSig checks the session key. moveBySession (line 178) checks only the calling session, no signature. register has no caller check, so whoever holds the cartridge sends it, and nothing calls the artist's account, so its code cannot run first and vouch: third-party.

### Checks

- Header facts at block 26,590,000; row 201 of the post-snapshot rows (#465, task #534), family `0xa34719db`, 2 rows of the post-snapshot rows run this code.
- The artist key has no code. A registration certified by a known key reverts BadCertificate.
- Device keys: if a chip's account took real code, that token's claims would stop, and a direct moveBySession would
  stay open. That is again a key holder moving its own account, the same notice; whether a chip can sign such a
  move is not on chain or in the source, and it changes no field of this card.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #534).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the device-key question is a holder's own migration, the same notice, and changes no field; claim and direct session move checked in the source; INFORMATIONAL unchanged.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: cartridge owners lose and cannot make the key vouch, and no direct call replaces it.
