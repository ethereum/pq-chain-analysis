---
id: willitrain-c53a6fb0-rotate-signer-before-migrating
format: 2
title: "WillItRain mints stop if the mint signer's account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the mint signer's account takes real code; the owner can set another signer first."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  name: "WillItRain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda#code
  proxy_of:
  copies: 1
  family: "0x3b1a4da0e734ba534f30e80385eb7c0b4d12cdfc7fd95bb5b43d39521708f32c"
  upgradeable: "no"
  admin: "0x0f16dd08f362102938385544a9ea678a2d2fe764"
value:
  usd: 28
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Replace the mint signer with setMintSigner before its account takes real code."
evidence_level: "source"
checks:
- id: mint-recover
  source: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  file: contracts/WillItRain.sol
  lines: [86, 87]
  has: "require(err == ECDSA.RecoverError.NoError && got == mintSigner, \"Bad signature\");"
  says: every mint carries a signed price quote that must recover to the stored mintSigner
  for: [what, evidence-1]
- id: signer-set
  source: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  file: contracts/WillItRain.sol
  line: 107
  has: "function setMintSigner(address v) external onlyOwner { mintSigner = v; }"
  says: the owner rotates the mint signer
  for: [evidence-1, justification, action]
- id: signer
  call: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  fn: mintSigner()(address)
  is: "0x7e2436904f378aeaf63ab20914ea7cc091a75004"
  says: the stored mint signer at the block
  for: [what, notes]
- id: signer-plain
  code: "0x7e2436904f378aeaf63ab20914ea7cc091a75004"
  is: empty
  says: the mint signer is a plain account today, so its signatures recover
  for: [justification, notes]
- id: owner-plain
  code: "0x0f16dd08f362102938385544a9ea678a2d2fe764"
  is: empty
  says: the owner is a plain account that can call setMintSigner and setPaused itself
  for: [justification, action, notes]
- id: paused
  call: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for: [what, evidence-1, notes]
- id: unpause
  source: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  file: contracts/WillItRain.sol
  line: 105
  has: "function setPaused(bool v) external onlyOwner { paused = v; }"
  says: the owner can resume minting
  for: [what, notes]
- id: print-path
  source: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  file: contracts/WillItRain.sol
  lines: [71, 76]
  has: "require(ownerOf(tokenId) == msg.sender, \"Not the owner\");"
  says: a print order for a minted token checks the token's holder and no signature
  for: [what]
- id: prints-open
  call: "0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda"
  fn: printsOpen()(bool)
  is: true
  says: print orders are open at the block
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _mintSeed requires ECDSA.tryRecover to the stored mintSigner (contracts/WillItRain.sol:86-87); setMintSigner and setPaused are the plain-account owner's; paused but resumable"
  claims: "dc54991de333c465c6d2e6f1419e512619b7cba1d6cf87c088e0cc8cd4f2eeef"
related: []
---

## What happens

This NFT drop mints only against a price quote its stored mint signer signs with ECDSA. Minting is paused today and the owner can resume it. A signer whose account takes real code is no longer recovered, so mints stop until the owner sets another; print orders for minted tokens need no signature.

## Evidence

- [_mintSeed](https://etherscan.io/address/0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda#code) requires the mint signer's signature over the buyer, seed, price and expiry; [setMintSigner](https://etherscan.io/address/0xc53a6fb0973fad5d34db0b3f0c67da5551b78eda#code) lets the owner replace it. Minting is paused today.

## Reviewer notes

### Mechanism

_mintSeed hashes the EIP-712 MINT_TYPEHASH digest over the sender, seed, price and expiry, and requires ECDSA.tryRecover to return the stored mintSigner; the mint also gates on msg.sender == tx.origin (under EIP-8141 a migrated account sends its own frame transaction and is tx.origin, so the gate keeps working for it and only locks out a relay), a blocklist and the supply cap. setMintSigner (onlyOwner) rotates the key. At the block minting is paused (setPaused, onlyOwner, resumes it), the mint signer 0x7e243690… has no code and nonce 0 (presumed live), and print orders are open; orderPrint checks only the token's holder. Under EIP-8151 a mint signer whose account has real code is not recovered, and every mint reverts Bad signature until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 350 of the post-snapshot rows (#465 scan, #527 file, task #535), family `3b1a4da0`, 1 address of the sweep runs this code.
- Confirmer, at the block: owner 0x0f16dd08… has no code and nonce 18; pendingOwner is zero; totalMinted 1 of 1,001. The verified source has no ERC-1271 call and writes mintSigner only in the constructor and setMintSigner.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the card now says minting is paused at the block and the owner can resume it; title no longer says the signer rotates on its own; action starts with a verb; checks added for the stored signer and its empty code, the owner's empty code, paused, setPaused, and the open print path that the card states.
