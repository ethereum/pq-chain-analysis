---
id: kumo-9d7ad8b4-signer-key
format: 2
title: "KUMO mints on one of its validators' forgeable signatures"
status: confirmed
severity: HIGH
justification: "One forged key mints new KUMO up to the reserve, but releases nothing held; nobody can change the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  name: "Kumo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab#code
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
action: "Stop the mints by moving holders to a token that checks a post-quantum signature."
evidence_level: source
checks:
- id: "withdraw-recover"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "contracts/Kumo.sol"
  lines: [31, 32]
  has: "address validator = ECDSA.recover(message, signature);"
  says: "withdraw builds the miner's points message and recovers its signer with ECDSA"
  for: [evidence-1, what, justification, action]
- id: "withdraw-validator"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "contracts/Kumo.sol"
  line: 33
  has: "require(validators[validator] > 0,\"invalid signature\");"
  says: "the recovered signer must be a registered validator"
  for: [evidence-1, what, justification, action]
- id: "withdraw-mint"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "contracts/Kumo.sol"
  has: "kumoAmount = (reserveOutKumo * pointsIn) / (reserveInPoints + pointsIn);"
  says: "a valid validator signature mints KUMO on the reserve curve"
  line: 56
  for: [what]
- id: "mint-only"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "Kumo.sol"
  line: 64
  has: "_mint(msg.sender, kumoAmount);"
  says: "all a signed withdrawal does is create new KUMO; it pays out nothing the contract holds"
  for: [justification, notes]
- id: "holds-nothing"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"]
  is: 0
  says: "the contract holds no ETH"
  for: [notes]
- id: "add-validator"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "contracts/Kumo.sol"
  lines: [67, 74]
  has: "require(validators[signer] > 0,\"invalid signature\");"
  says: "addValidator requires a signature from a registered validator"
  for: [evidence-2, what]
- id: "add-validator-set"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "contracts/Kumo.sol"
  line: 76
  has: "validators[validator] = block.timestamp;"
  says: "addValidator records the new validator key"
  for: [evidence-2, what]
- id: "remove-validator"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "contracts/Kumo.sol"
  lines: [79, 88]
  has: "require(validators[signer] < validators[validator],\"seniority error\");"
  says: "removeValidator needs a validator registered earlier than the one it removes and clears the key"
  for: [evidence-2]
- id: "ecdsa"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "ECDSA.sol"
  line: 148
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "ECDSA.recover calls the ecrecover precompile directly"
  for: [what]
- id: "no-proxy"
  storage: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the implementation slot is empty: this code is not behind a proxy"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgrade function, so the ECDSA check stays"
  for: [justification, notes]
- id: "last"
  tx: "0x1381f898981f998b015c0a740de27c9079d27fd6a31f05f71932bee0c3e3bf92"
  to: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  ok: true
  says: "the last signed withdrawal, in block 23,335,715"
  for: [evidence-3, notes]
- id: "signer"
  nonce: "0x362ddcc157804063b89c9d80a90a4b31db318f99"
  is: 2
  says: "the validator that signed it has sent 2 transactions from its account"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5284, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: withdraw recovers the validator with ECDSA, requires a registered validator and mints KUMO on the reserve curve; there is no owner, proxy or upgrade. The other card at this address is PQ-17, a different issue."
  claims: "0d3ebadb3da740be686fdf055e926c517a216203be77dab726bf48e631cf747d"
- who: "skylenet:T-01a2d23f-2fac-728c-8fff-a25eff8e436d, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000: withdraw recovers a registered validator and only mints KUMO (reserve 98.9M); no owner, proxy or upgrade exists and the contract holds no ETH."
  claims: "e2b19f597c7d94b70f21078dc504a107659e9903aab89dc5a77618e574563013"
related:
- kumo-9d7ad8b4-rotate-signer-before-migrating
---

## What happens

This token mints KUMO to a miner whose points a registered validator signed with ECDSA. A quantum attacker who derives any validator key can sign itself any number of points, mint the reserve and dilute every holder.

## Evidence

- [withdraw](https://etherscan.io/address/0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab#code) recovers the signer with ECDSA and requires the recovered address to be a registered validator.
- The [verified source](https://etherscan.io/address/0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab#code) lets a registered validator add a validator key with addValidator and remove one registered later.
- The [last signed withdrawal](https://etherscan.io/tx/0x1381f898981f998b015c0a740de27c9079d27fd6a31f05f71932bee0c3e3bf92) was in September 2025.

## Reviewer notes

### Mechanism

withdraw(miner, points, start, end, signature) (Kumo.sol 23-65) recovers the signer of the eth-signed hash with ECDSA (32), requires validators[signer] > 0 (33) and mints along the reserve curve (56-59). addValidator and removeValidator take a registered validator's signature; the genesis validator can't be removed. No owner, no proxy. The last withdraw was in block 23,335,715 (10 September 2025), signed by the genesis validator 0x362ddcc1, whose account has sent 2 transactions. The validators can add and remove keys; no function changes the ECDSA check. Rated HIGH (exposure rubric): nobody can change the code or the check, and nothing lets the signers move holders to a new token. A forged signature only creates new KUMO (mint-only). No function of the contract takes KUMO back for something of value, and it holds nothing (holds-nothing), so no pooled value is released. The reserve of 98.9 million KUMO bounds the dilution and doesn't change the row.

### Checks

- eth_getCode at block 26,700,000: 11,127 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab: verified, name Kumo
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: minting without a curve: the reserve of 98.9 million KUMO is the bound.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: kept CRITICAL under the lead's ruling on live signers on #5187: the signers can't move the holders.
- 2026-12-25: confirmed for #5284 by siriusthemaster:reader-5284 (Grok). CRITICAL holds: one validator signature mints, the code has no owner or upgrade path, and validators cannot move existing holders.
- 2027-01-01: CRITICAL to HIGH, step 3 (rate by the fix and what it releases): a forged mint that only creates new units releases no pooled value (the census on #7302).
