---
id: imterc20bridge-7238beb1-signer-key
format: 2
title: "IMT bridge pays withdrawals on one relayer's ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key withdraws the tokens held; the owner, the same account, can switch the key, not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7238beb190bad6cee79b5e6412a56a7ce0b03dff"
  name: "IMTERC20Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7238beb190bad6cee79b5e6412a56a7ce0b03dff#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x07a0b88ac577d6ba8d3c05d52d61f193d260f890"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature, and empty this one first."
evidence_level: source
checks:
- id: "recover"
  source: "0x7238beb190bad6cee79b5e6412a56a7ce0b03dff"
  file: "contracts/ERC20Bridge.sol"
  line: 249
  has: "address recoveredAddress = digest.recover(signature);"
  says: "withdraw recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x7238beb190bad6cee79b5e6412a56a7ce0b03dff"
  file: "contracts/ERC20Bridge.sol"
  line: 250
  has: "require(recoveredAddress == relayer, \"IMTERC20Bridge: invalid signature\");"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x7238beb190bad6cee79b5e6412a56a7ce0b03dff"
  file: "contracts/ERC20Bridge.sol"
  line: 137
  has: "function setRelayer"
  says: "setRelayer changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x7238beb190bad6cee79b5e6412a56a7ce0b03dff"
  fn: "relayer()(address)"
  is: "0x07a0b88ac577d6ba8d3c05d52d61f193d260f890"
  says: "The signer it keeps in storage is 0x07a0b88ac577d6ba8d3c05d52d61f193d260f890 at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x7238beb190bad6cee79b5e6412a56a7ce0b03dff"
  fn: "owner()(address)"
  is: "0x07a0b88ac577d6ba8d3c05d52d61f193d260f890"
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
- imterc20bridge-7238beb1-rotate-signer-before-migrating
---

## What happens

This bridge pays a withdrawal when its stored relayer key has signed it with ECDSA. A quantum attacker who derives that key can withdraw the tokens the bridge holds.

## Evidence

- [withdraw](https://etherscan.io/address/0x7238beb190bad6cee79b5e6412a56a7ce0b03dff#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setRelayer](https://etherscan.io/address/0x7238beb190bad6cee79b5e6412a56a7ce0b03dff#code) changes the signer (through _setRelayer); only the owner can call it.

## Reviewer notes

### Mechanism

withdraw (contracts/ERC20Bridge.sol, line 223) recovers a signer on line 249 and tests it on line 250 against the signer it keeps in storage (relayer() returns 0x07a0b88ac577d6ba8d3c05d52d61f193d260f890). Neither isValidSignature selector is in the code, so that account is never asked. _setRelayer (contracts/ERC20Bridge.sol, line 261) writes it, called by setRelayer. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 13,876 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x07a0b88ac577d6ba8d3c05d52d61f193d260f890
- Sourcify for 0x7238beb190bad6cee79b5e6412a56a7ce0b03dff: verified, name IMTERC20Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
