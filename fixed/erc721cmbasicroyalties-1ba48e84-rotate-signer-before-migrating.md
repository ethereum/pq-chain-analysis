---
id: erc721cmbasicroyalties-1ba48e84-rotate-signer-before-migrating
format: 2
title: Mint cosigner key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant today: no cosigner is set. If one is set, the owner can replace it with setCosigner.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ba48e843ef28305b2426edddf121d805c074e82'
  name: ERC721CMBasicRoyalties
  code: verified
  code_url: https://etherscan.io/address/0x1ba48e843ef28305b2426edddf121d805c074e82#code
  copies: 2
  family: c920fbf8fd1b5f7f1614d8871fd9fa3e
  upgradeable: 'no'
  admin: '0x914222fdf261e6ed461a603a4a45d30039db0995'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: If you set a cosigner, replace it with setCosigner before its account takes real code.
evidence_level: source
checks:
- id: unset
  call: '0x1ba48e843ef28305b2426edddf121d805c074e82'
  fn: getCosignDigest(address,uint32,uint64)(bytes32)
  args:
  - '0x914222fdf261e6ed461a603a4a45d30039db0995'
  - '1'
  - '0'
  reverts_with: '0xa77a9f66'
  says: getCosignDigest reverts with CosignerNotSet, so no cosigner is set at the block
  for:
  - justification
  - what
- id: gate
  source: '0x1ba48e843ef28305b2426edddf121d805c074e82'
  file: contracts/ERC721CM.sol
  line: 409
  has: if (_cosigner != address(0)) {
  says: minting checks the cosigner's signature only when a cosigner is set
  for:
  - evidence-1
  - what
- id: checker
  source: '0x1ba48e843ef28305b2426edddf121d805c074e82'
  file: contracts/ERC721CM.sol
  line: 590
  has: '!SignatureChecker.isValidSignatureNow('
  says: the cosign check goes through SignatureChecker
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0x1ba48e843ef28305b2426edddf121d805c074e82'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 25
  - 28
  has: ECDSA.tryRecover(hash, signature)
  says: SignatureChecker recovers with ECDSA first and asks ERC-1271 only when that does not match
  for:
  - evidence-1
- id: setter
  source: '0x1ba48e843ef28305b2426edddf121d805c074e82'
  file: contracts/ERC721CM.sol
  lines:
  - 119
  - 122
  has: function setCosigner(address cosigner) external onlyOwner {
  says: the owner can set or replace the cosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1ba48e843ef28305b2426edddf121d805c074e82'
  fn: owner()(address)
  is: '0x914222fdf261e6ed461a603a4a45d30039db0995'
  says: the owner of the contract at the block
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0x914222fdf261e6ed461a603a4a45d30039db0995'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x914222fdf261e6ed461a603a4a45d30039db0995'
  is: 9
  says: the owner has sent 9 transactions, so it is not a dead address
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1ba48e84, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mint cosigner key must be replaced before its account takes real code. This NFT contract asks for
    a cosigner signature when minting, but only if a cosigner is set. None is set at the block, so minting needs
    none. If the owner sets one and its account takes real code, its ECDSA signatures stop counting; only its ERC-1271
    answer would. If you set a cosigner, replace it with setCosigner before its account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This NFT contract asks for a cosigner signature when minting, but only if a cosigner is set. None is set at the block, so minting needs none. If the owner sets one and its account takes real code, its ECDSA signatures stop counting; only its ERC-1271 answer would.

## Evidence

- [The mint check](https://etherscan.io/address/0x1ba48e843ef28305b2426edddf121d805c074e82#code) runs only when a cosigner is set and then calls SignatureChecker, which tries ECDSA first.
- The [owner](https://etherscan.io/address/0x914222fdf261e6ed461a603a4a45d30039db0995) has no code and can call setCosigner to set or replace the cosigner.

## Reviewer notes

### Mechanism

_mintInternal (ERC721CM.sol line 409) calls assertValidCosign only when _cosigner is not the zero address. assertValidCosign (line 590) uses OpenZeppelin SignatureChecker.isValidSignatureNow, which recovers with ECDSA, compares with the cosigner and, if that fails, asks the cosigner through ERC-1271. _cosigner is replaced by setCosigner (onlyOwner, line 119). At block 26,438,999 the _cosigner field (packed in storage slot 11) is zero: getCosignDigest reverts with CosignerNotSet. So no recovery happens today. If the owner sets an account that later takes real code, EIP-8151 makes the ECDSA recovery return nothing and only an ERC-1271 answer from that code would pass.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path: SignatureChecker asks a signer with real code through ERC-1271 after ECDSA fails (SignatureChecker.sol lines 25-28), so a cosigner whose new code answers it still counts; the card says only the ECDSA part stops.
- Ruled out: Key unset: true at the block, so nothing breaks today; the owner is a live account without code (nonce 9) and setCosigner is not closed, so the path is dormant, not closed for good.
- Ruled out: Direct path: the owner can also mint with ownerMint (line 467) or clear the cosigner with setCosigner(0); holders of a cosigner signature have no other route.
- Ruled out: The one transaction in the last 90 days went to another contract (0x1b25f721bb47fbebba70ccda2a5d7a062987d8f0) and the study's traces show no recovery by this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
