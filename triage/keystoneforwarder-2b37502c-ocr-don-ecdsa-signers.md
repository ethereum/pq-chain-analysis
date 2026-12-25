---
id: keystoneforwarder-2b37502c-ocr-don-ecdsa-signers
format: 2
title: "Chainlink heartbeat forwarder accepts reports a quantum attacker could forge"
status: candidate
severity: LOW
justification: "A forged signer quorum only fakes a heartbeat time today; its owner can point the receiver elsewhere."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  name: "KeystoneForwarder"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb0fe2bb97ffb265264a4d753c87b64cd76961c19"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move the heartbeat to a forwarder that checks a post-quantum attestation before any receiver with funds uses this one."
evidence_level: source
checks:
- id: "real"
  call: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  data: "0x1128956500000000000000000000000003c4749d5f386f66f58d35ed5a2cd362cade2cad0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000008d010f49a51100687e536bb7069138d0ae84b982d9ec21502b10bf58df276cb1fa3f6b2d025700000001000000010050cfeed4c39050b0a60355c9291a178d3d822731c5d9396db0d5448f5d976336343166346635366163d82a97dd6bb0bfa4c0a6cb85a1050fe5cce381560000000000000000000000000000000000000000000000000000000000006b2d0256000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000e8c5803cee242acc6b76172d1e9f00040970c182c94f98f18b66772230773000000000000000000000000000000000000000000000000000000017ea5330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004111283560d93587853e874345dc9d6d74f76ac52584e7ab2d668b209b1e96bef55fb5506caf6af944b5f70bbafc1c54828465d77cc4c667b2bd8ff86f297c06e401000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a22c9731ef547c2e998fbfa50b4eed7c9f6d8622bd6173da79eae6cd438c52ac4b2b91c27a4198a288c16cafe605b8b0ebde8281d831eda47b101e5b3c3a3f960000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb0e9ac44a559faef8f8e90f36b236364738dbb60"
  at: 26699947
  is: "0x"
  says: "a real release, run again just before its block, succeeds"
  for:
  - what
  - evidence-2
- id: "altered1"
  call: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  data: "0x1128956500000000000000000000000003c4749d5f386f66f58d35ed5a2cd362cade2cad0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000008d010f49a51100687e536bb7069138d0ae84b982d9ec21502b10bf58df276cb1fa3f6b2d025700000001000000010050cfeed4c39050b0a60355c9291a178d3d822731c5d9396db0d5448f5d976336343166346635366163d82a97dd6bb0bfa4c0a6cb85a1050fe5cce381560000000000000000000000000000000000000000000000000000000000006b2d0256000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000e8c5803cee242acc6b76172d1e9f00040970c182c94f98f18b66772230773000000000000000000000000000000000000000000000000000000017ea5330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004111283560d93587853e870345dc9d6d74f76ac52584e7ab2d668b209b1e96bef55fb5506caf6af944b5f70bbafc1c54828465d77cc4c667b2bd8ff86f297c06e401000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a22c9731ef547c2e998fbfa50b4eed7c9f6d8622bd6173da79eae6cd438c52ac4b2b91c27a4198a288c16cafe605b8b0ebde8281d831eda47b101e5b3c3a3f960000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb0e9ac44a559faef8f8e90f36b236364738dbb60"
  at: 26699947
  reverts: true
  says: "with one digit of a signature changed, the same report is refused"
  for:
  - what
  - evidence-1
  - justification
- id: "ecdsa"
  source: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  file: "src/v0.8/keystone/KeystoneForwarder.sol"
  line: 288
  has: "address signer = ecrecover("
  says: "each report signature is recovered with ecrecover"
  for:
  - what
  - evidence-1
  - justification
- id: "count"
  source: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  file: "src/v0.8/keystone/KeystoneForwarder.sol"
  line: 280
  has: "if (f + 1 != signatures.length) revert InvalidSignatureCount(f + 1, signatures.length);"
  says: "f+1 signatures are needed"
  for:
  - what
  - evidence-1
