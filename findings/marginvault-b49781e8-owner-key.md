---
id: marginvault-b49781e8-owner-key
format: 2
title: "One forged owner key signs away this margin vault's deposits"
status: confirmed
severity: LOW
justification: "One forged key signs the AUSD away; the owner can hand ownership to a contract, which ends it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  name: "MarginVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb49781e8c39c75f413c1178f395bf68b0bee8d00#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x07af1c39ced2c2d47b5ac12fa5c98d10ae556218"
value:
  usd: 553
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand ownership to a contract account that checks post-quantum signatures."
evidence_level: executed
checks:
- id: ecdsa
  source: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  file: Vault.sol
  line: 50
  has: "ECDSA.recover(_hash, _signature) == owner()"
  says: "a signature counts only if ECDSA recovers the owner"
  for: [what, evidence-1, justification]
- id: approve
  source: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  file: Vault.sol
  line: 88
  has: "forceApprove(permit2, type(uint256).max)"
  says: "each asset is approved to Permit2 without limit"
  for: [evidence-1]
- id: allowance
  call: "0x00000000efe302beaa2b3e6e1b18d08d69a9012a"
  fn: allowance(address,address)(uint256)
  args: ["0xb49781e8c39c75f413c1178f395bf68b0bee8d00", "0x000000000022d473030f116ddee9f6b43ac78ba3"]
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: "Permit2 may move any amount of AUSD out of the vault"
  for: [what, evidence-1]
- id: owner
  call: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  fn: owner()(address)
  is: "0x07af1c39ced2c2d47b5ac12fa5c98d10ae556218"
  says: "the owner whose signature counts"
  for: [what, evidence-3]
- id: owner-code
  code: "0x07af1c39ced2c2d47b5ac12fa5c98d10ae556218"
  is: empty
  says: "the owner is a plain key"
  for: [what, evidence-3]
- id: hand-over
  call: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  data: "0xf2fde38b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x07af1c39ced2c2d47b5ac12fa5c98d10ae556218"
  is: "0x"
  says: "the owner can hand ownership to a contract"
  for: [evidence-3, justification, action]
- id: hand-over-other
  call: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  data: "0xf2fde38b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts: true
  says: "anyone else is refused"
  for: [evidence-3]
- id: deposit
  source: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  file: Vault.sol
  line: 26
  has: "function deposit(address _token, uint256 quantity) external"
  says: "anyone deposits and gets shares"
  for: [whose, what]
- id: held
  call: "0x00000000efe302beaa2b3e6e1b18d08d69a9012a"
  fn: balanceOf(address)(uint256)
  args: ["0xb49781e8c39c75f413c1178f395bf68b0bee8d00"]
  is: 87956872734
  says: "the contract's AUSD, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000184620000715f395f5f620001845f5f73000000000022d473030f116ddee9f6b43ac78ba35af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f7300000000efe302beaa2b3e6e1b18d08d69a9012a5af16200006c573d5f5f3e3d5ffd5b60205ff330f28b7a00000000000000000000000000000000efe302beaa2b3e6e1b18d08d69a9012a000000000000000000000000000000000000000000000000000000147aa35e1e000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000147aa35e1e000000000000000000000000b49781e8c39c75f413c1178f395bf68b0bee8d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004179b6de84799cba1c84420870ed27b97005330822583b06083d2d1707c2b197557338bbffdc5b32d54bdb3792b9be6fda3a4fefa335257c0a541527cc62cd55161c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xb49781e8c39c75f413c1178f395bf68b0bee8d00":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  is: "0x000000000000000000000000000000000000000000000000000000147aa35e1e"
  says: "with a test key as owner, one signature moves the contract's whole AUSD to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000184620000715f395f5f620001845f5f73000000000022d473030f116ddee9f6b43ac78ba35af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f7300000000efe302beaa2b3e6e1b18d08d69a9012a5af16200006c573d5f5f3e3d5ffd5b60205ff330f28b7a00000000000000000000000000000000efe302beaa2b3e6e1b18d08d69a9012a000000000000000000000000000000000000000000000000000000147aa35e1e000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000147aa35e1e000000000000000000000000b49781e8c39c75f413c1178f395bf68b0bee8d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041efb90d48d79ac6f099791d801c8531aebf53bbc9ed7866c5638e32b4e2f5a04826a168a2b5b27e9ee0a47f7bba5a94f73a9ef66cad9d0bd807689d72c98e9fb81b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xb49781e8c39c75f413c1178f395bf68b0bee8d00":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000184620000715f395f5f620001845f5f73000000000022d473030f116ddee9f6b43ac78ba35af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f7300000000efe302beaa2b3e6e1b18d08d69a9012a5af16200006c573d5f5f3e3d5ffd5b60205ff330f28b7a00000000000000000000000000000000efe302beaa2b3e6e1b18d08d69a9012a000000000000000000000000000000000000000000000000000000147aa35e1e000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000000000000000000000000000000000006b33136b00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000147aa35e1e000000000000000000000000b49781e8c39c75f413c1178f395bf68b0bee8d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004179b6de84799cba1c84420870ed27b97005330822583b06083d2d1707c2b197557338bbffdc5b32d54bdb3792b9be6fda3a4fefa335257c0a541527cc62cd55161c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key registered, the same transfer is refused"
  for: [notes]
