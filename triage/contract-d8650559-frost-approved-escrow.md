---
id: contract-d8650559-frost-approved-escrow
format: 2
title: A Bitcoin pool's withdrawals rest on one signing group's recoverable key
status: candidate
severity:
justification:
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
impact:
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-4e677e6d-frost-approved-withdrawal]
---

## What happens

This escrow holds pool shares while users wait for their Bitcoin, and burns them once the payment is mined. Each payment needs the approval of a 2-of-2 signing group with one secp256k1 key. A quantum attacker who recovers that key can approve operations in the group's place.

## Evidence

- The [code](https://etherscan.io/address/0xd86505597015b858bbc760ba10ba1cfdcd0721d7#code) uses up an approval of the [approval contract](https://etherscan.io/address/0x4e677e6d523981d7c810a0af008dc4aeda64787c#code) before it acts, which its batch contract names.
- [The one Bitcoin payment recorded so far](https://etherscan.io/tx/0x68b4c170d0e79e8bd88bee22234991c8d7c3ac0acf21fad88fd8d70b165ce253) uses up an approval of that contract; with the approval taken out, the same call is refused.

## Reviewer notes

### Mechanism

Part of the Bitcoin custody system whose approval contract, 0x4e677e6d, is a card of its own (contract-4e677e6d-frost-approved-withdrawal). A 2-of-2 FROST group signs one secp256k1 Schnorr signature over an operation; the coordinator 0x1e7aaacb checks it and 0x4e677e6d records the operation as approved, for one named contract to use once. 0xeac38da5 records the signed Bitcoin transaction of a batch and uses up the approval; 0x9d15e4d3 later takes its inclusion proof, burns the shares and pays the fee part on. Four setters (pool, deposit book, recovery and one more) use an approval too; the recovery contract is not set at the block, so an approval can still set one, if it was deployed by the factory 0x3e850192.

### Checks

- eth_getCode at block 26,720,000: 24,011 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify and Etherscan for 0xd86505597015b858bbc760ba10ba1cfdcd0721d7: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Read from the decompiled bytecode and from the traces of the transactions; no source is verified.
- The system is small: 826 satoshi of shares in all at the block, and the group's deployer and two participants have sent every approved operation.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: reported for #5792: this contract began to use the group's approvals after the block #247 was scanned to.
- 2026-12-27: for #5828 by skylenet: a forged approval does not change a payment's payee (the custody policy 0xcfe9ca94 refuses it); the proof of payment trusts the RISC Zero oracle, a card of its own (contract-5c744626-risc0-groth16-oracle). Candidate kept with a narrower question.

### Questions

- Can a forged approval name, through the escrow's setters, a contract that answers a pool's calls, or a recovery contract made by the factory 0x3e850192, and take escrowed shares with it? Shares leave only by a burn after a proven payment, which the custody policy ties to the requests' scripts (run at block 26,656,975), or by a refund to the request's owner.
- If not, is this LOW (nothing can be taken through the check) or not affected? Asked of the lead on #5828.
