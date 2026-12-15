---
id: cavegamepouchclaim-13b4e631-rotate-signer-before-migrating
format: 2
title: WOOL Pouch claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13b4e6316af63773b24482301bb7f2305d82a847'
  name: CaveGamePouchClaim
  project: wolf-game
  code: verified
  code_url: https://etherscan.io/address/0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966#code
  proxy_of: '0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966'
  copies: 3
  family: 9964a909a104f793e75bcbd49ac89281
  upgradeable: 'yes'
  admin: '0x6c5175cd6b0f2adc08e5550bc3ac76069d63ce66'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signing server's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966'
  file: contracts/aux/CaveGamePouchClaim.sol
  lines:
  - 53
  - 56
  has: messageHash.toEthSignedMessageHash().recover(signature) == signer,
  says: claim recovers the signer with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: once
  source: '0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966'
  file: contracts/aux/CaveGamePouchClaim.sol
  line: 50
  has: require(!claimed[_msgSender()], "CANNOT CLAIM POUCH TWICE");
  says: each wallet claims once
  for:
  - what
- id: server
  source: '0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966'
  file: contracts/aux/CaveGamePouchClaim.sol
  line: 29
  has: the address of the server signing the messages
  says: the signer is the team's signing server
  for:
  - action
  - what
- id: setter
  source: '0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966'
  file: contracts/aux/CaveGamePouchClaim.sol
  lines:
  - 77
  - 79
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x13b4e6316af63773b24482301bb7f2305d82a847'
  fn: signer()(address)
  is: '0x78720Dde0b4B5c6fa2b1d95C2bD31267ca14D3a7'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x78720dde0b4b5c6fa2b1d95c2bd31267ca14d3a7'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: owner
  call: '0x13b4e6316af63773b24482301bb7f2305d82a847'
  fn: owner()(address)
  is: '0x25025E203f892F50c357BC0703eAF258879a8DEF'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x25025e203f892f50c357bc0703eaf258879a8def'
  min: 708
  says: the owner is a live account that has sent transactions
  for:
  - evidence-2
- id: paused
  call: '0x13b4e6316af63773b24482301bb7f2305d82a847'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - what
- id: controller
  call: '0xb76fbbb30e31f2c3bdaa2466cfb1cfe39b220d06'
  fn: controllers(address)(bool)
  args:
  - '0x13b4e6316af63773b24482301bb7f2305d82a847'
  is: true
  says: WoolPouch lets this proxy mint
  for:
  - what
- id: mint
  call: '0xb76fbbb30e31f2c3bdaa2466cfb1cfe39b220d06'
  data: '0xbec27fbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000005b4'
  from: '0x13b4e6316af63773b24482301bb7f2305d82a847'
  is: 0x
  says: a pouch mint from this proxy succeeds at the block
  for:
  - what
- id: team
  source: '0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966'
  file: contracts/token/WoolPouch.sol
  line: 312
  has: on the Wolf Game site
  says: the verified source names Wolf Game
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-13b4e631, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CaveGamePouchClaim behind a proxy: each WOOL Pouch claim requires an ECDSA signature that recovers
    to one stored signer (an account with no code), with no ERC-1271 path; claims are not paused and the proxy is
    allowed to mint pouches. Claims stop only if the signer moves to real code: a migration notice, INFORMATIONAL,
    PQ-17 (was LOW). The owner (no code, 708 transactions), who also owns the proxy admin, replaces the key with
    setSigner first. Holds nothing; whose stays empty. The project slug rests on one line of the implementation''s
    verified source; I asked the lead to confirm it on the task. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (CaveGamePouchClaim.sol:49-62) requires recover == stored signer, an EOA at the block; setSigner (77-79) lets the live owner rotate it; not paused and WoolPouch controller set"
  claims: "e13ddc3f483860b454d757b42da469a682ecb3a5b92a149223e2536f62343926"
related: []
---

## What happens

Each wallet claims one WOOL Pouch NFT with a claim signed by one stored signer key, the team's signing server. Claims are open. If the signer's account takes real code, every claim fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966#code) requires the recovered signer to equal the stored signer; setSigner lets the owner replace it.
- The [signer](https://etherscan.io/address/0x78720dde0b4b5c6fa2b1d95c2bd31267ca14d3a7) has no code; the [owner](https://etherscan.io/address/0x25025e203f892f50c357bc0703eaf258879a8def) has sent 708 transactions.

## Reviewer notes

### Mechanism

The address is a transparent proxy for CaveGamePouchClaim. claim (lines 49-62, whenNotPaused) refuses a wallet that already claimed, hashes (sender, amount), recovers the signer with OpenZeppelin ECDSA from the eth-signed message hash and requires it to equal the stored signer, then calls WoolPouch.mintWithoutClaimable to mint a pouch. setSigner (lines 77-79, onlyOwner) replaces the signer; the initializer comment calls it the server signing the messages. At the block the contract is not paused, the signer is an EOA with no code, the owner (also owner of the proxy admin) is an EOA with 708 transactions, and WoolPouch lists this proxy as a controller, so a simulated mint from it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim has none (lines 49-62).
- Ruled out: a direct path without a signature: claim is the only function that mints, and it always checks the signature (lines 49-62).
- Ruled out: a closed path: paused() is false and WoolPouch still accepts mints from this proxy at the block.
- Ruled out: use: the row reports no transaction in the 90 days to the block; not re-checked, so the card says nothing about activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
