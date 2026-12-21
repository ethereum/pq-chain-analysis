---
id: keymanager-9a1f4309-rotate-signer-before-migrating
format: 2
title: Unlock key transfers stop if a locksmith account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a locksmith moves its account to real code; the owner can add a new locksmith first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a1f43090307034dbfbe2ba20320ce815ff046d4'
  name: KeyManager
  project: unlock-protocol
  code: verified
  code_url: https://etherscan.io/address/0x1d135f35fbae00f943b893627ee6440658c91ed9#code
  proxy_of: '0x1d135f35fbae00f943b893627ee6440658c91ed9'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa2d9bc1ffc560cc6f21ac09e317a3186ac1b1db8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new locksmith with addLocksmith, and remove the old one, before a locksmith's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1d135f35fbae00f943b893627ee6440658c91ed9'
  file: contracts/KeyManager.sol
  line: 63
  has: address signer = ECDSAUpgradeable.recover(hash, transferCode);
  says: transfer recovers the signer of the transfer code with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x1d135f35fbae00f943b893627ee6440658c91ed9'
  file: contracts/KeyManager.sol
  lines:
  - 65
  - 67
  has: if (!locksmiths[signer]) {
  says: transfer reverts unless the recovered signer is a listed locksmith
  for:
  - evidence-1
  - justification
  - what
- id: lend
  source: '0x1d135f35fbae00f943b893627ee6440658c91ed9'
  file: contracts/KeyManager.sol
  line: 69
  has: return IPublicLockForKeyManager(lock).lendKey(owner, msg.sender, token);
  says: a valid code lends the key from its owner to the caller
  for:
  - what
- id: add
  source: '0x1d135f35fbae00f943b893627ee6440658c91ed9'
  file: contracts/KeyManager.sol
  lines:
  - 75
  - 77
  has: function addLocksmith(address _locksmith) public onlyOwner {
  says: only the owner adds a locksmith
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x1d135f35fbae00f943b893627ee6440658c91ed9'
  file: contracts/KeyManager.sol
  lines:
  - 83
  - 85
  has: function removeLocksmith(address _locksmith) public onlyOwner {
  says: only the owner removes a locksmith
  for:
  - action
  - evidence-2
- id: owner
  call: '0x9a1f43090307034dbfbe2ba20320ce815ff046d4'
  fn: owner()(address)
  is: '0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9'
  says: the owner that can add and remove locksmiths
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: required
  call: '0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9'
  fn: required()(uint256)
  is: '4'
  says: the owner multisig needs 4 confirmations
  for:
  - evidence-2
- id: added
  logs: '0x9a1f43090307034dbfbe2ba20320ce815ff046d4'
  topic: '0xc0525edd581a775612600892cf1f311c3e4f1c5ff871b5786b64097b3e824353'
  from: 16494187
  to: 16494188
  count: 2
  says: two LocksmithAdded events right after deployment
  for:
  - notes
- id: ls1
  call: '0x9a1f43090307034dbfbe2ba20320ce815ff046d4'
  fn: locksmiths(address)(bool)
  args:
  - '0x22c095c69c38b66afaad4efd4280d94ec9d12f4c'
  is: 'true'
  says: 0x22c0…2f4c is a listed locksmith
  for:
  - notes
- id: ls1code
  code: '0x22c095c69c38b66afaad4efd4280d94ec9d12f4c'
  is: empty
  says: locksmith 0x22c0…2f4c has no code
  for:
  - notes
- id: ls2
  call: '0x9a1f43090307034dbfbe2ba20320ce815ff046d4'
  fn: locksmiths(address)(bool)
  args:
  - '0x903073735bb6fdb802bd3cdd3b3a2b00c36bc2a9'
  is: 'true'
  says: 0x9030…c2a9 is a listed locksmith
  for:
  - notes
- id: ls2code
  code: '0x903073735bb6fdb802bd3cdd3b3a2b00c36bc2a9'
  is: empty
  says: locksmith 0x9030…c2a9 has no code
  for:
  - notes
- id: team
  source: '0x1d135f35fbae00f943b893627ee6440658c91ed9'
  file: contracts/KeyManager.sol
  line: 17
  has: hello@unlock-protocol.com
  says: the verified source names Unlock Protocol as its security contact
  for:
  - project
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
- who: r-9a1f4309, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if a locksmith moves its account to code, and the owner multisig
    can add another with addLocksmith; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transfer recovers via ECDSA and requires locksmiths[signer] (KeyManager.sol:63-67); owner-only addLocksmith/removeLocksmith (75-86); owner is a live 4-of-8 multisig"
  claims: "e858dfdf0c76ec529b82fce9c7389744dff3879169a78ab4fa24a16e5dd07a87"
related: []
---

## What happens

Unlock's KeyManager lends a membership key to the caller only with a transfer code signed by a locksmith, a key the owner lists. If a locksmith moves its account to real code, its codes are refused until the owner adds another locksmith; an EIP-7702 delegation keeps working.

## Evidence

- [transfer](https://etherscan.io/address/0x1d135f35fbae00f943b893627ee6440658c91ed9#code) recovers the code's signer with ECDSA and reverts unless it is a listed locksmith.
- The [owner](https://etherscan.io/address/0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9), a multisig needing 4 confirmations, adds and removes locksmiths.

## Reviewer notes

### Mechanism

The proxy runs KeyManager (implementation 0x1d135f35, EIP-1967 slot). transfer (KeyManager.sol lines 38-70) checks the deadline, builds an EIP-712 hash of (lock, token, owner, deadline), recovers the signer with ECDSAUpgradeable.recover (line 63) and reverts NOT_AUTHORIZED unless locksmiths[signer] is true (lines 65-67), then calls lendKey(owner, msg.sender, token) on the lock. Under EIP-8151 a locksmith whose account has real code no longer recovers, so its codes revert. addLocksmith and removeLocksmith (lines 75-86) are onlyOwner; owner() is 0xa39b44c4, a multisig contract with required() = 4. Two locksmiths were added at block 16,494,188 (0x22c095c6, 0x90307373); both are still listed and both have no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for locksmiths: transfer has none (lines 63-67).
- Ruled out: a second signed path in this contract: transfer is the only function that lends keys (lines 38-70); a lock's own managers can still act on the lock directly, outside this contract.
- Ruled out: a break with nobody migrating: the recovery goes through the library with all gas; no fixed gas amount in the source.
- Ruled out: a dead owner: owner() is a live multisig contract with 8 owners and 4 required confirmations.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
