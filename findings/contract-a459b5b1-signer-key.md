---
id: contract-a459b5b1-signer-key
format: 2
title: "Bridge pays transfers on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any transfer; the owner can replace the validator by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x94c1bc442cbab71209e54747c853f41c4e5a7b15"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum validator signature."
evidence_level: bytecode
checks:
- id: "ecrecover"
  bytecode: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  has: "60015afa15"
  says: "the code calls address 1 (ecrecover) with all remaining gas"
  for: [evidence-1, what, justification, action, notes]
- id: "bridgein"
  selector: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  fn: "bridgeIn(uint256,uint256,address,uint256,bytes[])"
  says: "bridgeIn(uint256,uint256,address,uint256,bytes[]) exists"
  for: [what, notes]
- id: "setval"
  selector: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  fn: "setValidator(address,bool)"
  says: "setValidator(address,bool) exists"
  for: [evidence-2, what, notes]
- id: "owner"
  call: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  fn: "owner()(address)"
  is: "0x94C1bC442cBAb71209e54747c853f41c4e5a7B15"
  says: "the owner is this account"
  for: [evidence-2, what, notes]
- id: "valcount"
  call: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  fn: "validatorCount()(uint256)"
  is: "1"
  says: "one validator"
  for: [what, notes]
- id: "threshold"
  call: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  fn: "threshold()(uint256)"
  is: "1"
  says: "threshold is 1"
  for: [what, notes]
- id: "validator"
  call: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  fn: "isValidator(address)(bool)"
  args: ["0xFd69370dA2FE9A324F54539b8A8B4EBb47110c0E"]
  is: "true"
  says: "this address is the validator"
  for: [what, notes]
- id: "set-validator"
  call: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  data: "0x4623c91d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x94c1bc442cbab71209e54747c853f41c4e5a7b15"
  is: "0x"
  says: "the owner can set a validator"
  for: [evidence-2, justification, action, notes]
- id: "set-validator-other"
  call: "0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4"
  data: "0x4623c91d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge pays transfers on one validator's forgeable ECDSA signature."
  claims: "f4f3792e5a131f75eac201e51767170f37c4ceca7353c508d1c381ac37affd09"
related:
- contract-a459b5b1-rotate-signer-before-migrating
---

## What happens

This bridge pays or mints tokens in bridgeIn when its one validator signed the transfer with ECDSA. A quantum attacker who derives that key can sign transfers of any amount to itself.

## Evidence

- [The code](https://etherscan.io/address/0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4#code) recovers signatures with ecrecover in bridgeIn and asks for one listed validator.
- The [owner](https://etherscan.io/address/0x94c1bc442cbab71209e54747c853f41c4e5a7b15) can set another validator, who still signs with ECDSA.

## Reviewer notes

### Mechanism

Unverified code. bridgeIn(uint256,uint256,address,uint256,bytes[]) recovers its signatures with ecrecover, requires isValidator and threshold() of them, one here. setValidator is the owner's. No proxy. The signed path is live: one validator is stored and threshold is 1; bridgeIn is open to any account. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can replace the validator meanwhile.

### Checks

- eth_getCode at block 26,700,000: 6,035 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x94c1bc442cbab71209e54747c853f41c4e5a7b15
- Sourcify and Etherscan for 0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: the threshold is 1.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
