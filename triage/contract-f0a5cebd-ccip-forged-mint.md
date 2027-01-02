---
id: contract-f0a5cebd-ccip-forged-mint
format: 2
title: "Forged CCIP messages from Wemix mint CROW on Ethereum"
status: candidate
severity: HIGH
justification: "Forged CCIP signatures mint CROW at will; its router is fixed, so its own administration cannot switch the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf0a5cebdadf87d1a412617437047b96302f400fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pause the receiver and take away its minting right, or move CROW's bridge to a post-quantum route once one exists."
evidence_level: executed
checks:
- id: "receive"
  selector: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "ccipReceive((bytes32,uint64,bytes,bytes,(address,uint256)[]))"
  says: "the receiver takes CCIP messages"
  for: [what, evidence-1]
- id: "router"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "its router is CCIP's router"
  for: [what, evidence-1, evidence-2, notes]
- id: "no-setrouter"
  selector: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "setRouter(address)"
  absent: true
  says: "its code has no setRouter function"
  for: [evidence-3, justification, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["5142893604156789321", "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"]
  is: true
  says: "the router lists off-ramp 0xc1ecce58 for Wemix"
  for: [what, evidence-2, notes]
- id: "commit"
  source: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 310
  has: "uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);"
  says: "that off-ramp executes only messages under a root its commit store holds"
  for: [what, evidence-2, notes]
- id: "store"
  call: "0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2"
  data: "0x06285c69"
  is: "0x000000000000000000000000a4755cd68ca2092447c8c842659a2931f911032000000000000000000000000000000000000000000000000045849994fc9c7b15000000000000000000000000000000000000000000000000475f3a7c1964d2490000000000000000000000006c6dd4fca5a7b2f11aa3057ab573dd8878c76c5e0000000000000000000000003a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6"
  says: "its commit store is 0xa4755cd6"
  for: [what, evidence-2, notes]
- id: "recover"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "the commit store accepts roots on ECDSA signatures of its signers"
  for: [what, evidence-2, justification, notes]
- id: "quorum"
  source: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 230
  has: "if (rs.length != expectedNumSignatures) revert WrongNumberOfSignatures();"
  says: "a commit report needs F+1 signatures"
  for: [what, evidence-2, notes]
- id: "store-f"
  storage: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-2, notes]
- id: "store-live"
  call: "0xa4755cd68ca2092447c8c842659a2931f9110320"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the store accepts reports"
  for: [notes]
- id: "token-mint"
  source: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  file: "CROW.sol"
  line: 2353
  has: "function mint(address to, uint amount) public override onlyValidRole(minterRole) {"
  says: "CROW mints for an account that holds its minter role"
  for: [what, notes]
- id: "supply"
  call: "0x6325cf7b3b645de6355e37e0e88f6ff0030f9e97"
  fn: "totalSupply()(uint256)"
  is: 530682299820000000000
  says: "530 CROW exist"
  for: [what, evidence-1, notes]
