---
id: contract-5978c615-signer-key
format: 2
title: "One forged signer key drains this vault of its users' deposits"
status: confirmed
severity: CRITICAL
justification: "One forged key takes users' deposits, 20 ETH in one day; nothing can change the key or the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 136741
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop taking deposits, pay users back, and open a new vault that checks post-quantum signatures."
evidence_level: executed
checks:
- id: signer-slot
  storage: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  slot: '0xb'
  is: '0x0000000000000000000000001620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  says: the stored withdrawal signer is 0x1620e292…
  for:
  - what
  - evidence-3
- id: signer-compare
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 600b60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168373ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared for equality with the address in slot 0x0b
  for:
  - what
  - evidence-1
  - justification
- id: allgas
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 0390855afa
  says: the precompile is called with all remaining gas
  for:
  - evidence-1
- id: signer-eoa
  code: '0x1620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner-imm
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 7f00000000000000000000000096996f233c8449246c1f744d34f3e323bc5d87f3
  says: the owner checked by pause, unpause and the public-key setter is a constant in the code
  for:
  - notes
- id: userid
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 55736572204944206d7573742062652067726561746572207468616e2030
  says: 'deposits carry a user ID ("User ID must be greater than 0"): the vault holds its users'' deposits'
  for:
  - whose
  - what
- id: user-tx
  tx: '0xb1a00dcd88c2e562d8021de5a4f25df6bdc349cbfaa79bab71c1c5080b2459de'
  to: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  ok: true
  says: a real withdrawal sent to this address succeeds today
  for:
  - what
  - action
- id: no-write
  bytecode: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  has: "600b60006101000a815481"
  absent: true
  says: "no instruction sequence writes an address to the signer's slot"
  for: [evidence-3, justification, what]
- id: daily
  bytecode: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  has: "4572726f72207769746864726177616c206c696d6974"
  says: "a withdrawal above the daily limit reverts with Error withdrawal limit"
  for: [justification, notes]
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x5978c6153a06b141cd0935569f600a83eb44aeaa"]
  is: 63039767316732934606
  says: "the contract's ETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000004620000a75f395f5f620000045f5f735978c6153a06b141cd0935569f600a83eb44aeaa5af162000035573d5f5f3e3d5ffd5b62000144620000ab5f395f5f620001445f5f735978c6153a06b141cd0935569f600a83eb44aeaa5af16200006b573d5f5f3e3d5ffd5b62000024620001ef5f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af1620000a2573d5f5f3e3d5ffd5b60205ff39c9de1b711bd1621000000000000000000000000000000000000000000000001158e460913d00000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000a77ad0000000000000000000000000000000000000000000000000000000000000001777777777777777777777777777777777777777777777777777777777777777700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000419c81d1227ac3adfab1b796294f6792a2eb0b076d45ea78aeed993dd71e26f6c15f50f9a7ef88955afbcedf980bea679991a056285b284a451d7b8e8c1b2c1c5f1b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x5978c6153a06b141cd0935569f600a83eb44aeaa":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000006": "0x000000000000000000000000000000000000000000000000000000006b31a5cb"
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  is: "0x000000000000000000000000000000000000000000000001158e460913d00000"
  says: "with a test key as signer and the daily limit due for reset, one signature sends 20 ETH to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000004620000a75f395f5f620000045f5f735978c6153a06b141cd0935569f600a83eb44aeaa5af162000035573d5f5f3e3d5ffd5b62000144620000ab5f395f5f620001445f5f735978c6153a06b141cd0935569f600a83eb44aeaa5af16200006b573d5f5f3e3d5ffd5b62000024620001ef5f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af1620000a2573d5f5f3e3d5ffd5b60205ff39c9de1b711bd1621000000000000000000000000000000000000000000000001158e460913d00000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000a77ad0000000000000000000000000000000000000000000000000000000000000001777777777777777777777777777777777777777777777777777777777777777700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041d2c4eedaa42580a35f577ae96dbda5d912884b03a2b71c8ffc401093373f8c36772cb343e031d4b6e4933a2e14a2f8af577af17d3cacf9ad11ed005c4dc49e7b1c000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x5978c6153a06b141cd0935569f600a83eb44aeaa":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000006": "0x000000000000000000000000000000000000000000000000000000006b31a5cb"
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000004620000a75f395f5f620000045f5f735978c6153a06b141cd0935569f600a83eb44aeaa5af162000035573d5f5f3e3d5ffd5b62000144620000ab5f395f5f620001445f5f735978c6153a06b141cd0935569f600a83eb44aeaa5af16200006b573d5f5f3e3d5ffd5b62000024620001ef5f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af1620000a2573d5f5f3e3d5ffd5b60205ff39c9de1b711bd1621000000000000000000000000000000000000000000000001158e460913d00000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000a77ad0000000000000000000000000000000000000000000000000000000000000001777777777777777777777777777777777777777777777777777777777777777700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000419c81d1227ac3adfab1b796294f6792a2eb0b076d45ea78aeed993dd71e26f6c15f50f9a7ef88955afbcedf980bea679991a056285b284a451d7b8e8c1b2c1c5f1b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "without the test key on the list, the same call is refused"
  for: [notes]
