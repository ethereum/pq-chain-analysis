---
id: contract-0ac7b114-owner-key
format: 2
title: "One forged owner key signs away this contract's stETH"
status: confirmed
severity: LOW
justification: "One forged key signs the stETH away; the owner can hand ownership to a contract, which ends it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf#code
  proxy_of:
  copies: 3
  family: '0x7e582ca993ae8364810bad31dfd70831117fd7bbf4288ceb7acf8385a4d4f4cb'
  upgradeable: "no"
  admin: "0x9309cd182b375b60807477e73316f1798ee57def"
value:
  usd: 8537
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand ownership to a contract account that checks post-quantum signatures."
evidence_level: executed
checks:
- id: isvalid
  selector: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  has: '600060018787878760405160008152602001604052604051612473'
  says: the code calls the ecrecover precompile (address 1) with all gas
  for:
  - what
  - evidence-1
- id: compare
  bytecode: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  has: 611516565b73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806107a357506002800160149054906101000a900460ff1680156107a257506002800160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b5b156107b957631626ba7e60e01b
  says: the recovered address is compared with owner(), or with the manager if the flag is set, before the magic value is returned
  for:
  - what
  - evidence-1
- id: config
  call: '0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf'
  data: '0x79502c55'
  is: 000000000000000000000000c15fa047259da2a8299575cad95059ecc1437cbd000000000000000000000000b7686dde15bcd9a554786a19e1708175fdc15d7c000000000000000000000000c54a88431d8e136f4bb1b2dc37533a282e65dd110000000000000000000000000000000000000000000000000000000000000000
  says: the registry, operator, manager and the manager-signature flag (0) at the block
  for:
  - notes
- id: owner
  call: "0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf"
  fn: owner()(address)
  is: "0x9309cd182b375b60807477e73316f1798ee57def"
  says: "the owner whose signature counts"
  for: [what, evidence-3]
- id: owner-code
  code: "0x9309cd182b375b60807477e73316f1798ee57def"
  is: empty
  says: "the owner is a plain key"
  for: [what, evidence-3]
- id: hand-over
  call: "0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf"
  data: "0xf2fde38b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9309cd182b375b60807477e73316f1798ee57def"
  is: "0x"
  says: "the owner can hand ownership to a contract"
  for: [evidence-3, justification, action]
- id: hand-over-other
  call: "0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf"
  data: "0xf2fde38b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts: true
  says: "anyone else is refused"
  for: [evidence-3]
- id: held
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: balanceOf(address)(uint256)
  args: ["0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf"]
  is: 803226523206030479
  says: "the contract's stETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620000e4620000a75f395f5f620000e45f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af162000035573d5f5f3e3d5ffd5b620000646200018b5f395f5f620000645f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af16200006b573d5f5f3e3d5ffd5b62000024620001ef5f3960205f620000245f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af1620000a2573d5f5f3e3d5ffd5b60205ff3d505accf0000000000000000000000000ac7b11449e3ffc2137dccb8371ebcee275e3aaf00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000b25a24465de148f000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000001b93b94ba0110e701d2f7e1a698413d20144320e08520835acc5b3b92a628d17141720ef4e25bc019ba3bca93ae3cd664998c377613810a95c1c4b3117e55c578423b872dd0000000000000000000000000ac7b11449e3ffc2137dccb8371ebcee275e3aaf00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000b25a24465de148f70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  is: "0x0000000000000000000000000000000000000000000000000b25a24465de148e"
  says: "with a test key as owner, one signature moves the contract's whole stETH to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620000e4620000a75f395f5f620000e45f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af162000035573d5f5f3e3d5ffd5b620000646200018b5f395f5f620000645f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af16200006b573d5f5f3e3d5ffd5b62000024620001ef5f3960205f620000245f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af1620000a2573d5f5f3e3d5ffd5b60205ff3d505accf0000000000000000000000000ac7b11449e3ffc2137dccb8371ebcee275e3aaf00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000b25a24465de148f000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000001b805de2d418b63823e6a22023f04e8240d4ab62336d65fa73976790e71b5b9fe70b65b1bd1da9d8615efdea24a36889392e0dd86b57793e1c63ee44f65476f67623b872dd0000000000000000000000000ac7b11449e3ffc2137dccb8371ebcee275e3aaf00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000b25a24465de148f70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620000e4620000a75f395f5f620000e45f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af162000035573d5f5f3e3d5ffd5b620000646200018b5f395f5f620000645f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af16200006b573d5f5f3e3d5ffd5b62000024620001ef5f3960205f620000245f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af1620000a2573d5f5f3e3d5ffd5b60205ff3d505accf0000000000000000000000000ac7b11449e3ffc2137dccb8371ebcee275e3aaf00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000b25a24465de148f000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000001b93b94ba0110e701d2f7e1a698413d20144320e08520835acc5b3b92a628d17141720ef4e25bc019ba3bca93ae3cd664998c377613810a95c1c4b3117e55c578423b872dd0000000000000000000000000ac7b11449e3ffc2137dccb8371ebcee275e3aaf00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000b25a24465de148f70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key registered, the same transfer is refused"
  for: [notes]
