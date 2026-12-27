---
id: contract-8c277b3e-frost-approved-deposits
format: 2
title: A Bitcoin pool credits deposits on one signing group's recoverable key
status: candidate
severity:
justification:
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265#code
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
- id: approver
  bytecode: "0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265"
  has: "4e677e6d523981d7c810a0af008dc4aeda64787c"
  says: "the approval contract is a constant of this code"
  for: [what, evidence-1, notes]
- id: group
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: threshold()(uint256)
  is: 2
  says: "two participants sign as one key"
  for: [what, notes]
- id: sent
  tx: "0xe2d9fb64347717c45dc99825f3f619bba5cb3eb587e427f7952e26125b4f3f32"
  to: "0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265"
  ok: true
  says: "the operation went through"
  for: [evidence-2]
- id: approved
  call: "0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265"
  data: "0x998736090000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000066d34881bc60cd22a367163a5300a1d43fb6ece47f100200000000000000000000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000365000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004400f7cd64a26615bbea9af094f0d8f71665aa7855cbd4a98b35a2973f4419a9eac000000000000000000000000000000000000000000000000000000000000010e02000000000101bc00dcea53f0b927bfd045789cc80daee5c26bdd700fdfe576e050e0b27ef10d0000000000ffffffff02e30e000000000000225120814b980f5061cf3342669a10c4bc56d1d97d8c5b9731bee0c403dfaeaf3cb35700000000000000003a6a38534d5031ab7ae09a1f5dd31f2abc3d7c9321a459ec3734011521cf80d67183197d915a1276572b752312220959ce2284376becb66ed9cf490247304402204617e8b1f15ea54d28e6c1ef16791d40a5a7d26366d2a46178e668f55e0c8b3f022064c309991b297d24de0729b07a6af6fbe1dd5aa12b4959ceec115dcdee70c76f012103161002c47a474fc3248df4e3ba6bfdc13fc07a04d0937f9310c6c1b66cd92a4f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d63c64e9d6f626bd6e2263d6d63c054a32b1b57fe40694f2513e6c65ac33382d7a52cc6fff9c5960e1a6971de9cd2deffee6109ae11c301c3c36389abd563b7e1ad3462f912c6bd5e4666deac3eef960c585b1879de31df709d883baa3bc24f49237d6f8b5d77369892c5b156b94f1f6a12ce7b6bceea277246d3e1243c4985bd77179fca6a8c5e9a1f4614d0afe04b768ecb3996a67d7dd33c466f9b9e37f18f51089812aeed6415d1d3fdf0040ba1116d1c9bd3d5145569b47c9c3d4f533ce05fa9f821051c54d195782c64f9c31ab29450df670a39144310e58a3ba8f627014ce6ea524e473eaef3511a19410a8a9123d6f15076f21e7fa45e7c133e0170469fd65ac6346c18d27a023fdeb1a7e20d5b712aa2ee478e58abf88dbee3e8766dbfaf5f981447662b6bcc8aa1a7d3d2219fde80c836480e5e499205e18a679b5f925f41645135ca12a35ec3df3d3e37640615fc8e557d8ac426b06ed643cd93e2c2f8c7d9c058d18c9df7edcef8f6fc93fdf88baf42c4c2c9b6eb1e1cf9ab4033e97a0fe1bd4f65e39e3069ab5702d1fde10a735b01de01534bc0ed0b7690a1fe0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ab7ae09a1f5dd31f2abc3d7c9321a459ec3734010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000022a92d032c00"
  from: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  at: 26643110
  is: "0x"
  says: "the operation passes one block before it was sent, with the group's approval recorded"
  for: [what, evidence-2, notes]
