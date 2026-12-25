---
id: bittensorbridge-b65062fa-signer-key
format: 2
title: "Data feed takes readings on forgeable validator signatures"
status: confirmed
severity: LOW
justification: "A forged reading moves nothing here; the owner can replace the validators by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb65062fa87e2597bcca85ae60134ae6a4a50a961"
  name: "BittensorBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb65062fa87e2597bcca85ae60134ae6a4a50a961#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc220b3b5aa213515c507817bb6aa15b460b63e05"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a feed that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0xb65062fa87e2597bcca85ae60134ae6a4a50a961"
  file: "src/BittensorBridge.sol"
  line: 102
  has: "address s = ECDSA.recover(digest, signatures[i]);"
  says: "submitReading recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0xb65062fa87e2597bcca85ae60134ae6a4a50a961"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what, justification, action]
- id: "setter"
  source: "0xb65062fa87e2597bcca85ae60134ae6a4a50a961"
  file: "src/BittensorBridge.sol"
  line: 145
  has: "function addValidator"
  says: "addValidator changes who may sign"
  for: [evidence-2, what, justification, notes]
- id: "rules"
  source: "0xb65062fa87e2597bcca85ae60134ae6a4a50a961"
  file: "src/BittensorBridge.sol"
  lines: [94, 104]
  has: "if (!isValidator[s]) revert NotValidator(s);"
  says: "a reading needs at least threshold signatures from listed validators in rising order"
  for: [what, notes]
- id: "store"
  source: "0xb65062fa87e2597bcca85ae60134ae6a4a50a961"
  file: "src/BittensorBridge.sol"
  lines: [108, 114]
  has: "reading.price = price;"
  says: "a passing reading is only stored"
  for: [what, justification, notes]
- id: "threshold-setter"
  source: "0xb65062fa87e2597bcca85ae60134ae6a4a50a961"
  file: "src/BittensorBridge.sol"
  line: 161
  has: "function setThreshold(uint256 t) external onlyOwner {"
  says: "the owner sets the threshold"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitReading needs threshold signatures of listed validators in rising order (94-104, ECDSA.recover 102) and only stores the reading (108-114); the owner sets validators and threshold"
  claims: "7aa580872b55b74b2c8a7e1b7c961aefd23f4f62da52fb51dc93bb01fe9f2af4"
related:
- bittensorbridge-b65062fa-rotate-signer-before-migrating
---

## What happens

This contract stores a stress and price reading that enough of its listed validators signed with ECDSA. Any account may relay one. A quantum attacker who derives those keys can store a false reading.

## Evidence

- [submitReading](https://etherscan.io/address/0xb65062fa87e2597bcca85ae60134ae6a4a50a961#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addValidator](https://etherscan.io/address/0xb65062fa87e2597bcca85ae60134ae6a4a50a961#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

submitReading (BittensorBridge.sol 84-117) recovers each signature over an EIP-712 reading with ECDSA (102), requires listed validators in rising order, at least threshold of them, and stores the reading. addValidator (145) and the threshold are the owner's. Rated LOW (exposure rubric): nothing the contract holds can be taken; a contract that pays on the reading is a case of its own.

### Checks

- eth_getCode at block 26,700,000: 4,953 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xc220b3b5aa213515c507817bb6aa15b460b63e05
- Sourcify for 0xb65062fa87e2597bcca85ae60134ae6a4a50a961: verified, name BittensorBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: anyone relays a signed reading.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): a forged reading is only stored; LOW stands. Dropped a holdings sentence no balance check backed.
