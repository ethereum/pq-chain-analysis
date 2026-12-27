---
id: offchainresolver-aa8765f6-rotate-signer-before-migrating
format: 2
title: ENS resolver rejects its gateway's answers if the signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa8765f6cae09fede368905e3e9c9298e5c55628'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xaa8765f6cae09fede368905e3e9c9298e5c55628#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8229690d22a03929835be30ed2a6f7a6f9a6df50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xaa8765f6cae09fede368905e3e9c9298e5c55628'
  file: src/OffchainResolver.sol
  lines:
  - 114
  - 117
  has: address recovered = ecrecover(
  says: resolveWithProof recovers the gateway's signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xaa8765f6cae09fede368905e3e9c9298e5c55628'
  file: src/OffchainResolver.sol
  line: 119
  has: require(recovered == signerAddress, "invalid signature");
  says: the recovered address must equal the stored signer, else the answer is refused
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xaa8765f6cae09fede368905e3e9c9298e5c55628'
  file: src/OffchainResolver.sol
  lines:
  - 130
  - 133
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner replaces the stored signer, owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xaa8765f6cae09fede368905e3e9c9298e5c55628'
  file: src/OffchainResolver.sol
  line: 31
  has: require(msg.sender == owner, "not owner");
  says: owner-only functions check the caller, not a signature
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xaa8765f6cae09fede368905e3e9c9298e5c55628'
  fn: owner()(address)
  is: '0x8229690d22a03929835be30ed2a6f7a6f9a6df50'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xaa8765f6cae09fede368905e3e9c9298e5c55628'
  fn: signerAddress()(address)
  is: '0x8229690d22a03929835be30ed2a6f7a6f9a6df50'
  says: the stored signer is the owner's own address
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0x8229690d22a03929835be30ed2a6f7a6f9a6df50'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x8229690d22a03929835be30ed2a6f7a6f9a6df50'
  is: 43
  says: the signer and owner account has sent 43 transactions, so it is live
  for:
  - notes
- id: url
  call: '0xaa8765f6cae09fede368905e3e9c9298e5c55628'
  fn: gatewayURLs(uint256)(string)
  args:
  - 0
  is: https://gateway.ensub.org/lookup/{sender}/{data}
  says: the off-chain gateway the resolver points clients to
  for:
  - what
- id: set
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0x9548b253d5c2c63905c3b5df0257bf3f343582d80f4a993423664a9e09d1e980'
  from: 24911356
  to: 24911356
  has: aa8765f6cae09fede368905e3e9c9298e5c55628
  says: the ENS registry set this resolver for one name
  for:
  - what
- id: moved
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x9548b253d5c2c63905c3b5df0257bf3f343582d80f4a993423664a9e09d1e980'
  is: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  says: the registry names another resolver for that name at the block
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
- who: r-aa8765f6, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the checks show only that one name, set to this resolver in block 24,911,356, now uses
    another resolver; nothing shows it was the only name, so the sentence should say ''An ENS name once set to it
    now uses another resolver'' or drop ''the one'' (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The refuter''s one objection is fixed: the card no longer says that only one ENS name ever used this
    resolver'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof needs the stored signer; the live owner replaces it; the registry shows the name moved to another resolver: PQ-17, INFORMATIONAL."
  claims: "73323072adbfc993e988ed001b693ee3ea155958a2314fedec3e86cc05f67379"
related: []
---

## What happens

This ENS resolver accepts a name's records from its off-chain gateway only when they carry an ECDSA signature of one stored signer key. If that key's account takes real code, every answer is refused; an EIP-7702 delegation keeps working. An ENS name once set to it now uses another resolver.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xaa8765f6cae09fede368905e3e9c9298e5c55628#code) recovers the gateway's signature with ecrecover and requires it to equal the stored signer.
- The [owner](https://etherscan.io/address/0x8229690d22a03929835be30ed2a6f7a6f9a6df50), which is also the signer, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

resolve (lines 53-77) reverts with OffchainLookup pointing at the stored gateway URL. The client then calls resolveWithProof (lines 82-121), a view function: it decodes (result, expires, sig), requires expires not passed, rebuilds the 0x1900 hash over this address, expires and the hashes of extraData and result, recovers the signer with ecrecover over the eth_sign prefix, and requires recovered == signerAddress (line 119). setSigner (lines 130-133, onlyOwner by msg.sender) replaces signerAddress. At block 26,438,999 signerAddress and owner are the same address 0x8229...df50, an account with no code and nonce 43; the gateway URL is https://gateway.ensub.org/lookup/{sender}/{data}. The contract holds no ETH and none of the priced tokens, and moves no funds: it only answers name lookups.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: resolveWithProof has none (lines 114-119 compare the ecrecover result only).
- Ruled out: a rated issue that breaks with nobody migrating: the recovery uses the plain ecrecover builtin with all gas forwarded, no fixed gas amount.
- Ruled out: a key that is unset or already a contract: signerAddress is 0x8229...df50, which has no code at the block (nonce 43).
- Ruled out: an owner nobody can reach: owner() is the same live account (nonce 43), so setSigner can be called.
- Ruled out: a name that uses it now: one name's registry entry was ever set to this resolver (NewResolver logs of the ENS registry, XATU, blocks 12,000,000 to 26,720,000), and at the block the registry names another resolver for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
