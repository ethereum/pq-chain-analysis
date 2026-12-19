---
id: linkdropmastercopy-7c6c6b92-rotate-signer-before-migrating
format: 2
title: Linkdrop campaign's signing key must change before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claim links stop working once the signing key's account has real code; the master can add a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c6c6b92364501827179164b5bee67082cc66721'
  name: LinkdropMastercopy
  code: verified
  code_url: https://etherscan.io/address/0x0525b060ffc34878a7e4fff14c91c811552d59d5#code
  proxy_of: '0x0525b060ffc34878a7e4fff14c91c811552d59d5'
  copies: 69
  family: f35b81995f2826281b5c1a3a82e1da54
  upgradeable: 'no'
  admin: '0xadea4080b6b3ca8cab081ce839b3693dbba8d480'
value:
  usd: 1768
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a fresh signing key with addSigner and sign new links with it before moving the master account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0525b060ffc34878a7e4fff14c91c811552d59d5'
  file: LinkdropMastercopy.sol
  lines:
  - 1596
  - 1597
  has: return isLinkdropSigner[signer];
  says: the link's signer is recovered with ECDSA and must be in the signer list
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x0525b060ffc34878a7e4fff14c91c811552d59d5'
  file: LinkdropMastercopy.sol
  lines:
  - 1664
  - 1677
  has: INVALID_LINKDROP_SIGNER_SIGNATURE
  says: a claim is refused without a valid signer signature
  for:
  - what
- id: init
  source: '0x0525b060ffc34878a7e4fff14c91c811552d59d5'
  file: LinkdropMastercopy.sol
  line: 786
  has: isLinkdropSigner[linkdropMaster] = true;
  says: the master is a signer from initialization
  for:
  - what
- id: addsigner
  source: '0x0525b060ffc34878a7e4fff14c91c811552d59d5'
  file: LinkdropMastercopy.sol
  lines:
  - 886
  - 888
  has: isLinkdropSigner[_linkdropSigner] = true;
  says: the master or factory can add a signing key by direct call
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x0525b060ffc34878a7e4fff14c91c811552d59d5'
  file: LinkdropMastercopy.sol
  lines:
  - 855
  - 856
  has: linkdropMaster.transfer(address(this).balance);
  says: the master can withdraw the whole ETH balance to itself
  for:
  - whose
- id: master
  call: '0x7c6c6b92364501827179164b5bee67082cc66721'
  fn: linkdropMaster()(address)
  is: '0x241365E6Eed258Ac4a2824424b6802c0240E13Eb'
  says: the campaign master at the block
  for:
  - action
  - justification
  - what
- id: mastersigner
  call: '0x7c6c6b92364501827179164b5bee67082cc66721'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x241365E6Eed258Ac4a2824424b6802c0240E13Eb'
  is: 'true'
  says: the master is a signer at the block
  for:
  - what
- id: mastercode
  code: '0x241365e6eed258ac4a2824424b6802c0240e13eb'
  is: empty
  says: the master is an account without code at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c6c6b92364501827179164b5bee67082cc66721'
  is: '980000100000000000'
  says: the campaign holds 0.98 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c6c6b92, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Linkdrop campaign proxy (LinkdropMastercopy, verified): claim links need an ECDSA signature by
    a listed signer; the campaign master (no code) is a signer and can add a fresh key with addSigner. A held link
    is not PQ-15: the master can cancel unclaimed links and take back the 0.98 ETH by withdraw or destroy (full
    gas) without migrating. Re-rated from LOW to INFORMATIONAL PQ-17; the ETH is the operator''s. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: ECDSA signer list with no ERC-1271 path, the master is a codeless signer, and addSigner works by direct call; INFORMATIONAL PQ-17 migration notice with impact liveness is right, because the master can add a new key by direct call and pay ETH out through claim links, so withdraw's 2,300-gas transfer is not its only exit."
  claims: "02f3fd665a2f479960f3f2f05a2f738ed10b3a7706186faf629a9f062b3bcefc"
related: []
---

## What happens

This Linkdrop campaign pays out a claim link only when a key in its signer list signed the link with ECDSA. The campaign master, an account without code, is a signer; if it takes real code, links it signs stop working, while an EIP-7702 delegation keeps working.

## Evidence

- [verifyLinkdropSignerSignature](https://etherscan.io/address/0x0525b060ffc34878a7e4fff14c91c811552d59d5#code) recovers the signer with ECDSA and accepts it only if it is in the signer list.
- [addSigner](https://etherscan.io/address/0x0525b060ffc34878a7e4fff14c91c811552d59d5#code) lets the master or the factory add a signing key by a direct call.

## Reviewer notes

### Mechanism

The address is a clone of LinkdropMastercopy. claim -> checkClaimParams (requires not paused, link not claimed/canceled/expired) -> verifyLinkdropSignerSignature (lines 1566-1598): ECDSA.recover of the link parameters, then isLinkdropSigner[signer]. initialize (line 786) adds linkdropMaster to the signer list. addSigner (lines 886-890) is callable by linkdropMaster or owner (the factory), removeSigner by linkdropMaster. At the block linkdropMaster is an account without code with 91 transactions, it is a signer, and the contract is initialized and not paused. withdraw sends the whole ETH balance to linkdropMaster by transfer.

### Checks

- Header facts: this address alone, at block 26,438,999; 69 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifyLinkdropSignerSignature has none (lines 1596-1597).
- Ruled out: funds locked after migration: the master can still call addSigner and withdraw directly; withdraw uses a 2,300-gas transfer, so new code at the master must accept that to use it.
- Ruled out: a rated finding for links already handed out: the master can already void them without migrating, with cancel or withdraw.
- Ruled out: the receiver's signature is by a one-time link key made for the link, not an account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
