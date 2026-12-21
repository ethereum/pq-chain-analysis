---
id: artistproxy-ed20be8f-rotate-signer-before-migrating
format: 2
title: BrainDrops anti-bot mint stops if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a set signing key moves to real code; a whitelisted account can replace it
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  name: ArtistProxy
  code: verified
  code_url: https://etherscan.io/address/0xed20be8fd0addbc4af850a3309893b3b499f802a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x314adc3d43b1dd7b40bb8b51e38a576cbb5a7b4e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a signing key that stays a plain account, and replace it with setSigningAddress before that account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  file: contracts/ArtistProxy.sol
  line: 146
  has: address signer = message.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  file: contracts/ArtistProxy.sol
  line: 147
  has: require(signer == signingAddress, "Invalid signature");
  says: the recovered address must equal the stored signingAddress
  for:
  - evidence-1
  - justification
  - what
- id: mintpath
  source: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  file: contracts/ArtistProxy.sol
  lines:
  - 152
  - 161
  has: _validateServerSignedMessage(message, signature, _projectId);
  says: mintForServerSigned checks the signature before minting through BrainDrops
  for:
  - evidence-1
  - what
- id: setter
  source: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  file: contracts/ArtistProxy.sol
  lines:
  - 76
  - 78
  has: function setSigningAddress(address _signingAddress) public onlyWhitelisted {
  says: a whitelisted account replaces the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wl
  source: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  file: contracts/ArtistProxy.sol
  line: 67
  has: require(braindrops.isWhitelisted(msg.sender), "Only whitelisted");
  says: the whitelist is BrainDrops' own
  for:
  - what
- id: zerorec
  source: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: recover never returns the zero address, so an unset key matches nothing
  for:
  - what
- id: signer
  call: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  fn: signingAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the signing key is unset at the block
  for:
  - evidence-2
  - what
- id: bdaddr
  call: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  fn: braindrops()(address)
  is: '0xdfde78d2baec499fe18f2be74b6c287eed9511d7'
  says: the token contract this one mints through
  for:
  - what
- id: bdname
  call: '0xdfde78d2baec499fe18f2be74b6c287eed9511d7'
  fn: name()(string)
  is: BrainDrops
  says: the token contract is named BrainDrops
  for:
  - what
- id: setcall
  call: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  data: '0x31beb6050000000000000000000000000000000000000000000000000000000000000001'
  from: '0x314adc3d43b1dd7b40bb8b51e38a576cbb5a7b4e'
  is: 0x
  says: a whitelisted account can call setSigningAddress at the block
  for:
  - action
  - justification
  - what
- id: iswl
  call: '0xdfde78d2baec499fe18f2be74b6c287eed9511d7'
  fn: isWhitelisted(address)(bool)
  args:
  - '0x314adc3d43b1dd7b40bb8b51e38a576cbb5a7b4e'
  is: true
  says: 0x314adc3d is whitelisted on BrainDrops
  for:
  - what
- id: wlcode
  code: '0x314adc3d43b1dd7b40bb8b51e38a576cbb5a7b4e'
  is: delegation
  says: the whitelisted account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: used
  call: '0xed20be8fd0addbc4af850a3309893b3b499f802a'
  fn: projectIdToProjectActivated(uint256)(bool)
  args:
  - 5
  is: true
  says: projects are activated here, so the contract is in use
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
- who: r-ed20be8f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: BrainDrops ArtistProxy anti-bot mint checks a signing address that a whitelisted
    account sets with setSigningAddress; anti-bot is off (dormant). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c6b7f592150afdd758995d583d97fa209137b0da952b24dce9f581ee7b85b322"
related: []
---

## What happens

Its anti-bot mint of BrainDrops tokens needs a message signed by one stored key, checked with ECDSA. That key is unset at the block, so this path is off; a whitelisted BrainDrops account can set one. A key whose account has real code would not count; an EIP-7702 delegation still does.

## Evidence

- [mintForServerSigned](https://etherscan.io/address/0xed20be8fd0addbc4af850a3309893b3b499f802a#code) recovers the signer with ECDSA and requires it to equal signingAddress, which setSigningAddress replaces.
- [signingAddress](https://etherscan.io/address/0xed20be8fd0addbc4af850a3309893b3b499f802a#readContract) is the zero address at the block.

## Reviewer notes

### Mechanism

mintForServerSigned (ArtistProxy.sol, lines 152-162) requires the project's anti-bot flag, then _validateServerSignedMessage (lines 140-150) checks the caller has not used it, that the message is the personal-sign prefix over the caller's address, recovers the signer with OpenZeppelin ECDSA (line 146) and requires it to equal signingAddress (line 147), then calls BrainDrops mint. signingAddress is set by setSigningAddress (lines 76-78), guarded by onlyWhitelisted, which asks BrainDrops isWhitelisted(msg.sender). At the block signingAddress is zero; OpenZeppelin's recover reverts when ecrecover returns zero (ECDSA.sol lines 170-172), so no signature passes today. 0x314adc3d is whitelisted on BrainDrops, holds an EIP-7702 delegation, and an eth_call of setSigningAddress from it succeeds, so the path can be reopened with a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _validateServerSignedMessage has none (lines 140-150).
- Ruled out: the path closed for good: the key is unset, but a whitelisted BrainDrops account can call setSigningAddress at the block (eth_call from 0x314adc3d succeeds; from another address it reverts with Only whitelisted).
- Ruled out: a rated finding: no fixed gas amount (OpenZeppelin ECDSA uses the ecrecover builtin with all gas) and no signature another party holds and relies on later; the other mint paths (mint, mintForHoldersOnly, mintForArtistsOnly, holder and burn mints) take no signature.
- Ruled out: the anti-bot flag: off for projects 0 to 40 read at the block; the artists set per project can toggle it on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
