---
id: gen0rootupgradeable-8ce89c1b-signed-shortcut-lost
format: 2
title: Relayed calls stop for Genesis Bloodshed Bears holders with real-code accounts
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: the direct call replaces the relayed one, and a holder who stays on a 7702 delegation
  keeps that path.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7'
  name: Gen0RootUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x857205aad968731ecef14e448439d0e6d519ed21#code
  proxy_of: '0x857205aad968731ecef14e448439d0e6d519ed21'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6dd9f0b1e9dc750dbd540e5dd13a936c72208eaa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to call the token directly; the relayed path stops accepting
  their signatures.
evidence_level: source
checks:
- id: recover
  source: '0x857205aad968731ecef14e448439d0e6d519ed21'
  file: NativeMetaTransactionUpgradeable.sol
  lines:
  - 94
  - 102
  has: signer ==
  says: the relayed path compares ecrecover's answer with the user named in the call, and no other check stands
    beside it
  for:
  - action
  - evidence-1
  - what
- id: named-user
  source: '0x857205aad968731ecef14e448439d0e6d519ed21'
  file: NativeMetaTransactionUpgradeable.sol
  lines:
  - 38
  - 47
  has: verify(userAddress, metaTx
  says: the signature is verified against userAddress, the holder the relayer names, together with that holder's
    nonce
  for:
  - evidence-1
  - what
- id: inner-call
  source: '0x857205aad968731ecef14e448439d0e6d519ed21'
  file: NativeMetaTransactionUpgradeable.sol
  lines:
  - 59
  - 61
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the chosen function and the holder's address appended
  for:
  - what
- id: direct-sender
  source: '0x857205aad968731ecef14e448439d0e6d519ed21'
  file: ContextMixinUpgradeable.sol
  lines:
  - 9
  - 21
  has: sender = msg.sender;
  says: a direct call sees the real caller as the sender; only the contract's own inner call reads the appended
    address
  for:
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x857205aad968731ecef14e448439d0e6d519ed21'
  file: ERC721Upgradeable.sol
  lines:
  - 235
  - 240
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token for its owner or an approved caller directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: collection-live
  call: '0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7'
  fn: name()(string)
  is: Genesis Bloodshed Bears
  says: 'the proxy answers as the Genesis Bloodshed Bears token: the address is in use'
  for:
  - what
- id: unpaused
  call: '0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7'
  fn: paused()(bool)
  is: false
  says: the collection is not paused at the block
  for:
  - evidence-3
- id: supply
  call: '0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7'
  fn: totalSupply()(uint256)
  is: 76
  says: 76 tokens exist at the block
  for:
  - evidence-3
- id: holds-none
  call: '0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7'
  is: 0
  says: the contract holds none of its own tokens
  for:
  - evidence-3
- id: relay-guard
  call: '0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  reverts_with: Signer and signature do not match
  says: the relayed path is reachable through the proxy and reverts unless the signature matches the named user
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: ecrecover returns nothing for an account with real code and still answers for a 7702 delegation'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8ce89c1b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Genesis Bloodshed Bears (live EIP-1967 proxy ERC-721, 76 tokens, unpaused) relays holder actions
    through executeMetaTransaction, whose verify() recovers the holder''s own signature with a bare ecrecover and
    no ERC-1271 branch, so under EIP-8151 a holder whose account takes real code loses the relayed path; the same
    acts stay open by direct call, so the PQ-19 migration notice at INFORMATIONAL stands with nothing pooled (0
    ETH, no own tokens). Fix: tell holders who move to real code to call the token directly; no upgrade needed.
    Draft''s proxy claim and facts check out; refuter agreed with no objections.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at block 26438999: executeMetaTransaction recovers the holder's own signature with a bare ecreover against the caller-chosen userAddress and no ERC-1271 branch (NativeMetaTransactionUpgradeable.sol 94-102), the inner call and ContextMixin sender substitution are as cited, the direct transferFrom/approve path exists and the collection is live and unpaused with 76 tokens, so the PQ-19 migration-notice pattern and INFORMATIONAL rating follow from the code and state exactly as the card says; the refuter's five attempts (no ERC-1271, path open, direct path, right code, empty value) all held."
  claims: "37cdd5b5d10f84e6f5e86e014a2013016a1adb89ceded234b0d5bc905d2ded47"
related: []
---

## What happens

Genesis Bloodshed Bears lets a holder act through a relayer: executeMetaTransaction takes the holder's signature and runs the token function as that holder. When a holder's account takes real code, the signature stops recovering and the relayed call reverts; the direct call still moves the token.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x857205aad968731ecef14e448439d0e6d519ed21#code) recovers the user's signature and requires it to equal the user the relayer names.
- [transferFrom](https://etherscan.io/address/0x857205aad968731ecef14e448439d0e6d519ed21#code) moves the token by a direct call: the caller is the sender and no signature is asked.
- At the block the collection is [live](https://etherscan.io/address/0x8ce89c1bc462832ad3f5a6b30baf7c6f488875c7#code): unpaused with 76 tokens, and the contract holds none of them.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransactionUpgradeable.sol, lines 31-65) builds the MetaTransaction from the caller-chosen userAddress, that holder's current nonce and the chosen functionSignature, and verify() (lines 87-103) requires ecrecover over the EIP-712 typed hash to equal userAddress exactly; there is no ERC-1271 branch. It then bumps the nonce and calls address(this) with the functionSignature and userAddress appended; ContextMixin.msgSender() reads those last 20 bytes as the effective sender whenever msg.sender is the contract itself, so ownership and approval checks (for example transferFrom, ERC721Upgradeable.sol lines 235-240) see the holder. The proxy at 0x8ce89c1b... delegates to this implementation through its EIP-1967 slot, so the path runs at the address users call. Under EIP-8151 ecrecover returns empty when the recovered account has real code and still answers for a 7702 delegation indicator, so a holder whose account takes real code fails "Signer and signature do not match" and every relayed act stops for that holder, while the same functions called directly keep taking msg.sender. verify() calls the ecrecover builtin with no gas amount fixed in the source and the relayer pays the 200-3,100 gas the change adds, so nothing fails until a holder's account has real code. The signature checked is always the acting holder's own; the admin keys play no part in this path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path and no stored key stand beside the recovery: verify() compares ecrecover's answer with the named user and nothing else (lines 94-102), and the implementation's verified source holds exactly one ecrecover.
- Ruled out: Nothing fails under the change with nobody migrating: the recovery is the plain ecrecover builtin with no fixed gas stipend in the source, and the relayer pays the higher recovery price; a dry call through the proxy without a valid signature reverts with "Signer and signature do not match", showing the guard is what fails.
- Ruled out: The signed path is not closed: the collection is unpaused at the block, 76 tokens exist, and the relayed function answers through the proxy.
- Ruled out: The same act is possible directly, as the card says: transferFrom, safeTransferFrom, approve, setApprovalForAll and burn take the caller as the sender, with no signature.
- Ruled out: Not PQ-15: the signature is checked and used in the same call; no other party holds it to rely on later.
- Ruled out: The address is in use: it is the proxy users call (76 tokens, not paused), unlike the implementation, which was settled separately at its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
