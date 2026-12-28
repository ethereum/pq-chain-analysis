---
id: contract-d8650559-frost-approved-escrow
format: 2
title: A Bitcoin pool's withdrawals rest on one signing group's recoverable key
status: confirmed
severity: LOW
justification: The callback registry's admitted pool is hardcoded; a forged approval that registers another pool changes nothing.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd86505597015b858bbc760ba10ba1cfdcd0721d7#code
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
action:
evidence_level: trace
checks:
- id: batches
  bytecode: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  has: "5cf59aef9ba74de6b710c943a111b81a1549d17e"
  says: "the batch contract is a constant of this code"
  for: [what, evidence-1]
- id: approver
  call: "0x5cf59aef9ba74de6b710c943a111b81a1549d17e"
  fn: authorization()(address)
  is: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  says: "the batch contract this escrow asks names the approval contract"
  for: [what, evidence-1, notes]
- id: group
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: threshold()(uint256)
  is: 2
  says: "two participants sign as one key"
  for: [what, notes]
- id: sent
  tx: "0x68b4c170d0e79e8bd88bee22234991c8d7c3ac0acf21fad88fd8d70b165ce253"
  to: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  ok: true
  says: "the operation went through"
  for: [evidence-2]
- id: approved
  call: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  data: "0xeac38da539dc27772ebce0699ac1a416cd814a8e1b970d470eebf3daea2993b1a3fe5ae80000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000012021f19f926243eb7be671c5c9e1a0302661486e747d0fd10ed0683d8c67250d5b000000000000000000000000000000000000000000000000000000000000007d02000000018189aa4d710890297bee6194331bb31f00b2c2fccc08d7799274666ef3e5f45c0000000000fdffffff02fc090000000000001600144c52c2235c964d7ec53567f6d8098b1d4ca78f763a03000000000000225120814b980f5061cf3342669a10c4bc56d1d97d8c5b9731bee0c403dfaeaf3cb3570000000000000000000000000000000000000000000000000000000000000000000000000000013af232e4646ee447e3bf79a0c82880da991992a30a548fb824ee7ca262e4131b"
  from: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  at: 26656975
  is: "0x"
  says: "the operation passes one block before it was sent, with the group's approval recorded"
  for: [what, evidence-2, notes]
- id: not-approved
  call: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  data: "0xeac38da539dc27772ebce0699ac1a416cd814a8e1b970d470eebf3daea2993b1a3fe5ae80000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000012021f19f926243eb7be671c5c9e1a0302661486e747d0fd10ed0683d8c67250d5b000000000000000000000000000000000000000000000000000000000000007d02000000018189aa4d710890297bee6194331bb31f00b2c2fccc08d7799274666ef3e5f45c0000000000fdffffff02fc090000000000001600144c52c2235c964d7ec53567f6d8098b1d4ca78f763a03000000000000225120814b980f5061cf3342669a10c4bc56d1d97d8c5b9731bee0c403dfaeaf3cb3570000000000000000000000000000000000000000000000000000000000000000000000000000013af232e4646ee447e3bf79a0c82880da991992a30a548fb824ee7ca262e4131b"
  from: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  at: 26656975
  override:
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0xbfe2d1efe720d8ffe5ef7da28e9f05642eb0431056a78fc6609e0aaec864eaa7": "0x0000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xf354d336"
  says: "the same call is refused once that approval is taken out of the approval contract"
  for: [what, evidence-2, notes]
- id: no-recovery
  call: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  fn: recovery()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: "no recovery contract is set"
  for: [notes]
- id: forged-payee
  call: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  data: "0xeac38da539dc27772ebce0699ac1a416cd814a8e1b970d470eebf3daea2993b1a3fe5ae800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000120eced82f6cb2f8f0c732393e6e86a8ea79256852116d4781c434171d571b19ef1000000000000000000000000000000000000000000000000000000000000007d02000000018189aa4d710890297bee6194331bb31f00b2c2fccc08d7799274666ef3e5f45c0000000000fdffffff02fc09000000000000160014eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee3a03000000000000225120814b980f5061cf3342669a10c4bc56d1d97d8c5b9731bee0c403dfaeaf3cb3570000000000000000000000000000000000000000000000000000000000000000000000000000013af232e4646ee447e3bf79a0c82880da991992a30a548fb824ee7ca262e4131b"
  from: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  at: 26656975
  override:
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x4e9040968cfaf03183bfd29cce5c53b1e91ce2953c14f7643843c2efe2686e88": "0x000000000000000000000000d86505597015b858bbc760ba10ba1cfdcd0721d7"
        "0xf37f49b1879a87d6678b756b4d6897100b315fdd891bd2b14a745a1b05d26edb": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x20b48473"
  says: "the recorded payment with another payee and a forged approval for it passes the approval and is refused by the custody policy"
  for: [notes]