- id: "listed"
  source: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  file: "src/v0.8/keystone/KeystoneForwarder.sol"
  line: 297
  has: "if (index == 0) revert InvalidSigner(signer);"
  says: "the signer must be configured"
  for:
  - what
  - evidence-1
- id: "config"
  source: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  file: "src/v0.8/keystone/KeystoneForwarder.sol"
  line: 224
  has: "function setConfig(uint32 donId, uint32 configVersion, uint8 f, address[] calldata signers) external onlyOwner {"
  says: "only the owner sets the signers"
  for:
  - action
  - notes
- id: "cfg-log"
  logs: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  topic: "0x4120bd3b23957dd423555817d55654d4481b438aa15485c21b4180c784f1a455"
  from: 24874205
  to: 24874205
  count: 1
  says: "the config of the DON in use: f = 1 and four signers"
  for:
  - what
  - evidence-1
- id: "receiver"
  call: "0x03c4749d5f386f66f58d35ed5a2cd362cade2cad"
  fn: "owner()(address)"
  is: "0xf99aa0a78d1eeb619f0e548465f6d67debcecc98"
  says: "the receiver answers to a Chainlink account that can point it elsewhere or retire it"
  for:
  - justification
  - action
- id: "time"
  storage: "0x03c4749d5f386f66f58d35ed5a2cd362cade2cad"
  slot: "0x3"
  is: "0x000000000000000000000000000000000000000000000000000000006b2d025b"
  says: "the receiver stores one timestamp"
  for:
  - what
  - evidence-2
  - justification
- id: "no-transfer"
  selector: "0x03c4749d5f386f66f58d35ed5a2cd362cade2cad"
  fn: "transfer(address,uint256)"
  absent: true
  says: "the receiver has no token transfer in its code"
  for:
  - what
  - justification
- id: "real-tx"
  tx: "0xc778add781135ec6ccd7d0a553146b692058de5e890180c44b57d48c325b0c12"
  to: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  ok: true
  says: "the report was delivered"
  for:
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This forwarder passes a report to a receiver once two of four Chainlink nodes sign it with ECDSA. A quantum attacker who derives two keys can forge reports. Its one receiver today only stores the report's time, so a forged report can fake a sign of life but take nothing.

## Evidence

- [report](https://etherscan.io/address/0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a#code) recovers each signature with ecrecover and needs two from the stored signers; with one changed, a real report is refused.
- [A report](https://etherscan.io/tx/0xc778add781135ec6ccd7d0a553146b692058de5e890180c44b57d48c325b0c12) reached the [receiver](https://etherscan.io/address/0x03c4749d5f386f66f58d35ed5a2cd362cade2cad), which only records its timestamps.

## Reviewer notes

### Mechanism

report (KeystoneForwarder.sol 260-312) reads the DON's config, needs f+1 signatures (f is 1, four signers), recovers each with ecrecover and calls onReport on the receiver the sender named. The one receiver in use, 0x03c4749d, holds one value, the last report's time, and moves no token or ETH. Rated LOW (exposure rubric): the check guards an auxiliary feature through which nothing can be taken. A receiver with funds behind it would make it MEDIUM, as for the other KeystoneForwarders. setConfig is the owner's, an RBACTimelock, and only replaces ECDSA signers.

### Checks

- eth_getCode at block 26,700,000: 8,591 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xb0fe2bb97ffb265264a4d753c87b64cd76961c19
- Sourcify for 0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a: verified, name KeystoneForwarder
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader: signers, f and the receiver's code read; that no other receiver is in use rests on delivery records no check here re-reads, so it stays a candidate.

### Questions

- Is 0x03c4749d the only receiver this forwarder delivers to? The reporter's delivery records (blocks 24,874,226 to 26,701,956) say so, and two earlier receivers, 0x56e22863 and 0x218283ec, stopped at blocks 25,295,573 and 25,094,280; a `logs` check of the forwarder's delivery event over a narrow range would settle the LOW rating.
