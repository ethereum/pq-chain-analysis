---
id: coliseum-812d64eb-rotate-signer-before-migrating
format: 2
title: Coliseum mints stop if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code; the owner can set a new signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x812d64eb8c76986f2997ae428f79e8073a78e580'
  name: Coliseum
  code: verified
  code_url: https://etherscan.io/address/0x812d64eb8c76986f2997ae428f79e8073a78e580#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a7c890856c1c7595e4b20c8f087250371a8b187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a separate signer key with setSignerAddress before the owner account, which is also the signer, moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x812d64eb8c76986f2997ae428f79e8073a78e580'
  file: contracts/Coliseum.sol
  line: 131
  has: return _signerAddress == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the signature is recovered with ECDSA and compared with the one stored signer
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x812d64eb8c76986f2997ae428f79e8073a78e580'
  file: contracts/Coliseum.sol
  line: 99
  has: require(_matchSigner(hash, _sig), "INVALID_SIGNER");
  says: mint reverts unless the signature matches the stored signer
  for:
  - evidence-1
  - what
- id: salegate
  source: '0x812d64eb8c76986f2997ae428f79e8073a78e580'
  file: contracts/Coliseum.sol
  line: 91
  has: require(saleStarted, "MINT_NOT_STARTED");
  says: mint needs the sale to be started
  for:
  - what
- id: sale
  call: '0x812d64eb8c76986f2997ae428f79e8073a78e580'
  fn: saleStarted()(bool)
  is: true
  says: the sale is started at the block
  for:
  - what
- id: setter
  source: '0x812d64eb8c76986f2997ae428f79e8073a78e580'
  file: contracts/Coliseum.sol
  lines:
  - 193
  - 196
  has: function setSignerAddress(address _signer) external onlyOwner {
  says: the owner can replace the stored signer with any nonzero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x812d64eb8c76986f2997ae428f79e8073a78e580'
  slot: '0x11'
  is: '0x0000000000000000000000004a7c890856c1c7595e4b20c8f087250371a8b187'
  says: the stored signer (_signerAddress, slot 17) is the owner's address
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x812d64eb8c76986f2997ae428f79e8073a78e580'
  fn: owner()(address)
  is: '0x4a7c890856c1c7595e4b20c8f087250371a8b187'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4a7c890856c1c7595e4b20c8f087250371a8b187'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x4a7c890856c1c7595e4b20c8f087250371a8b187'
  is: 56
  says: the owner and signer account has sent 56 transactions
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-812d64eb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): Coliseum mints only with a pass signed by the stored signer
    (slot 17), which is the owner''s own keyless account; the owner can setSignerAddress, and airdrop is owner-only
    for soulbound addresses. Sale open, 2 of 310 minted; holds /bin/bash, whose empty. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "b13e43b7a63039229a5876fe8acaa84ca61f758f17596129db429837ced1752c"
related: []
---

## What happens

Coliseum mints an NFT only with a pass signed by one stored ECDSA key, and its sale is open. That key is the owner's account. If it moves to real code, mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x812d64eb8c76986f2997ae428f79e8073a78e580#code) requires the pass to recover by ECDSA to the stored signer, which is the owner's address.
- setSignerAddress lets the [owner](https://etherscan.io/address/0x4a7c890856c1c7595e4b20c8f087250371a8b187), an account without code, replace the signer.

## Reviewer notes

### Mechanism

mint (lines 86-116) requires saleStarted, then builds keccak256(msg.sender, tier) and requires _matchSigner (line 99). _matchSigner (line 131) compares the stored _signerAddress with ECDSA.recover of the eth-signed hash; there is no ERC-1271 branch. setSignerAddress (lines 193-196, onlyOwner) replaces _signerAddress with any nonzero address. At the block storage slot 17 (_signerAddress) holds the owner's address 0x4a7c...b187, an account without code that has sent 56 transactions; saleStarted is true; totalSupply (tradeable mints) is 2. If that account takes real code, recover no longer returns it and every mint reverts with INVALID_SIGNER until the owner sets another signer; the owner calls setSignerAddress directly, without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _matchSigner uses ECDSA.recover only (line 131).
- Ruled out: a direct path for users: airdrop (lines 121-128) is owner-only and only for soulbound-listed addresses, so it does not replace mint for others.
- Ruled out: a dead or unset key: slot 17 holds the owner's address, an account without code with nonce 56; owner() returns the same address.
- Ruled out: a closed sale: saleStarted() returns true at the block.
- Ruled out: an upgrade path: no proxy slots, upgradeable no per the tool's facts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