- id: withdraw
  source: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  file: "Vault.sol"
  lines: [37, 46]
  has: "_burn(msg.sender, id, shares);"
  says: "anyone with shares withdraws their tokens; nothing asks the owner or a signature"
  for: [whose, justification, notes]
- id: shares
  call: "0xb49781e8c39c75f413c1178f395bf68b0bee8d00"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0xf90f803e3ee13e6ed5d22655d98193bafb1b8355", "318864198050317114806939717249614283050"]
  is: 77856100543
  says: "the largest depositor's shares of the AUSD"
  for: [whose, notes]
- id: out
  call: "0xf90f803e3ee13e6ed5d22655d98193bafb1b8355"
  data: "0x00000000"
  override:
    "0x07af1c39ced2c2d47b5ac12fa5c98d10ae556218":
      code: "0x62000024620000715f395f5f620000245f5f73b49781e8c39c75f413c1178f395bf68b0bee8d005af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f73b49781e8c39c75f413c1178f395bf68b0bee8d005af16200006c573d5f5f3e3d5ffd5b60205ff3f2fde38b000000000000000000000000ca11bde05977b3631167028862be2a173976ca118da5cb5b"
    "0xf90f803e3ee13e6ed5d22655d98193bafb1b8355":
      code: "0x62000004620000a75f395f5f620000045f5f7307af1c39ced2c2d47b5ac12fa5c98d10ae5562185af162000035573d5f5f3e3d5ffd5b62000044620000ab5f395f5f620000445f5f73b49781e8c39c75f413c1178f395bf68b0bee8d005af16200006b573d5f5f3e3d5ffd5b62000024620000ef5f3960205f620000245f5f7300000000efe302beaa2b3e6e1b18d08d69a9012a5af1620000a2573d5f5f3e3d5ffd5b60205ff300000000f3fef3a300000000000000000000000000000000efe302beaa2b3e6e1b18d08d69a9012a000000000000000000000000000000000000000000000000000000122095d0bf70a08231000000000000000000000000f90f803e3ee13e6ed5d22655d98193bafb1b8355"
  is: "0x00000000000000000000000000000000000000000000000000000012face79dd"
  says: "after the owner hands ownership to a contract, that depositor still withdraws all its AUSD"
  for: [evidence-3, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds; #6517's `withdraw` check (Vault.sol 37-46: anyone with shares withdraws, no owner or signature) and `out` (81.5M units out after hand-over) close the unproven gap. whose=users backed."
  claims: "fd291886d4f6a6745d89e76bb3eb9672c5d2a6e3fe7ca271490e3fa388ace6e6"
related: [marginvault-b49781e8-rotate-signer-before-migrating]
---

## What happens

This vault holds its depositors' money and tells Permit2 whether a transfer is signed for it. It says yes when ECDSA recovers its owner. A quantum attacker who recovers the owner's key signs the contract's AUSD over to itself.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xb49781e8c39c75f413c1178f395bf68b0bee8d00#code) accepts a message when ECDSA recovers the owner, and the vault lets Permit2 move all its tokens.
- In a simulation, one signature of a test owner moves all 87,957 AUSD of [the contract](https://etherscan.io/address/0xb49781e8c39c75f413c1178f395bf68b0bee8d00) to the attacker through Permit2; another key is refused.
- The [owner](https://etherscan.io/address/0x07af1c39ced2c2d47b5ac12fa5c98d10ae556218) is a plain key and can hand ownership to a contract; [a depositor](https://etherscan.io/address/0xf90f803e3ee13e6ed5d22655d98193bafb1b8355) still withdraws all its AUSD after that.

## Reviewer notes

### Mechanism

Permit2 asks the vault's isValidSignature (Vault.sol 49) and moves the tokens when it says yes. The vault approves each of its assets to Permit2 without limit (88). Any account can submit the signed transfer and name itself as recipient.

The owner's key is the only one that counts. An owner that is a contract never matches a recovered key, so handing ownership over closes the route at once, one known operator changing a setting: LOW. Depositors withdraw by direct calls (Vault.sol 37) and don't depend on it: the run hands ownership over and then withdraws one depositor's whole share.

### Checks

- eth_getCode at block 26,732,540: 9,642 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,732,540: 0x07af1c39ced2c2d47b5ac12fa5c98d10ae556218
- Sourcify for 0xb49781e8c39c75f413c1178f395bf68b0bee8d00: verified, name MarginVault
- value at block 26,732,540: 0.00 ETH + 1 priced token = $553

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511: added the withdraw function and a depositor's withdrawal after the hand-over; LOW holds.
