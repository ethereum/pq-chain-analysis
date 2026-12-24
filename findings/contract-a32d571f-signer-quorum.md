---
id: contract-a32d571f-signer-quorum
format: 2
title: "USDC bridge pays batches signed by three of four forgeable validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys queue batches that pay out its USDC; the code is fixed, so funds must move to a new one."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3904f3da4399f6a03531c7abd8bc86bb8fa3bf0c"
value:
  usd: 23938
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum validator signatures and move the USDC there."
evidence_level: executed
checks:
- id: "anyone-submits"
  call: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  data: "0x2ba5ab6900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000440000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000019347bd0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000e1ad8f5e5183241f1f2dc99ab3d6dc6e4ce82b2b0000000000000000000000002bd81599f49b2fc5ec042ab82183a954850c1992000000000000000000000000e3ce654ff2604428eddbb49558fb21b3d63d11b0000000000000000000000000cf45559828212ebc0d690c6482e73f06fb9f5195000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c67c17895e1686b154d025da69aa88ff7dc3dcce67e8b519155a2c7609087847550a9beedf5febd49fd9abd3f3f6c370ab02e54d1fbc2a0764cbbfaf5779d80a0000000000000000000000000000000000000000000000000000000000000001bf6b218875b28c2185767c92ac96805223417b4616a4345f9504c3435043512b553343c314383bb6a3785f7b8f5a2dd8e078aeaa7a4472a82b64c5149b82c737f000000000000000000000000000000000000000000000000000000000000001ba855d5dc331171849b4f14fa1a0fcbb29eecf82b943be0470351e5574c59117a0f246c61ef0b2e06547044e496c8720bbd00abc5ff3f3d24e1fe6a0f42ebef38000000000000000000000000000000000000000000000000000000000000001cd59ede73850befd3af09b0d477d9cd496c63d8bb607099b405007a96844ec0755965e666acff0eb0674d43d74ade055ed4f523ea27455c7028299fcc4a61ee2f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000113e100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c52c1cd83ce0c055a79d125b361cba346c0fcae7"
  from: "0x1111111111111111111111111111111111111111"
  at: 26425860
  is: "0x"
  says: "the batch that relayer 0xf7d4 submitted in block 26,425,861 also passes when an unrelated address submits it"
  for:
  - evidence-1
- id: "threshold"
  bytecode: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  has: "63aaaaaaaa"
  says: "the code uses the power threshold 0xaaaaaaaa, two thirds of a 2^32 total"
  for:
  - action
  - what
  - evidence-2
  - justification
- id: "set-update"
  bytecode: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  has: "8060038190555084604001356005819055"
  says: "after the signature check the code stores a new set checkpoint in slot 3 and the set nonce in slot 5"
  for:
  - evidence-2
- id: "update-entry"
  bytecode: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  has: "63027ecf18"
  says: "the code dispatches selector 0x027ecf18, the signed set update"
  for:
  - evidence-2
- id: "set-nonce"
  storage: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  slot: "0x5"
  is: 0
  says: "the validator set has never been replaced"
  for:
  - notes
- id: "batch-tx"
  tx: "0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54"
  to: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  ok: true
  says: "a batch signed by three validators went through"
  for:
  - whose
  - what
  - evidence-1
  - justification
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"]
  is: 23942204123
  says: "the bridge holds about 23,928 USDC"
  for:
  - what
  - evidence-3
- id: "not-paused"
  call: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "checkpoint-4x"
  storage: "0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f"
  slot: "0x3"
  is: "0x7516339915171118da38ba021b400d3016c2076cbf9407d3ac0946baf6466a65"
  says: "the stored checkpoint is that of four validators of equal power (2^30 each), set nonce 0"
  for:
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the real batch recovered three validators' signatures against the four-validator checkpoint and threshold 0xaaaaaaaa, an unrelated sender passes, and the bridge is not paused"
  claims: "d91dd89bf76415dd0411cf5092f3deb3fd6c54c6f2556248a48c07ad085a94c1"
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the real batch recovered three validators' signatures against the four-validator checkpoint and threshold 0xaaaaaaaa, an unrelated sender passes, and the bridge is not paused"
  claims: "97212fe3a2d1ae0f4300a9adac6f20e6d0db166d67ad59eb5f026a030f0ca8b6"
related:
- contract-a32d571f-rotate-signer-before-migrating
---

## What happens

This bridge holds USDC. It pays batches of withdrawals that validators with over two thirds of the power sign with ECDSA, after a waiting period. There are four validators of equal power. A quantum attacker who derives three keys can queue batches that pay the USDC to any address.

## Evidence

- [A batch](https://etherscan.io/tx/0xe9299a8ab83cd45c1f3de7e72bd3d39f6db77003459f36a9ef50ee170d60cb54) signed by three validators went through; an unrelated account can submit one.
- The [code](https://etherscan.io/address/0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f#code) compares the signers' power with two thirds of the total, for batches and for changes of the validator set.
- It holds [23,928 USDC](https://etherscan.io/address/0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f).

## Reviewer notes

### Mechanism

Unverified, read from bytecode. 0x2ba5ab69 takes the validator set, its powers, signatures and a batch, checks the set against the checkpoint in slot 3, recovers each signature with ecrecover and needs power above 0xaaaaaaaa of 2^32. The batch waits a dispute window, then 0x035c6886 pays it without signatures. 0x027ecf18 installs a new set on the same check. The contract isn't a proxy and is not paused at the block. Rated MEDIUM (exposure rubric, step 3): a new bridge must be deployed and the funds moved by a batch the validators sign; they signed one in November 2026.

### Checks

- eth_getCode at block 26,700,000: 19,324 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x3904f3da4399f6a03531c7abd8bc86bb8fa3bf0c
- Sourcify and Etherscan for 0xa32d571fa4dc0011539a0c2fbc8fdfba1dd9a76f: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $23,938
- Ruled out: a caller check on batches: another sender's call passes.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; whose set to users (its batches pay the bridge's users); MEDIUM kept (exposure rubric, step 3: a new bridge that the validators sign the funds over to).