- id: out
  call: "0xb7686dde15bcd9a554786a19e1708175fdc15d7c"
  data: "0x00000000"
  override:
    "0x9309cd182b375b60807477e73316f1798ee57def":
      code: "0x62000024620000715f395f5f620000245f5f730ac7b11449e3ffc2137dccb8371ebcee275e3aaf5af162000035573d5f5f3e3d5ffd5b62000004620000955f3960205f620000045f5f730ac7b11449e3ffc2137dccb8371ebcee275e3aaf5af16200006c573d5f5f3e3d5ffd5b60205ff3f2fde38b000000000000000000000000cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd8da5cb5b"
    "0xb7686dde15bcd9a554786a19e1708175fdc15d7c":
      code: "0x62000004620000a75f395f5f620000045f5f739309cd182b375b60807477e73316f1798ee57def5af162000035573d5f5f3e3d5ffd5b62000064620000ab5f395f5f620000645f5f730ac7b11449e3ffc2137dccb8371ebcee275e3aaf5af16200006b573d5f5f3e3d5ffd5b620000246200010f5f3960205f620000245f5f73ae7ab96520de3a18e5e111b5eaab095312d7fe845af1620000a2573d5f5f3e3d5ffd5b60205ff300000000d9caed12000000000000000000000000abababababababababababababababababababab000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000b25a24465de148f70a08231000000000000000000000000abababababababababababababababababababab"
  is: "0x0000000000000000000000000000000000000000000000000b25a24465de148e"
  says: "after the owner hands ownership over, the depositor still withdraws all the stETH by a direct call"
  for: [evidence-3, justification, whose, notes]
- id: out-owner
  call: "0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf"
  data: "0xd9caed12000000000000000000000000abababababababababababababababababababab000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000b25a24465de148f"
  reverts: true
  says: "the owner can't withdraw it"
  from: "0x9309cd182b375b60807477e73316f1798ee57def"
  for: [whose, notes]
- id: depositor
  storage: "0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf"
  slot: "0x3"
  is: "0x000000000000000000000000b7686dde15bcd9a554786a19e1708175fdc15d7c"
  says: "the one account that deposits and withdraws"
  for: [whose, notes]
- id: depositor-code
  code: "0xb7686dde15bcd9a554786a19e1708175fdc15d7c"
  is: empty
  says: "that account is a plain key"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW fits: the plain-key owner (code empty) hands ownership to a contract; the depositor's direct withdrawal still works after (out, out-owner); whose=users: depositor-only, owner refused."
  claims: "7be4667980eff8a02e2246309dc04905915ba50097ad327ac1a6f69b78171f26"
related: [contract-0ac7b114-rotate-signer-before-migrating]
---

## What happens

This contract tells other contracts whether a message is signed for it. It says yes when ECDSA recovers its owner. A quantum attacker who recovers the owner's key signs the contract's stETH over to itself.

## Evidence

- [The code](https://etherscan.io/address/0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf#code) recovers the signer with ecrecover and accepts the owner.
- In a simulation, one signature of a test owner moves all 0.80 stETH of [the contract](https://etherscan.io/address/0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf) to the attacker through stETH's permit; another key is refused.
- The [owner](https://etherscan.io/address/0x9309cd182b375b60807477e73316f1798ee57def) is a plain key and can hand ownership to a contract; [the depositor](https://etherscan.io/address/0xb7686dde15bcd9a554786a19e1708175fdc15d7c) still withdraws all the stETH by a direct call after that.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. stETH's permit asks a contract holder's isValidSignature, and grants the allowance when it says yes. Any account can submit it and then take the tokens.

The manager's signature counts only while a flag is set, and it isn't. Handing ownership to a contract closes the route at once, one known operator changing a setting. The money stays reachable: the account in slot 3 withdraws tokens and ETH by direct calls, which don't depend on the owner (check out): LOW.

### Checks

- eth_getCode at block 26,732,540: 15,176 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,732,540: 0x9309cd182b375b60807477e73316f1798ee57def
- Sourcify and Etherscan for 0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf: not verified
- value at block 26,732,540: 4.62 ETH + 2 priced tokens = $8,537
- whose: one account, not the owner, withdraws everything; the owner is refused.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511, checked here too: ran the withdrawal after the hand-over; LOW holds.