- id: forged-payee-control
  call: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  data: "0xeac38da539dc27772ebce0699ac1a416cd814a8e1b970d470eebf3daea2993b1a3fe5ae800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000120eced82f6cb2f8f0c732393e6e86a8ea79256852116d4781c434171d571b19ef1000000000000000000000000000000000000000000000000000000000000007d02000000018189aa4d710890297bee6194331bb31f00b2c2fccc08d7799274666ef3e5f45c0000000000fdffffff02fc09000000000000160014eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee3a03000000000000225120814b980f5061cf3342669a10c4bc56d1d97d8c5b9731bee0c403dfaeaf3cb3570000000000000000000000000000000000000000000000000000000000000000000000000000013af232e4646ee447e3bf79a0c82880da991992a30a548fb824ee7ca262e4131b"
  from: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  at: 26656975
  reverts_with: "0xf354d336"
  says: "without the forged approval the same call is refused at the approval"
  for: [notes]
- id: batch-counter
  call: "0x5cf59aef9ba74de6b710c943a111b81a1549d17e"
  data: "0xaffed0e0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "the batch contract's counter is 2; naming a recovery contract needs it at 1"
  for: [notes]
- id: recovery-forged
  call: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  data: "0xe8e3df3c0000000000000000000000000000000000000000000000000000000000c0ffee1aa785e16e4c02a2f45f50d9432c407914890027881777a69889c255f28c4834"
  from: "0x00000000000000000000000000000000000c0de1"
  override:
    "0x3e850192644dd39122bee8ae7b08cda72c0ee5d2":
      stateDiff:
        "0x4f5e5294f88ab28c6c68274d6fe128542ffd68330e27bdaae417b7f767dd5447": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x0000000000000000000000000000000000c0ffee":
      code: "0x73d86505597015b858bbc760ba10ba1cfdcd0721d760005260206000f3"
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x90c474a4b9d39ae130f11fd3bf6ea873341bf36fab39729956b8f7c65c52bd40": "0x000000000000000000000000d86505597015b858bbc760ba10ba1cfdcd0721d7"
        "0x57faaa9372a37a52f706e04bf39382acc9bf0cfa532e2f4cde0697c9176a5bed": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x05088c0f"
  says: "a factory-marked stand-in named as recovery contract with a forged approval is refused at the batch counter"
  for: [notes]
- id: recovery-counter-control
  call: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  data: "0xe8e3df3c0000000000000000000000000000000000000000000000000000000000c0ffee1aa785e16e4c02a2f45f50d9432c407914890027881777a69889c255f28c4834"
  from: "0x00000000000000000000000000000000000c0de1"
  override:
    "0x3e850192644dd39122bee8ae7b08cda72c0ee5d2":
      stateDiff:
        "0x4f5e5294f88ab28c6c68274d6fe128542ffd68330e27bdaae417b7f767dd5447": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x0000000000000000000000000000000000c0ffee":
      code: "0x73d86505597015b858bbc760ba10ba1cfdcd0721d760005260206000f3"
    "0x5cf59aef9ba74de6b710c943a111b81a1549d17e":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0xf354d336"
  says: "with the counter set to 1 and no approval, the same call is refused at the approval"
  for: [notes]
- id: recovery-counter-forged
  call: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  data: "0xe8e3df3c0000000000000000000000000000000000000000000000000000000000c0ffee1aa785e16e4c02a2f45f50d9432c407914890027881777a69889c255f28c4834"
  from: "0x00000000000000000000000000000000000c0de1"
  override:
    "0x3e850192644dd39122bee8ae7b08cda72c0ee5d2":
      stateDiff:
        "0x4f5e5294f88ab28c6c68274d6fe128542ffd68330e27bdaae417b7f767dd5447": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x0000000000000000000000000000000000c0ffee":
      code: "0x73d86505597015b858bbc760ba10ba1cfdcd0721d760005260206000f3"
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x90c474a4b9d39ae130f11fd3bf6ea873341bf36fab39729956b8f7c65c52bd40": "0x000000000000000000000000d86505597015b858bbc760ba10ba1cfdcd0721d7"
        "0x57faaa9372a37a52f706e04bf39382acc9bf0cfa532e2f4cde0697c9176a5bed": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x5cf59aef9ba74de6b710c943a111b81a1549d17e":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "recovery script"
  says: "with the counter set to 1 and a forged approval it passes the approval and fails on the stand-in"
  for: [notes]
- id: guard-runs
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/3315983a1c02f39b1ac728b161333a20b9d93daf/frost-guards/output.txt"
  says: "the recorded runs: a changed payee is refused by the custody policy; naming a recovery contract is refused while the counter is 2"
  for: [notes]
- id: custody-key
  call: "0x94185d6b576b40d1ed3b3de87ead5001cfea7272"
  data: "0x7c6259c66302d309b377edfd90c725b62e43d6059613b634ce60c5051086d6e84b1e2d55"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020814b980f5061cf3342669a10c4bc56d1d97d8c5b9731bee0c403dfaeaf3cb357"
  says: "key-generation session 0x6302d309 published the group key 0x814b980f, the Taproot key the recorded payment's change goes back to"
  for: [notes]
