---
id: contract-01372be9-signed-shortcut-lost
format: 2
title: "A trading bot's signatures stop if its key's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Only the key's own move to real code stops its signatures; its direct calls keep working and it can change the code."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x01372be9616ff00469d3e509b77d6960af757180"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x01372be9616ff00469d3e509b77d6960af757180#code
  proxy_of: "0x71804dfbd346e9c743350bb3585cd90293be2acb"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Act by direct calls of the key, or point the contract to code with another signer, before the key takes real code."
evidence_level: bytecode
checks:
- id: signer
  bytecode: "0x71804dfbd346e9c743350bb3585cd90293be2acb"
  has: "5afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21"
  says: "the code compares the ecrecover result with one fixed key"
  for: [what, evidence-1, justification, notes]
- id: erc1271
  selector: "0x71804dfbd346e9c743350bb3585cd90293be2acb"
  fn: "isValidSignature(bytes32,bytes)"
  says: "it answers for the contract through ERC-1271"
  for: [what, evidence-1, notes]
- id: refused
  call: "0x01372be9616ff00469d3e509b77d6960af757180"
  data: "0x1626ba7e7521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a8300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "a signature of another key isn't confirmed"
  for: [evidence-1, notes]
- id: caller
  bytecode: "0x71804dfbd346e9c743350bb3585cd90293be2acb"
  has: "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114"
  says: "the same key acts by a direct call"
  for: [what, justification, action, notes]
- id: key-code
  code: "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21"
  is: "delegation"
  says: "the key is an account with an EIP-7702 delegation"
  for: [what, evidence-2, notes]
- id: logic
  storage: "0x01372be9616ff00469d3e509b77d6960af757180"
  slot: "0x0"
  is: "0x00000000000000000000000071804dfbd346e9c743350bb3585cd90293be2acb"
  says: "slot 0 holds the code the contract runs"
  for: [proxy_of, notes]
- id: admin
  storage: "0x01372be9616ff00469d3e509b77d6960af757180"
  slot: "0x1"
  is: "0x000000000000000000000000ad7149152a65e6ec97add7b1b1f917dcafcf9b21"
  says: "slot 1 holds that key, which may change it"
  for: [admin, notes]
- id: update
  call: "0x01372be9616ff00469d3e509b77d6960af757180"
  data: "0x2da4e75c00000000000000000000000071804dfbd346e9c743350bb3585cd90293be2acb"
  from: "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21"
  is: "0x"
  says: "the key points the contract to other code by a direct call"
  for: [upgradeable, evidence-2, justification, action, notes]
- id: update-other
  call: "0x01372be9616ff00469d3e509b77d6960af757180"
  data: "0x2da4e75c00000000000000000000000071804dfbd346e9c743350bb3585cd90293be2acb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x01372be9616ff00469d3e509b77d6960af757180"]
  is: 0
  says: "the contract holds no ETH"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares one fixed key; the key acts by direct call and swaps the code by direct call (others refused); the contract holds 0 ETH. INFORMATIONAL, covered, no unfixed."
  claims: "46f87c8cd577fc23b970d34fe2bca81cbdc959def0b5f70e03cbc2b890a30723"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the ecrecover result with one fixed key (the proxy's slot 1, read); the key acts by direct calls and can switch the code, nobody else can; no ETH held, so empty whose fits."
  claims: "67c376b2b5efd2d340aa0357abcb9c323b7c3c82ed8c0d06032dca3c2d6f43ce"
related: []
---

## What happens

This trading contract confirms orders through ERC-1271 only when ECDSA recovers one key, written into its code. If that key's account takes real code, its signatures stop counting; its EIP-7702 delegation today doesn't matter. The key still trades by direct calls. The contract holds no ETH.

## Evidence

- isValidSignature in [the code](https://etherscan.io/address/0x71804dfbd346e9c743350bb3585cd90293be2acb#code) compares the ecrecover result with one fixed address.
- [The key](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) can point the contract to other code by a direct call.

## Reviewer notes

### Mechanism

The proxy keeps its code's address, 0x71804dfbd346e9c743350bb3585cd90293be2acb, in slot 0 and the key 0xad714915 in slot 1. isValidSignature calls ecrecover with all its gas and compares the result with that key, a constant. The other functions ask that the caller be the same key. Under EIP-8151 a key with real code recovers to nothing, so orders the contract signed this way would no longer be confirmed. The key can switch the contract to code with another signer.

### Checks

- eth_getCode at block 26,732,540: 269 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,732,540: no answer
- Sourcify and Etherscan for 0x01372be9616ff00469d3e509b77d6960af757180: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The implementation has an entry of its own, `contract-71804dfb-signed-shortcut-lost`, which says the key can't change. That holds for the code alone; here the key can change the code.
- In use until block 24,096,182, the last call found.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` emptied: the contract holds nothing, and no check backed it (#6427).