- id: not-approved
  call: "0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265"
  data: "0x998736090000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000066d34881bc60cd22a367163a5300a1d43fb6ece47f100200000000000000000000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000365000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004400f7cd64a26615bbea9af094f0d8f71665aa7855cbd4a98b35a2973f4419a9eac000000000000000000000000000000000000000000000000000000000000010e02000000000101bc00dcea53f0b927bfd045789cc80daee5c26bdd700fdfe576e050e0b27ef10d0000000000ffffffff02e30e000000000000225120814b980f5061cf3342669a10c4bc56d1d97d8c5b9731bee0c403dfaeaf3cb35700000000000000003a6a38534d5031ab7ae09a1f5dd31f2abc3d7c9321a459ec3734011521cf80d67183197d915a1276572b752312220959ce2284376becb66ed9cf490247304402204617e8b1f15ea54d28e6c1ef16791d40a5a7d26366d2a46178e668f55e0c8b3f022064c309991b297d24de0729b07a6af6fbe1dd5aa12b4959ceec115dcdee70c76f012103161002c47a474fc3248df4e3ba6bfdc13fc07a04d0937f9310c6c1b66cd92a4f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d63c64e9d6f626bd6e2263d6d63c054a32b1b57fe40694f2513e6c65ac33382d7a52cc6fff9c5960e1a6971de9cd2deffee6109ae11c301c3c36389abd563b7e1ad3462f912c6bd5e4666deac3eef960c585b1879de31df709d883baa3bc24f49237d6f8b5d77369892c5b156b94f1f6a12ce7b6bceea277246d3e1243c4985bd77179fca6a8c5e9a1f4614d0afe04b768ecb3996a67d7dd33c466f9b9e37f18f51089812aeed6415d1d3fdf0040ba1116d1c9bd3d5145569b47c9c3d4f533ce05fa9f821051c54d195782c64f9c31ab29450df670a39144310e58a3ba8f627014ce6ea524e473eaef3511a19410a8a9123d6f15076f21e7fa45e7c133e0170469fd65ac6346c18d27a023fdeb1a7e20d5b712aa2ee478e58abf88dbee3e8766dbfaf5f981447662b6bcc8aa1a7d3d2219fde80c836480e5e499205e18a679b5f925f41645135ca12a35ec3df3d3e37640615fc8e557d8ac426b06ed643cd93e2c2f8c7d9c058d18c9df7edcef8f6fc93fdf88baf42c4c2c9b6eb1e1cf9ab4033e97a0fe1bd4f65e39e3069ab5702d1fde10a735b01de01534bc0ed0b7690a1fe0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ab7ae09a1f5dd31f2abc3d7c9321a459ec3734010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000022a92d032c00"
  from: "0xba3d60883b35eb8836b38af0d4780833805bf5be"
  at: 26643110
  override:
    "0x4e677e6d523981d7c810a0af008dc4aeda64787c":
      stateDiff:
        "0x5c5af340c750dc1c1d92afa28cc6d6d861d7077be292955244e01c96f5349b3d": "0x0000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xf354d336"
  says: "the same call is refused once that approval is taken out of the approval contract"
  for: [what, evidence-2, notes]
- id: gateway
  call: "0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265"
  data: "0x4d7f490c"
  is: "0x00000000000000000000000095dcbdde3fada0c45ddbd57021aeda58283c1884"
  says: "the transfer gateway is already set"
  for: [notes]
- id: shares
  call: "0xf94e45d79384df125c8b33118188be9a754364c4"
  fn: totalSupply()(uint256)
  is: 8260000000000
  says: "the pool has 8,260 gwei of shares, 826 satoshi at 18 decimals"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-4e677e6d-frost-approved-withdrawal]
---

## What happens

This contract turns Bitcoin deposits into a pool's shares: it checks that the deposit was mined and that a 2-of-2 signing group approved it. The group signs with one secp256k1 key. A quantum attacker who recovers that key can approve operations in the group's place.

## Evidence

- The [code](https://etherscan.io/address/0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265#code) uses up an approval of the [approval contract](https://etherscan.io/address/0x4e677e6d523981d7c810a0af008dc4aeda64787c#code) before it acts.
- [The one deposit credited so far](https://etherscan.io/tx/0xe2d9fb64347717c45dc99825f3f619bba5cb3eb587e427f7952e26125b4f3f32) uses up an approval of that contract; with the approval taken out, the same call is refused.

## Reviewer notes

### Mechanism

Part of the Bitcoin custody system whose approval contract, 0x4e677e6d, is a card of its own (contract-4e677e6d-frost-approved-withdrawal). A 2-of-2 FROST group signs one secp256k1 Schnorr signature over an operation; the coordinator 0x1e7aaacb checks it and 0x4e677e6d records the operation as approved, for one named contract to use once. 0x99873609 takes a Bitcoin transaction, its inclusion proof and an operation hash; it uses up the approval, has the deposit book 0xd9c6ad47 check the proof, and tells the pool 0xad083319 to mint. Two setters, one for a transfer gateway and one for an admission contract, work once each on an approval alone, and both are set.

### Checks

- eth_getCode at block 26,720,000: 18,867 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify and Etherscan for 0x8c277b3e253e70ddd295fa18ac83a15b3c8ea265: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Read from the decompiled bytecode and from the traces of the transactions; no source is verified.
- The system is small: 826 satoshi of shares in all at the block, and the group's deployer and two participants have sent every approved operation.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: reported for #5792: this contract began to use the group's approvals after the block #247 was scanned to.

### Questions

- Tried on a fork at the block, with a forged approval: naming the attacker as transfer gateway or admission contract is refused, because both are set for good, and the credited deposit can't be credited again. A new mint also needs a proven Bitcoin transaction to the group's address. Could a forger who controls that address send a deposit, mint, and take the Bitcoin back? Severity, impact and action wait for that.