- id: custody-session
  storage: "0x5cf59aef9ba74de6b710c943a111b81a1549d17e"
  slot: "0x0"
  is: "0x6302d309b377edfd90c725b62e43d6059613b634ce60c5051086d6e84b1e2d55"
  says: "the batch contract names that session"
  for: [notes]
- id: registry-slot
  storage: "0xd86505597015b858bbc760ba10ba1cfdcd0721d7"
  slot: 4
  is: "0x00000000000000000000000075e3043b1bfb1c81cd25873deddb5b5ed923c646"
  says: "this escrow's own storage names the callback registry, never a pool it registered itself"
  for: [what, evidence-3, notes]
- id: registry-hardcoded-pool
  bytecode: "0x75e3043b1bfb1c81cd25873deddb5b5ed923c646"
  has: "70f1ef7d5fce161c267ce69930d724fad0e2be64"
  says: "the callback registry's one admitted pool is a constant in its own code, not a value this escrow writes"
  for: [what, evidence-3, justification]
- id: pool-contract-independent
  bytecode: "0x70f1ef7d5fce161c267ce69930d724fad0e2be64"
  has: "d86505597015b858bbc760ba10ba1cfdcd0721d7"
  absent: true
  says: "the admitted pool's own code never names this escrow, so nothing it checks can come from this escrow's pool setter"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registry-hardcoded-pool/registry-slot: the callback registry's admitted pool is a constant in its own code, never this escrow's own storage, so a forged pool registration changes nothing it is asked."
  claims: "3dd2b842ab720e8f069aebd1770443f5b264a242842da57e9f88b28c583a3d77"
related: [contract-4e677e6d-frost-approved-withdrawal, contract-5c744626-risc0-groth16-oracle]
---

## What happens

This escrow holds pool shares while users wait for their Bitcoin, and burns them once the payment is mined. Each payment needs a 2-of-2 signing group's approval. A forged approval alone does not change a payee: the custody policy refuses it. A theft also needs a forged Bitcoin proof.

## Evidence

- The [code](https://etherscan.io/address/0xd86505597015b858bbc760ba10ba1cfdcd0721d7#code) uses up an approval of the [approval contract](https://etherscan.io/address/0x4e677e6d523981d7c810a0af008dc4aeda64787c#code) before it acts, which its batch contract names.
- [The one Bitcoin payment recorded so far](https://etherscan.io/tx/0x68b4c170d0e79e8bd88bee22234991c8d7c3ac0acf21fad88fd8d70b165ce253) uses up an approval of that contract; with the approval taken out, the same call is refused.
- The [callback registry](https://etherscan.io/address/0x75e3043b1bfb1c81cd25873deddb5b5ed923c646#code) checks withdrawal requests against one pool address fixed in its own code, not any value this escrow stores.

## Reviewer notes

### Mechanism

Part of the Bitcoin custody system whose approval contract 0x4e677e6d has its own card (contract-4e677e6d-frost-approved-withdrawal): a 2-of-2 FROST group signs one secp256k1 Schnorr signature per operation. 0xeac38da5 records a batch's signed Bitcoin transaction and uses up the approval; 0x9d15e4d3 later takes its inclusion proof and burns the shares. The proof trusts the RISC Zero oracle 0x5c744626 (contract-5c744626-risc0-groth16-oracle, MEDIUM), which carries what a forged proof could take.

Four setters use an approval. The deposit book's and the callback registry's are set and refuse again ("registry binding", "callback registry fixed"). No recovery contract is named, and the recovery setter (0xe8e3df3c) needs the batch contract 0x5cf59aef's counter at 1; it is 2, and every write to it in the decompiled bytecode adds one. A forged approval for a stand-in the factory 0x3e850192 marks as its own is refused at that counter. The pool setter (0x682ef07a) registers each pool once; it registered 0xad083319. Requests come only from a pool the callback registry 0x75e3043b admits; it holds no storage and asks the pool contract 0x70f1ef7d about the caller.

### Checks

- eth_getCode at block 26,720,000: 24,011 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify and Etherscan for 0xd86505597015b858bbc760ba10ba1cfdcd0721d7: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- The callback registry's runtime code has no SSTORE or SLOAD; an unknown caller is refused ("callback not admitted").
- 826 satoshi of shares in all at the block; the group's deployer and two participants sent every approved operation.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: reported for #5792: this contract began to use the group's approvals after the block #247 was scanned to.
- 2026-12-27: for #5828 by skylenet: the custody policy 0xcfe9ca94 refuses a forged approval's changed payee. Candidate kept.
- 2026-12-27: the owner's census session ruled on #5828: LOW once its questions close with a check.
- 2026-12-27: for #5828 by skylenet: the recovery setter is refused at the batch counter; the pool setter stays open, so candidate kept.
- 2026-12-28: question closed. Escrow slot 4 names the callback registry; no slot names a "registered pool", so the
  pool setter's write is not what the registry asks; the registry hardcodes one admitted pool, which never names this
  escrow. A forged approval can still write a new pool entry, but nothing downstream reads it. Settled LOW (#5828): a
  forged approval alone pays nothing out, directly or through a second pool.
