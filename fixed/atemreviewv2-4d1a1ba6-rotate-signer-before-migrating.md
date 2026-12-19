---
id: atemreviewv2-4d1a1ba6-rotate-signer-before-migrating
format: 2
title: AtemReviewV2 platform signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting new tokens works until the platform signer moves to real code; the owner can then set a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d1a1ba6400a84db4b7c8a25c24f9bc24695be97'
  name: AtemReviewV2
  code: verified
  code_url: https://etherscan.io/address/0xd6efe6f82f47d5b6ee72fd5e3dfda1bf9437ac30#code
  proxy_of: '0xd6efe6f82f47d5b6ee72fd5e3dfda1bf9437ac30'
  copies: 2
  family: a94d78b3dcb07ab67aed9328544e5fc6
  upgradeable: 'yes'
  admin: '0x48558b95b6e0a643f576103945c8149205fb28b8'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the platform signer's holder ask the owner to call setPlatformAuthorizeAccount with a new key before
  moving that account to real code.
evidence_level: source
checks:
- id: verify
  source: '0xd6efe6f82f47d5b6ee72fd5e3dfda1bf9437ac30'
  file: PostNFT_flatten.sol
  lines:
  - 2336
  - 2339
  has: return signatureRecover(data, signature) == account;
  says: the recovered address is compared with a given account
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd6efe6f82f47d5b6ee72fd5e3dfda1bf9437ac30'
  file: PostNFT_flatten.sol
  lines:
  - 2341
  - 2345
  has: .recover(signature);
  says: the signature is recovered with ECDSA, with no ERC-1271 branch
  for:
  - what
- id: mint-first
  source: '0xd6efe6f82f47d5b6ee72fd5e3dfda1bf9437ac30'
  file: PostNFT_flatten.sol
  lines:
  - 2476
  - 2483
  has: _platformAuthorizeAccount),
  says: on a first mint the signature must match the stored platform signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd6efe6f82f47d5b6ee72fd5e3dfda1bf9437ac30'
  file: PostNFT_flatten.sol
  lines:
  - 2689
  - 2692
  has: function setPlatformAuthorizeAccount(address addr) external onlyOwner
  says: the owner can replace the platform signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x4d1a1ba6400a84db4b7c8a25c24f9bc24695be97'
  fn: owner()(address)
  is: '0x9DB5682C0c8F1F8a9C78Ed427B46e2d5fCD1d5ed'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: key
  call: '0x4d1a1ba6400a84db4b7c8a25c24f9bc24695be97'
  fn: platformAuthorizeAccount()(address)
  is: '0x5C2FD171EBdc68Bd506CEa9d0d32AbD0828Cd3Dd'
  says: the stored platform signer
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4d1a1ba6, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AtemReviewV2 (verified proxy of 0xd6efe6f8..., this row stands for 2 addresses, this card is this
    address only; holds about 0.00031 ETH, no call in 90 days): mint (lines 2457-2481) and mintBatch (2523-2560)
    call _verify only while _supply[id] is 0; _verify (2336-2339) compares OpenZeppelin ECDSA.recover with _platformAuthorizeAccount;
    no ERC-1271 path; the owner replaces the signer with setPlatformAuthorizeAccount (onlyOwner), both plain accounts:
    INFORMATIONAL PQ-17 notice, confirmed (verified source). Refuter agreed, no objection. My correction: whose
    ''operator'' was backed only by the setter and owner checks, which do not show whose money it is, so whose is
    null.'
related: []
---

## What happens

AtemReviewV2 mints a token id for the first time only with an ECDSA signature from its stored platform signer. If that signer's account takes real code, first mints stop; an EIP-7702 delegation keeps working. The owner can set a new signer.

## Evidence

- [mint](https://etherscan.io/address/0xd6efe6f82f47d5b6ee72fd5e3dfda1bf9437ac30#code) compares the recovered address with the stored platform signer on a token's first mint.

## Reviewer notes

### Mechanism

mint (lines 2457-2481) and mintBatch (2523-2560) call _verify only while _supply[id] == 0. _verify (2336-2339) compares OpenZeppelin ECDSA.recover of the signed hash with _platformAuthorizeAccount. No ERC-1271 path. setPlatformAuthorizeAccount (2689) replaces the signer and is onlyOwner. Later mints of an id already minted need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: _verify has none (lines 2336-2339).
- Ruled out: a direct path to first-mint without the signature: mint requires _verify when supply is 0 (lines 2476-2483).
- Ruled out: paused or unset signer: paused() is false and the signer is set at the block.
- Ruled out: unused: the proxy had no calls in 90 days before the block, so this is dormant; the owner can still use it. The signer recovered in 17 earlier calls up to block 16,366,245 (study table, not re-read).
- Ruled out: other copy of the code (1 more address) is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
