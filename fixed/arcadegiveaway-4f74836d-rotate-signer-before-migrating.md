---
id: arcadegiveaway-4f74836d-rotate-signer-before-migrating
format: 2
title: Giveaway claims stop if the minting signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Proof claims need the stored signer's ECDSA signature; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f74836da928668431c7d353fc8a1bd8041bc7f0'
  name: ArcadeGiveaway
  code: verified
  code_url: https://etherscan.io/address/0xc638e5bfa01952524c72413746b4e2710597eb40#code
  proxy_of: '0xc638e5bfa01952524c72413746b4e2710597eb40'
  copies: 2
  family: bdaf242bf2f864a6c339061b2b667d5f
  upgradeable: 'yes'
  admin: '0xa21933cade73a3cc3a698c4a571deae424c716f3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the minting signer with setMintingSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xc638e5bfa01952524c72413746b4e2710597eb40'
  file: contracts/giveaway/ArcadeGiveaway.sol
  line: 9
  has: contract ArcadeGiveaway is
  says: the implementation's contract name
  for:
  - name
- id: impl-slot
  storage: '0x4f74836da928668431c7d353fc8a1bd8041bc7f0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c638e5bfa01952524c72413746b4e2710597eb40'
  says: the proxy's implementation slot names the verified implementation
  for:
  - proxy_of
- id: admin-slot
  storage: '0x4f74836da928668431c7d353fc8a1bd8041bc7f0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000a21933cade73a3cc3a698c4a571deae424c716f3'
  says: the proxy's admin slot names its admin
  for:
  - admin
  - upgradeable
- id: verify
  source: '0xc638e5bfa01952524c72413746b4e2710597eb40'
  file: contracts/giveaway/ArcadeGiveaway.sol
  lines:
  - 195
  - 202
  has: return (signer == mintingSigner);
  says: the recovered signer is compared with the stored mintingSigner
  for:
  - evidence-1
  - justification
  - what
- id: proof-flag
  source: '0xc638e5bfa01952524c72413746b4e2710597eb40'
  file: contracts/giveaway/ArcadeGiveaway.sol
  lines:
  - 212
  - 234
  has: require(giveaway.needsProof == true
  says: claimWithProof runs for giveaways that need a proof
  for:
  - what
- id: rotate
  source: '0xc638e5bfa01952524c72413746b4e2710597eb40'
  file: contracts/giveaway/ArcadeGiveaway.sol
  lines:
  - 62
  - 65
  has: function setMintingSigner(address newMintingSigner) external onlyOwner {
  says: the owner replaces the minting signer
  for:
  - action
  - evidence-1
  - justification
- id: giveaway-1
  call: '0x4f74836da928668431c7d353fc8a1bd8041bc7f0'
  fn: giveaways(uint256)(address,uint256,uint256,bool)
  args:
  - '1'
  is:
  - '0xA0c38108bBB0F5f2fB46a2019D7314Cce38f3f22'
  - 0
  - 500
  - true
  says: giveaway 1 needs a proof
  for:
  - what
- id: signer
  call: '0x4f74836da928668431c7d353fc8a1bd8041bc7f0'
  fn: mintingSigner()(address)
  is: '0x24183be0440409EbcD1c70260D98ab1268E36AC4'
  says: the stored minting signer
  for:
  - what
- id: signer-code
  code: '0x24183be0440409ebcd1c70260d98ab1268e36ac4'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x24183be0440409ebcd1c70260d98ab1268e36ac4'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - what
- id: owner
  call: '0x4f74836da928668431c7d353fc8a1bd8041bc7f0'
  fn: owner()(address)
  is: '0xbC821c1b211FC71a2C9951E385dBbeF15D6F105F'
  says: the owner that can call setMintingSigner
  for:
  - action
  - justification
- id: owner-code
  code: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  is: 10
  says: the owner key has sent 10 transactions
  for:
  - action
  - justification
- id: active-guard
  source: '0xc638e5bfa01952524c72413746b4e2710597eb40'
  file: contracts/giveaway/ArcadeGiveaway.sol
  line: 149
  has: 'require(claiming.active, "Giveaway: CLAIMING_NOT_ACTIVE");'
  says: every claim requires the claiming's active flag
  for:
  - what
- id: claimings-1
  call: '0x4f74836da928668431c7d353fc8a1bd8041bc7f0'
  fn: getClaimings(uint256)((address,uint256,uint256,bool)[])
  args:
  - '1'
  is:
  - - '0xc75b1dc0058C5fbD051349119A9a26A6566aA5De'
    - 1
    - 1
    - true
  - - '0xc75b1dc0058C5fbD051349119A9a26A6566aA5De'
    - 2
    - 1
    - true
  - - '0xc75b1dc0058C5fbD051349119A9a26A6566aA5De'
    - 3
    - 1
    - true
  says: giveaway 1's three claimings read active true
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
- who: r-0x4f74836d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: the link goes to the proxy address''s #code page (proxy source); it should link the
    implementation 0xc638e5bfa01952524c72413746b4e2710597eb40#code where _verifySignature and setMintingSigner are
    (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the proxy''s stored minting signer has no code and has sent no transactions,
    and its owner can replace it with setMintingSigner; reopened after a reviewer found the claim path''s state
    unread; the author added the read of giveaway 1''s claimings and states only the read values, so no new refuter
    was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (ArcadeGiveaway.sol:195-202) compares the ECDSA recovery with mintingSigner, read as a no-code nonce-0 account; setMintingSigner (62-65) is onlyOwner."
  claims: "bf6c0b71f1d1e5218243af06ca9839cb31bc2bedd8db4716241ef5ec739f50c9"
related: []
---

## What happens

Claims for a giveaway that needs a proof pass only if the signature recovers to the stored minting signer. A signer whose account takes real code stops matching. The signer account has no code and has sent nothing. A claim needs its claiming's active flag; giveaway 1's three claimings read true.

## Evidence

- [_verifySignature in the implementation](https://etherscan.io/address/0xc638e5bfa01952524c72413746b4e2710597eb40#code) recovers the signer and compares it with mintingSigner, which the owner sets with setMintingSigner.

## Reviewer notes

### Mechanism

The implementation's _verifySignature (lines 195-202) recovers the signer from the signature with ECDSA and returns whether it equals mintingSigner; claimWithProof (line 221 to 227) requires that and the giveaway's needsProof flag (line 231). setMintingSigner (onlyOwner) replaces the signer. At the block the proxy's giveaway 1 reads needsProof true, mintingSigner reads an account with no code and nonce 0, and owner reads an account with no code and nonce 10.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: _verifySignature (lines 195-202) is the whole signature check and compares only the ECDSA recovery with mintingSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
