---
id: zxosale-3177bfef-rotate-signer-before-migrating
format: 2
title: Token sale's signed quotes stop if its quote signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  name: "ZxoSale"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3177bfefd5b12e19efd0d50339c78b126bb70fa5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x443e8183c38ac58a27490e8fabe031b0342395e9"
value:
  usd: 55
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh quote signer with setSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  file: src/ZxoSale.sol
  line: 250
  has: "if (ECDSA.recover(digest, signature) != signer) revert BadSignature();"
  says: buy recovers the quote's signer with ECDSA and requires the stored signer
  for: [what, evidence-1]
- id: buy-foreign
  call: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  data: "0xb75e5a16000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000004e20000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000006b18cd61000000000000000000000000000000000000000000000000000000006b18cfb900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x5cd5d233"
  says: a buy with a quote signed by anyone else is refused (BadSignature)
  for: [what, evidence-1]
- id: open
  call: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  fn: isOpen()(bool)
  is: true
  says: the sale is open
  for: [what, evidence-2]
- id: not-ended
  call: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  fn: ended()(bool)
  is: false
  says: and has not ended
  for: [evidence-2]
- id: set-signer
  source: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  file: src/ZxoSale.sol
  line: 304
  has: "function setSigner(address signer_) external onlyOwner {"
  says: the owner replaces the signer
  for: [justification, action]
- id: set-signer-other
  call: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: anyone else is refused (OwnableUnauthorizedAccount)
  for: [evidence-2]
- id: signer
  call: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  fn: signer()(address)
  is: "0x78d93d51fb9e9bcccaf9136b2bf4a61615f65475"
  says: the signer is 0x78d9...5475
  for: [evidence-2]
- id: signer-code
  code: "0x78d93d51fb9e9bcccaf9136b2bf4a61615f65475"
  is: empty
  says: the signer is a plain key
  for: [justification]
- id: owner
  call: "0x3177bfefd5b12e19efd0d50339c78b126bb70fa5"
  fn: owner()(address)
  is: "0x443e8183c38ac58a27490e8fabe031b0342395e9"
  says: the owner is 0x443e...95e9
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires ECDSA.recover to equal the stored signer (ZxoSale.sol 250); the sale is open and not ended; setSigner is onlyOwner and refuses others."
  claims: "b77f1231652cc0b1ff6d29098b47a16a2cb4ee4bf7d5c8ee666fb19d87b46376"
related: []
---

## What happens

This open token sale lets a buyer purchase only with a quote signed by its signer key, recovered with ECDSA. If the
signer key's account takes real code, purchases stop until the owner sets another signer with setSigner.

## Evidence

- [buy](https://etherscan.io/address/0x3177bfefd5b12e19efd0d50339c78b126bb70fa5#code) recovers the quote's signer with ECDSA and refuses any other signer.
- [The sale](https://etherscan.io/address/0x3177bfefd5b12e19efd0d50339c78b126bb70fa5#readContract) is open, names its signer, a plain key, and an owner who
  alone can replace it.

## Reviewer notes

### Mechanism

buy (lines 238-256) checks the quote's limits, builds an EIP-712 digest that includes the buyer, and requires
ECDSA.recover to return the stored signer (line 250). setSigner (line 304) is the owner's. Under EIP-8151 a signer
whose account has real code is not recovered, so purchases stop. Nothing already bought depends on the signer.

### Checks

- Header facts at block 26,590,000; row 709 of the post-snapshot rows (#465, task #604), family `0xee5b6d21`.
- The signer key has nonce 0; the owner is a plain key with nonce 22.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
