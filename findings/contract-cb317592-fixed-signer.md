---
id: contract-cb317592-fixed-signer
format: 2
title: 'No software record can be added once the approver key takes real code'
status: confirmed
severity: 'INFORMATIONAL'
justification: 'Works until the approver''s account takes real code; it is fixed in the code and publishers cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xcb31759221316bbb217f111514f15f16732c0eff"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcb31759221316bbb217f111514f15f16732c0eff#code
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
impact: liveness
unfixed: third-party
action: 'Deploy a registry with a new approver, and point its readers to it, before the approver''s account takes real code.'
evidence_level: bytecode
checks:
- id: sample
  tx: '0xd4afd2506566f90531a8d8f30f08aa3f5a7ad844c06b2a59df30f37f63f298f1'
  to: '0xcb31759221316bbb217f111514f15f16732c0eff'
  ok: true
  says: a record for a software build was added
  for:
  - evidence-1
  - notes
- id: passes
  call: '0xcb31759221316bbb217f111514f15f16732c0eff'
  data: '0x5f43dec40000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001804e4279fe913cba5435debf5e88cdc2ff0f6436b40815c766764d4a2445a78651000000000000000000000000000000000000000000000000000000006b3bcbe400000000000000000000000000000000000000000000000000000000000000096177732d6e6974726f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005616d64363400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056e67696e780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006312e33312e3600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a984a6714d18b1dd4008728b726f16abb244475418da1ecb178c84d543b56ef52a8a3db0a01b2d5675b80f322ad9e1788f8f5a88e1bef0806c6633927245076b1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26134599
  from: '0x1111111111111111111111111111111111111122'
  is: '0xb8fbaf3e1389e000d550b6fb8dbe0b1ba432cacbab6bf5a1064869d81c6e2fbf'
  says: one block before it was mined, that record passes when any other account sends it
  for:
  - what
  - evidence-1
  - notes
- id: altered
  call: '0xcb31759221316bbb217f111514f15f16732c0eff'
  data: '0x5f43dec40000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001804e4279fe913cba5435debf5e88cdc2ff0f6436b40815c766764d4a2445a78651000000000000000000000000000000000000000000000000000000006b3bcbe400000000000000000000000000000000000000000000000000000000000000096177732d6e6974726f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005616d64363400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056e67696e780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006312e33312e3600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a984a6711d18b1dd4008728b726f16abb244475418da1ecb178c84d543b56ef52a8a3db0a01b2d5675b80f322ad9e1788f8f5a88e1bef0806c6633927245076b1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26134599
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: with one digit of the approver's signature changed it is refused
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: key-in-code
  bytecode: '0xcb31759221316bbb217f111514f15f16732c0eff'
  has: 7f000000000000000000000000d2082a2513781b29beef5db847b2c85cbc50ecee
  says: the approver is written into the runtime code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: key-code
  code: '0xd2082a2513781b29beef5db847b2c85cbc50ecee'
  is: empty
  says: the approver's account has no code
  for:
  - evidence-2
  - notes
- id: key-nonce
  nonce: '0xd2082a2513781b29beef5db847b2c85cbc50ecee'
  is: 1
  says: the approver's account has sent 1 transactions
  for:
  - notes
- id: key-get
  call: '0xcb31759221316bbb217f111514f15f16732c0eff'
  fn: APPROVER()(address)
  is: '0xd2082a2513781b29beef5db847b2c85cbc50ecee'
  says: the registry names its approver
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xcb31759221316bbb217f111514f15f16732c0eff'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a178-5a3c-75c3-9849-a7a7991ee829, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The approver is a constant in the code, the sampled record passes from an unrelated account one block before and fails with one digit changed, and no function replaces it."
  claims: "3cfc68d565ea90d03c461c1b4dc6bdd2eae1318d367be9df4161aca5805cd83e"
related: []
---

## What happens

This registry records approved builds of software (its first record names nginx on an AWS Nitro image). It takes a record only with a signature by one approver key, written into its code. If that key's account takes real code, nobody can add a record, and nothing names another approver.

## Evidence

- [The first record](https://etherscan.io/tx/0xd4afd2506566f90531a8d8f30f08aa3f5a7ad844c06b2a59df30f37f63f298f1) passes from any account; with the approver's signature changed it is refused.
- The [registry](https://etherscan.io/address/0xcb31759221316bbb217f111514f15f16732c0eff#code) keeps its [approver](https://etherscan.io/address/0xd2082a2513781b29beef5db847b2c85cbc50ecee) in its code. That account has no code today.

## Reviewer notes

### Mechanism

0x5f43dec4 takes four texts (platform, architecture, package and version), a 32-byte digest, a deadline and a signature. It recovers the signer over the EIP-712 hash, requires it to equal APPROVER, stores the record and returns its id. No check is made on the caller. The registry's other functions only read. It has no owner, setter or upgrade. Records it already holds stay readable.

### Checks

- eth_getCode at block 26,660,000: 4,729 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xcb31759221316bbb217f111514f15f16732c0eff: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The only record so far was added by the approver's own account.
- The registry holds nothing.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read from a real call, the bytecode and the state at the block for #4709 (census rows whose sampled call recovered its sender's own key), and filed: the key's holder also sent the sampled call, but the contract takes it from anyone.