- id: not-a-proxy
  storage: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-owner
  selector: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: each-function
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/486a462b260f009037f976607707675d94d752ba/vault-5978c615/README.md"
  says: "what each function reaches: money leaves only by the two that need the key's signature; the owner's three make no call"
  for: [what, justification, notes]
- id: owner-withdraw
  call: "0x96996f233c8449246c1f744d34f3e323bc5d87f3"
  data: "0x00000000"
  override:
    "0x96996f233c8449246c1f744d34f3e323bc5d87f3":
      code: "0x62000004620000a75f395f5f620000045f5f735978c6153a06b141cd0935569f600a83eb44aeaa5af162000035573d5f5f3e3d5ffd5b62000144620000ab5f395f5f620001445f5f735978c6153a06b141cd0935569f600a83eb44aeaa5af16200006b573d5f5f3e3d5ffd5b62000024620001ef5f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af1620000a2573d5f5f3e3d5ffd5b60205ff39c9de1b711bd1621000000000000000000000000000000000000000000000001158e460913d00000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000a77ad0000000000000000000000000000000000000000000000000000000000000001777777777777777777777777777777777777777777777777777777777777777700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000419c81d1227ac3adfab1b796294f6792a2eb0b076d45ea78aeed993dd71e26f6c15f50f9a7ef88955afbcedf980bea679991a056285b284a451d7b8e8c1b2c1c5f1b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "sent by the owner itself, a withdrawal that the stored key didn't sign is refused"
  for: [justification, notes]
- id: owner-pause
  call: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  data: "0x136439dd0000000000000000000000000000000000000000000000000000000000093a80"
  from: "0x96996f233c8449246c1f744d34f3e323bc5d87f3"
  is: "0x"
  says: "the owner can pause for seven days"
  for: [notes]
- id: owner-pause-longer
  call: "0x5978c6153a06b141cd0935569f600a83eb44aeaa"
  data: "0x136439dd0000000000000000000000000000000000000000000000000000000000093a81"
  from: "0x96996f233c8449246c1f744d34f3e323bc5d87f3"
  reverts: true
  says: "and not for a second more"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-slot, signer-compare and no-write settle the fixed key; taken sends 20 ETH with a test key, other-key is refused, and owner-withdraw shows the owner has no other exit."
  claims: "9a3915a0ad3b9c131160a44a934109bf4661dc1973212078494f68be6d227779"
related: [contract-5978c615-fixed-signer, contract-5978c615-sender-gas-limits]
---

## What happens

This vault holds its users' deposits and pays a withdrawal when one stored key signs it with ECDSA. No function replaces that key. A quantum attacker who recovers it signs withdrawals to itself until the vault is empty.

## Evidence

- [The code](https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa#code) recovers the signature with ecrecover and compares the signer with one stored address.
- In a simulation of a new day, a test key as signer sends 20 of [the vault](https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa)'s 63 ETH to the attacker; another key is refused.
- [The code](https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa#code) reads the stored signer in two places and writes it in none.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The withdrawal (0x11bd1621) hashes the amount, a withdrawal number, the currency, a second hash and the recipient, recovers the signer and pays. A limit applies per day and anyone can start the next day's: 20 ETH passes in the simulation, 25 ETH doesn't.

The owner can pause for up to seven days at a time and store another public key, which the check doesn't read. None of its three functions makes a call, so it can't move the money (check `each-function`). ETH and tokens leave only through 0x11bd1621 and 0xc1678cd8, and both need the same signer, so CRITICAL.

### Checks

- eth_getCode at block 26,732,540: 11,183 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify and Etherscan for 0x5978c6153a06b141cd0935569f600a83eb44aeaa: not verified
- value at block 26,732,540: 63.04 ETH + 2 priced tokens = $136,741
- The rating follows the split proposed to the census on #209 on 2026-12-29.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
- 2026-12-29: what the owner can do is now shown, function by function (#6034).
