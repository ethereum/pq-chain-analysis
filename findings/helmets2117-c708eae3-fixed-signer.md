---
id: helmets2117-c708eae3-fixed-signer
format: 2
title: 2117 Helmets claims stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the claim or customization and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a'
  name: Helmets2117
  code: verified
  code_url: https://etherscan.io/address/0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x841542bd5ac25939a67c3da6cc3d1cd5d9471f26'
value:
  usd: 4187
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep signer 0x254e79799f35077072b60ad2e47fb5c499d5e95a free of real code (a 7702 delegation is fine) while
  claims should work.
evidence_level: source
checks:
- id: const
  source: '0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a'
  file: Helmets2117.sol
  line: 42
  has: address private constant SIGNER_ADDRESS = 0x254E79799F35077072B60AD2e47fb5c499D5e95a;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trusted
  source: '0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a'
  file: Helmets2117.sol
  line: 252
  has: return SIGNER_ADDRESS == ECDSA.recover(hash, signature);
  says: the ECDSA-recovered address must equal the constant
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a'
  file: Helmets2117.sol
  lines:
  - 88
  - 89
  has: if (!_isTrustedSigner(signaturePackage.hash, signaturePackage.signature))
  says: claimHelmets needs the signer
  for:
  - what
- id: custom
  source: '0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a'
  file: Helmets2117.sol
  lines:
  - 105
  - 117
  has: if (!_isTrustedSigner(signaturePackage.hash, signaturePackage.signature))
  says: the paid applyHelmetCustomization needs the signer
  for:
  - what
  - whose
- id: withdraw
  source: '0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a'
  file: Helmets2117.sol
  lines:
  - 140
  - 142
  has: function withdraw(address payable to) external onlyOwner {
  says: the owner withdraws the balance to any address without a signature
  for:
  - justification
  - whose
- id: owner
  call: '0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a'
  fn: owner()(address)
  is: '0x841542bd5ac25939a67c3da6cc3d1cd5d9471f26'
  says: the owner at the block
  for:
  - notes
- id: ownereoa
  code: '0x841542bd5ac25939a67c3da6cc3d1cd5d9471f26'
  is: empty
  says: the owner is a live account without code
  for:
  - justification
- id: signereoa
  code: '0x254e79799f35077072b60ad2e47fb5c499d5e95a'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: "who-sends"
  source: "0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a"
  file: "Helmets2117.sol"
  lines: [72, 86]
  has: "if (!_isCorrectClaimOperationHash(signaturePackage, citizenshipIds, msg.sender))"
  says: "claimHelmets is external and the signed hash names its sender: the holder sends it"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c708eae3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Helmets 2117: claims and paid customizations need a signer that is a constant in code; the operator''s
    2.32 ETH leaves by the owner''s unsigned withdraw: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter
    agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders send the key's signature and lose the claim; SIGNER_ADDRESS is a constant; no pause or end; they cannot make the key vouch"
  claims: "1d852844d4dc1aacd34a99513475d0df53dfcd0f33d622af9a76d4092aaab58b"
related: []
---

## What happens

2117 Helmets lets holders claim helmets and pay for customizations only with a signature from one signer fixed in the code. If its account takes real code, holders lose both and cannot make it vouch; an EIP-7702 delegation keeps working. No pause or end closes the path.

## Evidence

- [_isTrustedSigner](https://etherscan.io/address/0xc708eae3292173aa57c78d7d5ee123aed9b6dc1a#code) compares the ECDSA-recovered address with the constant SIGNER_ADDRESS.

## Reviewer notes

### Mechanism

claimHelmets (lines 72-96) and applyHelmetCustomization (lines 105-124) both require _isTrustedSigner (line 252), which returns SIGNER_ADDRESS == ECDSA.recover(hash, signature). SIGNER_ADDRESS is a private constant (line 42) and no function replaces it. withdraw (lines 140-142) lets the owner, an account without code at the block, send the whole balance to any address with transfer; it needs no signature. Amended text: holders send the key's signature and lose the claim or customization when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isTrustedSigner has none (line 252).
- Ruled out: funds-locked: the ETH (customization fees) leaves through the owner's withdraw to an address the owner picks, not through the signer.
- Ruled out: dormancy: there is no pause or sale end in the code; the contract had no calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
