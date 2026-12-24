---
id: gateway-1c596e09-signer-key
format: 2
title: "Loom gateway pays withdrawals on one validator's ECDSA key"
status: candidate
severity: LOW
justification: "A forged signature only lets a depositor withdraw its own recorded balance; validators can sign in new keys."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  name: "Gateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x52fce231de2e94bbc5f0f7e4e75e916b27939fc3"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature on withdrawals in the next version of this contract."
evidence_level: source
checks:
- id: "recover"
  source: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  file: "Gateway.sol"
  line: 492
  has: "address signer = ecrecover(hash, v[i], r[i], s[i]);"
  says: "checkThreshold recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "ownbal"
  source: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  file: "Gateway.sol"
  lines: [554, 561]
  has: "balances[msg.sender].erc20[contractAddress].sub(amount)"
  says: "a withdrawal is limited to the caller's own recorded deposit"
  for:
  - evidence-2
  - what
  - justification
  - notes
  - action
- id: "setter"
  source: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  file: "Gateway.sol"
  line: 441
  has: "function addValidator"
  says: "addValidator changes who may sign"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  fn: "owner()(address)"
  is: "0x52fce231de2e94bbc5f0f7e4e75e916b27939fc3"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- gateway-1c596e09-rotate-signer-before-migrating
---

## What happens

This gateway pays a user's withdrawal when one listed validator has signed it with ECDSA. It also keeps each user's deposits on record and pays no more than that. A quantum attacker who derives a key can only withdraw its own deposit early.

## Evidence

- [checkThreshold](https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps.
- [withdrawERC20](https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code) subtracts the amount from the caller's own recorded deposit.

## Reviewer notes

### Mechanism

checkThreshold (Gateway.sol, line 476) recovers a signer on line 492 and tests it on line 492 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addValidator (Gateway.sol, line 441) writes it. Rated LOW (exposure rubric): a forged signature takes nothing from other depositors.

### Checks

- eth_getCode at block 26,700,000: 7,638 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x52fce231de2e94bbc5f0f7e4e75e916b27939fc3
- Sourcify for 0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74: verified, name Gateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
