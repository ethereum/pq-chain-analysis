---
id: proxywallet-00000000-owner-ecdsa-keys
format: 2
title: "Shared wallet acts on two authorized ECDSA signatures"
status: candidate
severity: MEDIUM
justification: "Two forged authorized keys move what the wallet holds; the signers can replace keys, not the scheme."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x00000000001bcad2be91675bd695690f3480c2f9"
  name: "ProxyWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000000001bcad2be91675bd695690f3480c2f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the wallet's assets to one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x00000000001bcad2be91675bd695690f3480c2f9"
  file: "ProxyWallet.sol"
  line: 620
  has: "address signer = data.recover(signatures[i]);"
  says: "each signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "auth"
  source: "0x00000000001bcad2be91675bd695690f3480c2f9"
  file: "ProxyWallet.sol"
  line: 621
  has: "require(authorized[signer]"
  says: "the recovered address must be authorized"
  for:
  - evidence-1
  - what
- id: "quorum"
  call: "0x00000000001bcad2be91675bd695690f3480c2f9"
  fn: "quorumNeeded()(uint256)"
  is: "2"
  says: "the stored quorum number reads 2"
  for:
  - what
  - justification
  - action
- id: "setperm"
  source: "0x00000000001bcad2be91675bd695690f3480c2f9"
  file: "ProxyWallet.sol"
  line: 596
  has: "function setAddressPermit("
  says: "setAddressPermit sets an authorized flag"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- proxywallet-00000000-rotate-signer-before-migrating
---

## What happens

This wallet acts when two of its authorized addresses have signed a call with ECDSA. A quantum attacker who derives two of those keys can move what the wallet holds and change who is authorized.

## Evidence

- [checkQuorum](https://etherscan.io/address/0x00000000001bcad2be91675bd695690f3480c2f9#code) recovers each signature and requires the result to be authorized.

## Reviewer notes

### Mechanism

recover: checkQuorum recovers each signature with ECDSA; auth: the recovered address must be marked authorized; setperm: setAddressPermit changes an authorized flag after checkQuorum passes; quorum: the stored quorum number. Rated MEDIUM (exposure rubric, step 3): the signers have to move to a new wallet.

### Checks

- eth_getCode at block 26,700,000: 8,121 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x00000000001bcad2be91675bd695690f3480c2f9: verified, name ProxyWallet
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