- id: "delivery"
  tx: "0xa9cad36a4053faee5f3f3ba33a9fef546cf6ba83fe1c2301351bf44facb832dd"
  to: "0x3a129e6c18b23d18ba9e6aa14dc2e79d1f91c6c5"
  ok: true
  says: "the real Wemix delivery the simulation takes its message from"
  for: [evidence-1, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/62e70a1d69eab416e37a61cf0c2d3e85acb65961/ccip-minters/run-1.txt"
  says: "on a fork, the router's delivery mints 1,000,000 CROW to a stranger; another sender, chain or caller is refused"
  for: [what, evidence-1, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/62e70a1d69eab416e37a61cf0c2d3e85acb65961/ccip-minters/CrowMinter.t.sol"
  says: "the test that made it"
  for: [evidence-1, notes]
- id: "owner"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "owner()(address)"
  is: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  says: "the receiver's owner"
  for: [evidence-3, action, notes]
- id: "owner-key"
  code: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  is: "empty"
  says: "a plain key"
  for: [evidence-3, notes]
- id: "owner-sent"
  nonce: "0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70"
  min: 317
  says: "that has sent transactions, so it is live"
  for: [notes]
- id: "pausable"
  selector: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "pause()"
  says: "the receiver can be paused"
  for: [evidence-3, action, notes]
- id: "not-paused"
  call: "0xf0a5cebdadf87d1a412617437047b96302f400fc"
  fn: "paused()(bool)"
  is: false
  says: "and is not paused"
  for: [what, notes]
- id: "router-owner"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock owns the router"
  for: [justification, notes]
- id: "ramp-switch"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  data: "0xda5fcac80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000475f3a7c1964d249000000000000000000000000c1ecce580b2c96f4fd202fb7c2a259ece19a1bf20000000000000000000000000000000000000000000000000000000000000000"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "called by that timelock, the router drops the Wemix off-ramp"
  for: [justification, notes]
- id: "ramp-switch-other"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  data: "0xda5fcac80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000475f3a7c1964d249000000000000000000000000c1ecce580b2c96f4fd202fb7c2a259ece19a1bf20000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract mints CROW on Ethereum when CCIP's router delivers a message from its partner on Wemix. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints CROW to itself, any amount at once; 530 exist.

## Evidence

- The receiver's code is unverified; in [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/62e70a1d69eab416e37a61cf0c2d3e85acb65961/ccip-minters/run-1.txt), the router hands it [a real Wemix delivery](https://etherscan.io/tx/0xa9cad36a4053faee5f3f3ba33a9fef546cf6ba83fe1c2301351bf44facb832dd) with a new receiver and amount, and it mints 1,000,000 CROW.
- [CCIP's router](https://etherscan.io/address/0x80226fc0ee2b096224eeac085bb9a8cba1146f7d#readContract) lists [an off-ramp](https://etherscan.io/address/0xc1ecce580b2c96f4fd202fb7c2a259ece19a1bf2#code) for Wemix whose [commit store](https://etherscan.io/address/0xa4755cd68ca2092447c8c842659a2931f9110320#code) takes roots on 6 of 16 ECDSA signatures.
- Its [owner](https://etherscan.io/address/0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70), a plain key, can pause it; its code has no setRouter function.

## Reviewer notes

### Mechanism

The router calls ccipReceive with a message an off-ramp has executed; the receiver refuses another caller, another source chain and another sender than its partner 0x26e07c47 on Wemix, and mints the amount the message states to the account it names. The simulation took the message of a real delivery (block 20,717,812, off-ramp 0x3a129e6c) and changed its receiver and amount. The Wemix off-ramp 0xc1ecce58 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that commit store 0xa4755cd6 holds, which takes f+1 = 6 ECDSA signatures from a listed sender, whose keys are public; the older off-ramp 0x3a129e6c and the 2.0 off-ramp 0x408428bc also serve Wemix.

Who can change it: the owner, a plain key, can pause the receiver (the selector is there; not simulated). No function to change its router or upgrade it is known: the code is unverified, has no setRouter selector and is not a proxy. What the router delivers is CCIP's to change: its owner, CCIP's timelock 0x44835bbb, lists and drops the off-ramps (simulated for Wemix's). CROW's minter role is kept by a role contract this card did not read.

Rating: nobody in the receiver's own administration can switch what it trusts. CCIP's router is shared infrastructure: its timelock's switch could be made, but it counts only from the day Chainlink says it will (census, 2027-01-02). HIGH.

### Checks

- eth_getCode at block 26,740,000: 23,273 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x0f28d2d77c71150b3fba7e807dc3e7e17a6ecc70
- Sourcify and Etherscan for 0xf0a5cebdadf87d1a412617437047b96302f400fc: not verified
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- The same message id was accepted twice in the run: the receiver leaves replays to the off-ramps.

### Questions

- Who holds CROW's minter role besides this receiver, and can the role contract's admin take it away?

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed for #6611; the receiver has no verified source, so the evidence is a fork run of a real delivery.
- 2027-01-02: proposed MEDIUM for CCIP's off-ramp switch, then HIGH on the census's ruling (via the lead on #6611): a messaging layer's operator is shared infrastructure, not the receiver's administration.
