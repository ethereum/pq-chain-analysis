---
id: keystoneforwarder-2b37502c-ocr-don-ecdsa-signers
format: 2
title: "Chainlink heartbeat forwarder accepts reports a quantum attacker could forge"
status: confirmed
severity: MEDIUM
justification: "Two forged keys push any report to any receiver that trusts it; the fix is a new forwarder that receivers move to."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a"
  name: "KeystoneForwarder"
  project: chainlink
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
action: "Deploy a forwarder that checks a post-quantum attestation and have receivers trust that one."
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
- id: project
  ref: https://github.com/smartcontractkit/chainlink/blob/16f1529856a575c8d2091a16033a8d0371408d96/contracts/src/v0.8/keystone/KeystoneForwarder.sol
  says: Chainlink's own repository holds this forwarder's source, identical to the verified code
  for:
  - project
- id: owner
  call: '0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a'
  fn: owner()(address)
  is: '0xb0fe2bb97ffb265264a4d753c87b64cd76961c19'
  says: the forwarder's owner, which sets the signers, is 0xb0fe2bb9...
  for:
  - what
  - admin
  - action
  - notes
- id: owner-impl
  source: '0xb0fe2bb97ffb265264a4d753c87b64cd76961c19'
  file: src/RBACTimelock.sol
  line: 62
  has: contract RBACTimelock is AccessControlEnumerable, IERC721Receiver, IERC1155Receiver {
  says: the owner is a verified RBACTimelock contract
  for:
  - what
  - notes
- id: cfg-log
  logs: '0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a'
  topic: '0x4120bd3b23957dd423555817d55654d4481b438aa15485c21b4180c784f1a455'
  from: 24874205
  to: 24874205
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000034420da52ccce9386d86d7bff5a7a0e02887cee0
  says: 'the config of the DON in use: f = 1 and four signers'
  for:
  - what
  - evidence-1
- id: recv-window
  logs: '0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a'
  topic: '0x3617b009e9785c42daebadb6d3fb553243a4bf586d07ea72d65d80013ce116b5'
  from: 26690001
  to: 26700000
  count: 268
  says: 268 reports were delivered in the last 10,000 blocks before the block
  for:
  - what
  - evidence-3
  - notes
- id: recv-one
  logs: '0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a'
  topic: '0x3617b009e9785c42daebadb6d3fb553243a4bf586d07ea72d65d80013ce116b5'
  topics:
  - '0x00000000000000000000000003c4749d5f386f66f58d35ed5a2cd362cade2cad'
  from: 26690001
  to: 26700000
  count: 268
  says: all 268 reports in those blocks went to receiver 0x03c4749d
  for:
  - what
  - evidence-3
  - notes
- id: recv-switch
  logs: '0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a'
  topic: '0x3617b009e9785c42daebadb6d3fb553243a4bf586d07ea72d65d80013ce116b5'
  topics:
  - '0x00000000000000000000000003c4749d5f386f66f58d35ed5a2cd362cade2cad'
  from: 25295574
  to: 25305573
  count: 266
  says: in the 10,000 blocks after the last old-receiver delivery, all 266 went to 0x03c4749d
  for:
  - what
  - notes
- id: recv-old1
  logs: '0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a'
  topic: '0x3617b009e9785c42daebadb6d3fb553243a4bf586d07ea72d65d80013ce116b5'
  topics:
  - '0x00000000000000000000000056e22863493351ad162c750a7d9fa476dbd7102b'
  from: 25295573
  to: 25295573
  count: 1
  says: the earlier receiver 0x56e22863 received its last report at block 25,295,573
  for:
  - what
  - evidence-3
  - notes
- id: recv-old2
  logs: '0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a'
  topic: '0x3617b009e9785c42daebadb6d3fb553243a4bf586d07ea72d65d80013ce116b5'
  topics:
  - '0x000000000000000000000000218283ecc3c7325671abe2f89b337108f47b14df'
  from: 25094280
  to: 25094280
  count: 1
  says: the earlier receiver 0x218283ec received its last report at block 25,094,280
  for:
  - what
  - evidence-3
  - notes
- id: recv-code
  code: '0x03c4749d5f386f66f58d35ed5a2cd362cade2cad'
  is: contract
  bytes: 2275
  says: the receiver is an unverified 2,275-byte contract
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aaf6-b209-717f-9520-3611a9c56a1c, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: report recovers two of four stored ECDSA signers; logs show 0x03c4749d is the only receiver since block 25,295,574, storing only a timestamp; the owner RBACTimelock sets the signers"
  claims: "962d43821c744f83ba0864be0bb7996d7b9012d726efe6f76d836c410e829df2"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM, as the other KeystoneForwarders: the sender names the receiver, so today's one receiver is use, not a guard; setConfig only replaces ECDSA signers and the code can't change."
  claims: "498cb6934d74e596eae64bae02414acc6ca6a3e5633eef5297928a4913a5805c"
related: []
---

## What happens

This forwarder passes a report to the receiver its sender names, once two of four Chainlink nodes sign it with ECDSA. A quantum attacker who derives two keys can forge reports to any receiver that trusts it. Its one receiver today only stores the report's time.

## Evidence

- [report](https://etherscan.io/address/0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a#code) recovers each signature with ecrecover and needs two from the stored signers; with one changed, a real report is refused.
- [A report](https://etherscan.io/tx/0xc778add781135ec6ccd7d0a553146b692058de5e890180c44b57d48c325b0c12) reached the [receiver](https://etherscan.io/address/0x03c4749d5f386f66f58d35ed5a2cd362cade2cad), which only records its timestamps.
- In the last 10,000 blocks, 268 of 268 reports went to [that receiver](https://etherscan.io/address/0x03c4749d5f386f66f58d35ed5a2cd362cade2cad); two earlier receivers stopped at blocks 25,295,573 and 25,094,280.

## Reviewer notes

### Mechanism

report (KeystoneForwarder.sol 260-312) reads the DON's config, needs f+1 signatures (f is 1, four signers), recovers each with ecrecover and calls onReport on the receiver the sender named. The forwarder delivered to three receivers in all: 0x03c4749d today and since block 25,295,574, and earlier 0x56e22863 and 0x218283ec, whose last deliveries are at blocks 25,295,573 and 25,094,280. The 10,000 blocks after the last of them and the 10,000 blocks before the block each name only 0x03c4749d (266 of 266 and 268 of 268). That receiver is an unverified 2,275-byte contract whose code has no token transfer; it stores one timestamp (slot 3). Rated MEDIUM (exposure rubric, step 3), as the other KeystoneForwarders: the sender names the receiver, so any contract may come to trust it, and what today's receiver does is use, not a guard (the census on #5908). setConfig is the owner's, an RBACTimelock, and only replaces ECDSA signers; the contract is not upgradeable.

### Checks

- eth_getCode at block 26,700,000: 8,591 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xb0fe2bb97ffb265264a4d753c87b64cd76961c19, a verified RBACTimelock
- Sourcify for 0x2b37502c43ae6baa9ae298b6460d3a7d99661b0a: verified, name KeystoneForwarder; the same source is in Chainlink's repository at commit 16f15298
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- The receiver 0x03c4749d: 2,275 bytes, no verified source, ETH 0, storage slot 3 = last report time, no transfer selector.
- Deliveries: 268 logs in blocks 26,690,001-26,700,000, all to 0x03c4749d; 266 logs in 25,295,574-25,305,573, all to 0x03c4749d; one each to 0x56e22863 at 25,295,573 and 0x218283ec at 25,094,280.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader: signers, f and the receiver's code read; that no other receiver is in use rests on delivery records no check here re-reads, so it stays a candidate.
- 2026-12-25: confirmed: delivery logs show 0x03c4749d is the only receiver since block 25,295,574; two earlier receivers last received at blocks 25,295,573 and 25,094,280; the receiver stores one timestamp and has no token transfer.
- 2026-12-28: LOW to MEDIUM for #5908 (the census ruling on closed paths, 2026-12-28): LOW had rested on what its one receiver does today.
