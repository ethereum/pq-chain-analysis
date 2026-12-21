---
id: galakticgang-f4cd7e65-rotate-signer-before-migrating
format: 2
title: Galaktic Gang whitelist signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The mint signer is the owner; the owner can hand it over, and the signed mint is closed at the supply
  cap.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  name: GalakticGang
  code: verified
  code_url: https://etherscan.io/address/0x9bb8cfc298b5551c68b9b13c437d6b4d959f649e#code
  proxy_of: '0x9bb8cfc298b5551c68b9b13c437d6b4d959f649e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfe9c68190d6db940d124f680eabdeb0c23c71752'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0x9bb8cfc298b5551c68b9b13c437d6b4d959f649e'
  file: contracts/GalakticGang.sol
  lines:
  - 85
  - 88
  has: ECDSAUpgradeable.recover(messageHash, signature) == owner()
  says: whitelistMint requires the recovered signer to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  fn: owner()(address)
  args: []
  is: '0x8fC83d5dB716d2ED579e1aB07473512BE259E78a'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x8fc83d5db716d2ed579e1ab07473512be259e78a'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x8fc83d5db716d2ed579e1ab07473512be259e78a'
  min: 101
  says: the owner has sent at least 101 transactions
  for:
  - what
- id: xfer
  source: '0x9bb8cfc298b5551c68b9b13c437d6b4d959f649e'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 67
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: only the owner can name a new owner
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  fn: totalSupply()(uint256)
  args: []
  is: '5555'
  says: 5555 are minted
  for:
  - justification
  - what
- id: cap
  call: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  fn: MAX_SUPPLY()(uint256)
  args: []
  is: '5475'
  says: the mint cap is 5475
  for:
  - justification
  - what
- id: capsrc
  source: '0x9bb8cfc298b5551c68b9b13c437d6b4d959f649e'
  file: contracts/GalakticGang.sol
  line: 75
  has: 'require(totalSupply() < MAX_SUPPLY, ''Mint: All tokens minted'');'
  says: whitelistMint refuses once supply reaches the cap
  for:
  - evidence-1
  - justification
  - what
- id: wlstart
  call: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  fn: whitelistStart()(uint256)
  args: []
  is: '1639540800'
  says: whitelist start time
  for:
  - notes
- id: name
  call: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  fn: name()(string)
  args: []
  is: Galaktic Gang
  says: the token's name
  for:
  - name
- id: implslot
  storage: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009bb8cfc298b5551c68b9b13c437d6b4d959f649e'
  says: the proxy runs this implementation
  for:
  - proxy_of
- id: adminslot
  storage: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000fe9c68190d6db940d124f680eabdeb0c23c71752'
  says: the proxy admin
  for:
  - admin
  - upgradeable
  - what
- id: upg
  source: '0xf4cd7e65348deb24e30dedee639c4936ae38b763'
  file: contracts/proxy/AdminUpgradeabilityProxy.sol
  line: 88
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can change the implementation
  for:
  - upgradeable
  - what
- id: proxyowner
  call: '0xfe9c68190d6db940d124f680eabdeb0c23c71752'
  fn: owner()(address)
  args: []
  is: '0x058D55E9BDBDc42637f9fAc4f4F86D7002D5CD4C'
  says: who owns the proxy admin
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
- who: r-f4cd7e65, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy of an NFT whose whitelistMint requires an ECDSA signature recovering to owner() (no code);
    transferOwnership replaces it. The mint is closed today (5555 minted against a 5475 cap); only a proxy upgrade
    could reopen it (the proxy admin''s owner is a live account); the card does not argue the counter only increases.
    PQ-17, INFORMATIONAL (was LOW). No reader corrections; refuter agreed, no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: whitelistMint requires recover()==owner() (GalakticGang.sol:85-88); owner has no code; supply 5555 >= constant MAX_SUPPLY 5475 (line 27) closes the mint, no burn or cap setter."
  claims: "15f28582a200ccdf2289d28fa1fcb8333ea5d25ef9dbb54c1dde3eb5bfdb36ff"
related: []
---

## What happens

The whitelist mint accepts a buyer when an ECDSA signature recovers to the contract's current owner. That owner is an account with no code. If it takes real code, its signature stops counting. The mint is closed today: 5555 minted against a 5475 cap. Only a proxy upgrade could reopen it.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x9bb8cfc298b5551c68b9b13c437d6b4d959f649e#code) requires the signature to recover to the owner and supply below the cap.
- [transferOwnership](https://etherscan.io/address/0x9bb8cfc298b5551c68b9b13c437d6b4d959f649e#code) lets the owner name a new owner.

## Reviewer notes

### Mechanism

sig: whitelistMint compares the ECDSA recovery with owner(). xfer: transferOwnership is owner-only. ownercode/ownernonce: the owner has no code and has sent transactions. supply/cap/capsrc: supply is above the cap, so the mint refuses. upg/adminslot/proxyowner: only the proxy admin can swap the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: sig shows a plain ECDSA recovery with no other branch.
- Ruled out: start time: wlstart reads 1639540800; supply is what closes the mint.
- Ruled out: reopen: a new implementation by the proxy admin (proxyowner, upg) would be a different contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
