---
id: maple-45e5062e-rotate-signer-before-migrating
format: 2
title: Swap quotes stop if the coin list signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the coin list signer's account takes real code; the owner can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x45e5062ee5de84fb330ad8eb1bafd56800a84058"
  name: "Maple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x45e5062ee5de84fb330ad8eb1bafd56800a84058#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh coin list address with setCoinListAddress before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x45e5062ee5de84fb330ad8eb1bafd56800a84058"
  file: "src/swap/v2/Swap.sol"
  line: 123
  has: "require(ECDSA.recover(digest, r, vs) == coinList, Unauthorized());"
  says: "a quote must recover to the stored coin list address"
  for: [what, evidence-1]
- id: setter
  source: "0x45e5062ee5de84fb330ad8eb1bafd56800a84058"
  file: "src/swap/v2/Swap.sol"
  line: 85
  has: "function setCoinListAddress(address addr) external onlyOwner returns (bool) {"
  says: "the owner replaces the coin list address"
  for: [justification, action]
- id: signer
  call: "0x45e5062ee5de84fb330ad8eb1bafd56800a84058"
  fn: "coinList()(address)"
  is: "0x07dda92f3e581073c17bd310880c2e36bb7f5372"
  says: "the coin list signer is 0x07dd...5372"
  for: [evidence-2]
- id: signer-code
  code: "0x07dda92f3e581073c17bd310880c2e36bb7f5372"
  is: "empty"
  says: "the coin list signer is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swap's verify requires ECDSA.recover == coinList (Swap.sol:123); setCoinListAddress is onlyOwner (85); coinList is an empty-code key; no ERC-1271 path."
  claims: "169932ac4fbff8b540611459ecbb6376eb3cdc155054a5faec7a6cd534a65f6f"
related: []
---

## What happens

This swap accepts a quote only with a signature by its coin list address, recovered with ECDSA. If that signer's account takes real code, swaps stop until the owner sets another coin list address.

## Evidence

- [verify](https://etherscan.io/address/0x45e5062ee5de84fb330ad8eb1bafd56800a84058#code) recovers the quote digest and requires the stored coin list address.
- [setCoinListAddress](https://etherscan.io/address/0x45e5062ee5de84fb330ad8eb1bafd56800a84058#code) is the owner's.

## Reviewer notes

### Mechanism

swap (48-71) calls verify (104-124), which checks the expiry, builds the EIP-712 quote digest and requires ECDSA.recover(digest, r, vs) == coinList (123). setCoinListAddress (85-88) is onlyOwner. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 46 of the post-snapshot rows (#465, task #1436).
- The coin list signer is a plain key with nonce 0; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
