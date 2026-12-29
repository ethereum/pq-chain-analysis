---
id: contract-0c0988e8-owner-key
format: 2
title: "One forged owner key signs away this contract's USDC"
status: candidate
severity: LOW
justification: "One forged key signs the USDC away; the owner can hand ownership to a contract, which ends it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x0c0988e882ceffff0f8da4a645759265d2ca51a5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0c0988e882ceffff0f8da4a645759265d2ca51a5#code
  proxy_of: "0xd6e1d0a02d0ce7de41cfffcd9427dd114375bcaf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x157875c30f83729ce9c1e7a1568ec00250237862"
value:
  usd: 5842
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand ownership to a contract account that checks post-quantum signatures."
evidence_level: executed
checks:
- id: impl
  storage: "0x0c0988e882ceffff0f8da4a645759265d2ca51a5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d6e1d0a02d0ce7de41cfffcd9427dd114375bcaf"
  says: "the contract runs this code"
  for: [proxy_of, notes]
- id: answers
  selector: "0xd6e1d0a02d0ce7de41cfffcd9427dd114375bcaf"
  fn: isValidSignature(bytes32,bytes)
  says: "the code answers whether a message is signed"
  for: [what, evidence-1]
- id: recover
  bytecode: "0xd6e1d0a02d0ce7de41cfffcd9427dd114375bcaf"
  has: "810186905260019060a0016020604051602081039080840390855afa"
  says: "the signer is recovered by the ecrecover precompile"
  for: [what, evidence-1]
- id: owner
  call: "0x0c0988e882ceffff0f8da4a645759265d2ca51a5"
  fn: owner()(address)
  is: "0x157875c30f83729ce9c1e7a1568ec00250237862"
  says: "the owner whose signature counts"
  for: [what, evidence-3]
- id: owner-code
  code: "0x157875c30f83729ce9c1e7a1568ec00250237862"
  is: empty
  says: "the owner is a plain key"
  for: [what, evidence-3]
- id: hand-over
  call: "0x0c0988e882ceffff0f8da4a645759265d2ca51a5"
  data: "0xf2fde38b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x157875c30f83729ce9c1e7a1568ec00250237862"
  is: "0x"
  says: "the owner can hand ownership to a contract"
  for: [evidence-3, justification, action]
- id: hand-over-other
  call: "0x0c0988e882ceffff0f8da4a645759265d2ca51a5"
  data: "0xf2fde38b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts: true
  says: "anyone else is refused"
  for: [evidence-3]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x0c0988e882ceffff0f8da4a645759265d2ca51a5"]
  is: 2988858317
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf0929950000000000000000000000000c0988e882ceffff0f8da4a645759265d2ca51a500000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000000b2265bcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000415eb6e9153ad1ddea2f11a26fe735d5b09d6749a5528b1aa4bf8897a8e30a09677d8f8c58d0316a4d8449c424279021026509119fe4d052b21069b79b0271bc251b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x0c0988e882ceffff0f8da4a645759265d2ca51a5":
      stateDiff:
        "0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  is: "0x00000000000000000000000000000000000000000000000000000000b2265bcd"
  says: "with a test key as owner, one signature moves the contract's whole USDC to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf0929950000000000000000000000000c0988e882ceffff0f8da4a645759265d2ca51a500000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000000b2265bcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000411f90d58bbe5e6a6b3307f0a0625f1a7c2449db146318206a5487d977122df34878b50295cfeaf1611c94acf89a800ecaf2914f91f5346fbe5907a2fa326ba1b11c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x0c0988e882ceffff0f8da4a645759265d2ca51a5":
      stateDiff:
        "0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf0929950000000000000000000000000c0988e882ceffff0f8da4a645759265d2ca51a500000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000000b2265bcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000415eb6e9153ad1ddea2f11a26fe735d5b09d6749a5528b1aa4bf8897a8e30a09677d8f8c58d0316a4d8449c424279021026509119fe4d052b21069b79b0271bc251b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key registered, the same transfer is refused"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-0c0988e8-rotate-signer-before-migrating, contract-0c0988e8-signed-shortcut-lost]
---

## What happens

This contract tells other contracts whether a message is signed for it. It says yes when ECDSA recovers its owner. A quantum attacker who recovers the owner's key signs the contract's USDC over to itself.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xd6e1d0a02d0ce7de41cfffcd9427dd114375bcaf#code) recovers the signer with ecrecover and accepts the owner.
- In a simulation, one signature of a test owner moves all 2,989 USDC of [the contract](https://etherscan.io/address/0x0c0988e882ceffff0f8da4a645759265d2ca51a5) to the attacker through USDC's transfer by signature; another key is refused.
- The [owner](https://etherscan.io/address/0x157875c30f83729ce9c1e7a1568ec00250237862) is a plain key and can hand ownership to another account; anyone else is refused.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. USDC's own transfer by signature asks a contract holder's isValidSignature, and pays when it says yes. Any account can submit it.

The code before the last upgrade also accepted accounts from a stored list. I did not read whether today's does, so a hand-over of ownership may not be enough by itself. The new owner has to accept the hand-over. One known operator changes a setting: LOW.

### Checks

- eth_getCode at block 26,732,540: 855 bytes
- EIP-1967 implementation slot at block 26,732,540: 0xd6e1d0a02d0ce7de41cfffcd9427dd114375bcaf
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: 0x157875c30f83729ce9c1e7a1568ec00250237862
- Sourcify for 0x0c0988e882ceffff0f8da4a645759265d2ca51a5: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xd6e1d0a02d0ce7de41cfffcd9427dd114375bcaf: not verified
- value at block 26,732,540: 0.00 ETH + 28 priced tokens = $5,842
- The rating follows the split proposed to the census on #209 on 2026-12-29.

### Questions

Does the code still accept signers other than the owner? The version before the last upgrade read a stored list of them.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
