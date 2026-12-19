---
id: contract-14d05044-fixed-gas-recovery
format: 2
title: Oraclize random-number contract rejects every proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The signature check gets a fixed 3,000 gas and the code cannot change, so randomness stops for good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14d05044a79eb54d6579b2099759e7248f694d8c'
  code: bytecode
  code_url: https://etherscan.io/address/0x14d05044a79eb54d6579b2099759e7248f694d8c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop using this contract for randomness; deploy a replacement that gives the signature check all available
  gas.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x14d05044a79eb54d6579b2099759e7248f694d8c'
  has: 6001610bb8f1
  says: the code calls the precompile at 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x14d05044a79eb54d6579b2099759e7248f694d8c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0x14d05044a79eb54d6579b2099759e7248f694d8c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-1
  - justification
- id: update
  selector: '0x14d05044a79eb54d6579b2099759e7248f694d8c'
  fn: update()
  says: the code exposes update(), which sends the Oraclize query
  for:
  - what
- id: callback
  selector: '0x14d05044a79eb54d6579b2099759e7248f694d8c'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize proof callback
  for:
  - what
- id: event
  bytecode: '0x14d05044a79eb54d6579b2099759e7248f694d8c'
  has: ab2f9e7e7e74d54a49792fd7ff57c497b14cd2bad49d7537937a5a527a50f0ac
  says: the code emits newRandomNumber_bytes, the event that delivers the number
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x14d05044a79eb54d6579b2099759e7248f694d8c'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same nonce at the block: nothing sent since'
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: Oraclize sender nonce at block 13,000,000
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: nonce at block 14,000,000 (January 2022)
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same nonce at the block: nothing sent since January 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-14d05044, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number contract: the only recovery call gives 0x01 a constant 3,000
    gas (6001610bb8f1), so under EIP-8151 every proof is rejected (a failure flag, no number). No proxy or upgrade
    path: PQ-14 CRITICAL by the fixed-gas rule, re-rated from MEDIUM. Holds 0 ETH; anyone can call update(); dormant
    because the connector no longer lists the known Oraclize senders, though its live owner can add senders. Refuter
    agreed; no corrections. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas check confirms 6001610bb8f1, a literal 3,000-gas call to ecrecover at 0x01, with no proxy or upgrade path; PQ-14's definition covers it exactly"
  claims: "1b90efd12fbf6fc9b8b44008cb0747b30905b5258add9aeb5bb1664446fcd809"
related: []
---

## What happens

Anyone can ask this contract for an Oraclize random number; the callback checks the signed proof with a fixed 3,000 gas. Under EIP-8151 that check fails, so every proof is rejected and no number arrives. It holds no ETH, and Oraclize's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x14d05044a79eb54d6579b2099759e7248f694d8c#code) calls the signature check at address 0x01 with a constant 3,000 gas and has no upgrade function.

## Reviewer notes

### Mechanism

Selectors: update() (0xa2e62045, payable, no caller check) sends an Oraclize random-DS query through the resolver stored in slot 0 (0x1d3b...06ed, resolving to connector 0x3dbd...dcf6, cached in slot 1). __callback(bytes32,string,bytes) (0x38bbfa50) requires msg.sender to equal the connector's cbAddress(), then runs the random-DS proof check; on success it stores 0 in slot 5 and logs newRandomNumber_bytes (topic 0xab2f9e7e...), otherwise stores 1 in slot 5. The proof check's signature recovery is the only call to 0x01: at 0x21d3 PUSH1 0x01 PUSH2 0x0bb8 CALL, then MLOAD of the shared input/output buffer. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the buffer still holds the hash, the signer comparison fails and the proof is rejected; nothing reverts, the callback just records failure. No DELEGATECALL, no EIP-1967 slot, no upgrade selector, owner() does not answer: no update path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed path: update() is open to anyone, and the connector's callback sender list could be extended by its admin, so the callback path is dormant, not closed for good; the two known senders are not in the connector's registered-sender mapping (slot 1) at the block.
- Ruled out: the other CALLs in the code forward gas minus a constant (GAS SUB) to Oraclize contracts, not to the precompile.
- Ruled out: an exploitable wrong verdict: a failed proof only stores a failure flag; no funds move.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
