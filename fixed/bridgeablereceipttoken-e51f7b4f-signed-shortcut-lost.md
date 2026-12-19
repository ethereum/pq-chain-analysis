---
id: bridgeablereceipttoken-e51f7b4f-signed-shortcut-lost
format: 2
title: Token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe51f7b4fa91864eca49a4d04278028922991f831'
  name: BridgeableReceiptToken
  code: verified
  code_url: https://etherscan.io/address/0x691384fd8541d19714ff67dbee4e67829f1bdccf#code
  proxy_of: '0x691384fd8541d19714ff67dbee4e67829f1bdccf'
  copies: 1
  upgradeable: 'yes'
  admin: '0x629559a0e13f92c27333a5558e786dc5eff73630'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: source
checks:
- id: recover
  source: '0x691384fd8541d19714ff67dbee4e67829f1bdccf'
  file: contracts/BridgeableReceiptToken.sol
  line: 4246
  has: address signer = ecrecover(hash, v, r, s);
  says: permit's signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x691384fd8541d19714ff67dbee4e67829f1bdccf'
  file: contracts/BridgeableReceiptToken.sol
  lines:
  - 4138
  - 4139
  has: if (signer != holderAddr) revert InvalidSigner();
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-head
  source: '0x691384fd8541d19714ff67dbee4e67829f1bdccf'
  file: contracts/BridgeableReceiptToken.sol
  lines:
  - 4111
  - 4119
  has: ) external override nonReentrant {
  says: permit carries no pause, configured or lock modifier, only nonReentrant
  for:
  - what
- id: approve-src
  source: '0x691384fd8541d19714ff67dbee4e67829f1bdccf'
  file: contracts/BridgeableReceiptToken.sol
  lines:
  - 4454
  - 4458
  has: ifTokensNotLocked(msg.sender) returns (bool)
  says: approve sets the caller's own allowance by a direct call, refused only while the caller's tokens are locked
  for:
  - action
  - justification
  - what
- id: impl
  storage: '0xe51f7b4fa91864eca49a4d04278028922991f831'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000691384fd8541d19714ff67dbee4e67829f1bdccf'
  says: the proxy's EIP-1967 implementation is 0x691384fd…
  for:
  - evidence-2
- id: clone
  bytecode: '0x691384fd8541d19714ff67dbee4e67829f1bdccf'
  has: 363d3d373d3d3d363d73f1faf97c22c7592f77c7cdec6cf6edb84b950c405af43d82803e903d91602b57fd5bf3
  says: the implementation is an EIP-1167 clone of BridgeableReceiptToken at 0xf1faf97c…
  for:
  - evidence-2
- id: no1271
  bytecode: '0xf1faf97c22c7592f77c7cdec6cf6edb84b950c40'
  has: 1626ba7e
  absent: true
  says: the logic never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0xf1faf97c22c7592f77c7cdec6cf6edb84b950c40'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - evidence-1
  - what
- id: domain
  call: '0xe51f7b4fa91864eca49a4d04278028922991f831'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  from: '0x000000000000000000000000000000000000dead'
  is: '0xa4f14a4720b2c09ebc47b09c448026f241e63f006e58120159a89bba76e847a6'
  says: 'the permit domain separator is set at this address: it was initialized'
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-e51f7b4f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this proxy runs BridgeableReceiptToken
    through clone 0x691384fd8541d19714ff67dbee4e67829f1bdccf; permit checks ECDSA only and approve stays open. Live:
    its domain is set. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (BridgeableReceiptToken.sol:4111-4146) recovers via ecrecover (4246), requires signer==holder (4139), no ERC-1271; approve (4454-4458) remains; domain set on node"
  claims: "9e5aa92b89185ea8665181f23e89c71de17b050ba8b8d5fc98b2a5709bb47df6"
related: []
---

## What happens

This token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction; its domain is set and it has no pause or lock. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and approve still works by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x691384fd8541d19714ff67dbee4e67829f1bdccf#code) recovers the signer with ecrecover, requires the holder named in the call, and never asks ERC-1271.
- [This proxy](https://etherscan.io/address/0xe51f7b4fa91864eca49a4d04278028922991f831#code) runs that code through a minimal clone, and its permit domain separator is set.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 implementation is an EIP-1167 clone of BridgeableReceiptToken, so that code runs in the proxy's storage. permit (lines 4111-4146) builds the EIP-712 digest from the stored domain separator and the holder's nonce, recovers it with ecrecover in _recover (4231-4250, low s only, zero rejected), requires the recovered address to equal the holder named in the call (4139), bumps the nonce and sets the allowance (4145). It has no ERC-1271 branch. Its guards are nonReentrant, the caller's deadline, the signature and the nonce; it has no pause, configured flag, lock or cap, and nothing an owner sets can close it. approve (4454-4458, then 1878-1882) sets the same allowance by a direct call. The owner's lockTokens makes approve, transfer and transferFrom refuse a locked holder (4333-4334); permit has no lock check, but a locked holder's tokens still cannot move by transferFrom. Under EIP-8151 a holder whose account has real code is not recovered, so its permits revert; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature or SignatureChecker, and the logic's bytecode holds neither 1626ba7e nor 0b135d3f.
- Ruled out: another recovery: the logic has one ecrecover, in _recover (line 4246), used only by permit.
- Ruled out: a stored or replaceable signer (PQ-17): the recovered address is compared with the holder named in the call; approve is the direct twin, so PQ-19.
- Ruled out: a dormant path: permit carries no pause, configured or lock modifier (line 4119), and the proxy's domain separator is set at the block, so it was initialized.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
