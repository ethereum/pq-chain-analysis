---
id: rwax-28f0634c-rotate-signer-before-migrating
format: 2
title: RWAX airdrop claims stop if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28f0634c3f99abca688d074b1628adc7028bcfc6'
  name: RWAX
  code: verified
  code_url: https://etherscan.io/address/0xe29e5996026ba33478b2eb31464b0d777de63a1b#code
  proxy_of: '0xe29e5996026ba33478b2eb31464b0d777de63a1b'
  copies: 2
  family: 2ffedc0d96c58e12a1038ba9e9964fda
  upgradeable: 'yes'
  admin: '0xd28bc3a6db382076c82d75689d2127e125834dcd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier with setVerifier before the verifier key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe29e5996026ba33478b2eb31464b0d777de63a1b'
  file: src/RWAX.sol
  lines:
  - 60
  - 62
  has: address signer = ECDSA.recover(
  says: ogAirdrop recovers the claim's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe29e5996026ba33478b2eb31464b0d777de63a1b'
  file: src/RWAX.sol
  line: 63
  has: 'require(signer == verifier, "RWAX: invalid signature");'
  says: the recovered signer must equal the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xe29e5996026ba33478b2eb31464b0d777de63a1b'
  file: src/RWAX.sol
  line: 64
  has: _mint(_msgSender(), amount);
  says: a valid claim mints tokens to the caller
  for:
  - what
- id: setter
  source: '0xe29e5996026ba33478b2eb31464b0d777de63a1b'
  file: src/RWAX.sol
  lines:
  - 69
  - 72
  has: function setVerifier(address verifier_) public {
  says: setVerifier, callable by owner(), replaces the verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0x28f0634c3f99abca688d074b1628adc7028bcfc6'
  fn: verifier()(address)
  is: '0x14eae57c95d1106f5c81e5fce69a99c17bf79192'
  says: the verifier key at the block
  for:
  - what
- id: vcode
  code: '0x14eae57c95d1106f5c81e5fce69a99c17bf79192'
  is: empty
  says: the verifier key has no code at the block
  for:
  - notes
- id: owner
  call: '0x28f0634c3f99abca688d074b1628adc7028bcfc6'
  fn: owner()(address)
  is: '0x2b89ff405df874f936f98951db47ececfa37dab9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x2b89ff405df874f936f98951db47ececfa37dab9'
  is: 2
  says: the owner is an account that has sent transactions
  for:
  - action
- id: cap
  call: '0x28f0634c3f99abca688d074b1628adc7028bcfc6'
  fn: maxTotalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the supply cap
  for:
  - what
- id: supply
  call: '0x28f0634c3f99abca688d074b1628adc7028bcfc6'
  fn: totalSupply()(uint256)
  is: '8465011360000000000000000000'
  says: the supply at the block, below the cap
  for:
  - what
- id: paowner
  call: '0xd28bc3a6db382076c82d75689d2127e125834dcd'
  fn: owner()(address)
  is: '0x2b89ff405df874f936f98951db47ececfa37dab9'
  says: the same account owns the ProxyAdmin
  for:
  - notes
- id: selfbal
  call: '0x28f0634c3f99abca688d074b1628adc7028bcfc6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28f0634c3f99abca688d074b1628adc7028bcfc6'
  is: '0'
  says: the token holds none of itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-28f0634c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: RWAX ogAirdrop mints only on the stored verifier''s ECDSA signature; the live
    owner can replace it with setVerifier; claims open below the cap; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ogAirdrop (src/RWAX.sol:56-66) requires the ECDSA-recovered signer to equal the stored verifier; setVerifier (69-72) lets owner() replace it; supply 8.465e27 is below the 1e28 cap."
  claims: "8eecc0857a0b979d1a8dd008d6942a11f68eb2b0270aecbefad160209498d495"
related: []
---

## What happens

RWAX mints its token to a claimant through ogAirdrop when one stored verifier key has signed the claim with ECDSA. If that key's account moves to real code, claims stop; an EIP-7702 delegation keeps working. The supply is below its cap, so claims are open, and the owner can set a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0xe29e5996026ba33478b2eb31464b0d777de63a1b#code) recovers the claim's signer with ECDSA and requires it to equal the stored verifier.
- The [owner](https://etherscan.io/address/0x2b89ff405df874f936f98951db47ececfa37dab9) can replace the verifier with setVerifier.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy running RWAX. ogAirdrop (RWAX.sol 56-66) checks the nonce is unused and that totalSupply plus amount stays below maxTotalSupply, recovers the signer of the eth_sign hash of (caller, amount, nonce) with OpenZeppelin ECDSA.recover, requires it to equal the stored verifier (line 63) and mints amount to the caller. Under EIP-8151 the recovery returns nothing for an account with real code, so claims fail while the verifier's account has real code. setVerifier (lines 69-72) lets owner() replace the verifier; owner() is the VestingWallet beneficiary set at initialize, an EOA at the block with nonce 2, which also owns the ProxyAdmin. At the block the verifier is an EOA with no code and nonce 0, and totalSupply (8.465e27) is below maxTotalSupply (1e28).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a verifier with code: ogAirdrop has none (RWAX.sol 56-66).
- Ruled out: a break with nobody migrating: ECDSA.recover calls the precompile through Solidity with all gas forwarded; no fixed gas amount.
- Ruled out: a closed path: totalSupply is below maxTotalSupply at the block and setVerifier can change the key, so claims are open.
- Ruled out: a second mint path for the same claims: nftAirdrop mints by NFT ownership, a different allocation, not a replacement for signed claims.
- Ruled out: ERC-20 permit on this token is a separate issue (signed shortcut for holders) and is not this card's.
- Ruled out: holdings: value 0 at the block and the token holds none of itself; the row's second copy of the proxy code was not identified (no entry in copies_at_block for the implementation), so the card covers this address only.
- Ruled out: use: whether anyone has called ogAirdrop recently was not read (needs logs); the card does not claim recent use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
