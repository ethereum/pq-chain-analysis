---
id: contract-47e367f9-fixed-signer
format: 2
title: Tokens locked in a bridge stay there once its fixed key's account has real code
status: candidate
severity: CRITICAL
justification: "Every release needs a key fixed in the code; users can't make it vouch, and nobody can replace it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x47e367f936414002b3aed852bdcbc5d88835c9f0#code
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
impact: funds-locked
unfixed: third-party
action: "Keep the key's account free of code; move to a bridge whose key can be replaced before users lock tokens here."
evidence_level: bytecode
checks:
- id: attester
  call: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  fn: attester()(address)
  is: "0x3600691b0c1a2798c314833d2b42e6e51978d915"
  says: "the key a release needs"
  for: [what, evidence-1, notes]
- id: cosigner
  call: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  fn: cosigner()(address)
  is: "0x3600691b0c1a2798c314833d2b42e6e51978d915"
  says: "the second key is the same account"
  for: [evidence-1, notes]
- id: fixed
  bytecode: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  has: "3600691b0c1a2798c314833d2b42e6e51978d915"
  says: "the key is a constant in the runtime code"
  for: [what, evidence-1, justification, action, notes]
- id: release-sel
  bytecode: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  has: "630b8eaa1e"
  says: "the code has the release function 0x0b8eaa1e"
  for: [what, evidence-2, notes]
- id: lock-sel
  bytecode: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  has: "635c40c5db"
  says: "and the function 0x5c40c5db that locks a user's tokens"
  for: [what, evidence-2, notes]
- id: no-1271
  selector: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks the key's account for an ERC-1271 answer"
  for: [what, notes]
- id: no-set-attester
  selector: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  fn: "setAttester(address)"
  absent: true
  says: "no function replaces the key"
  for: [justification, notes]
- id: no-set-cosigner
  selector: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  fn: "setCosigner(address)"
  absent: true
  says: "under either of its names"
  for: [justification, notes]
- id: nonce
  call: "0x47e367f936414002b3aed852bdcbc5d88835c9f0"
  fn: lockNonce()(uint256)
  is: 0
  says: "nobody has locked tokens yet"
  for: [notes]
- id: code
  code: "0x3600691b0c1a2798c314833d2b42e6e51978d915"
  is: empty
  says: "the key is a plain account today"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge locks tokens that users send to Solana and pays them out when they come back. Each payout needs the signature of one key fixed in the code, checked with ecrecover only. Once that key's account takes real code, locked tokens stay: users can't make it vouch, and no function replaces it.

## Evidence

- [One address in the code](https://etherscan.io/address/0x47e367f936414002b3aed852bdcbc5d88835c9f0#code), returned by both attester() and cosigner(), is the only one a release accepts.
- [The code](https://etherscan.io/address/0x47e367f936414002b3aed852bdcbc5d88835c9f0#code) has one function that locks a user's tokens and one that releases them, and none that changes the key.

## Reviewer notes

### Mechanism

Unverified code, 7,089 bytes, read from the bytecode. 0x5c40c5db pulls the caller's tokens for a Solana address of 32 to 44 characters. 0x0b8eaa1e recovers the release signatures, compares each with the constant, marks the release processed and transfers the tokens. deployToken creates a token for a Solana mint. No other function writes state, so nothing replaces the key and nothing else moves a token. Anyone may submit the signatures. Under the amended EIP-8151 a signer whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party.

### Checks

- eth_getCode at block 26,720,000: 7,089 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify and Routescan for 0x47e367f936414002b3aed852bdcbc5d88835c9f0: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: only 0x0b8eaa1e reaches ecrecover; the recovered address is compared with the constant, and no function writes a key.
- It holds nothing and nobody has called it; an address that holds nothing is filed like any other.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740.
