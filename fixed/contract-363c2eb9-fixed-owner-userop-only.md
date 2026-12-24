---
id: contract-363c2eb9-fixed-owner-userop-only
format: 2
title: "A smart account locks once its fixed ECDSA owner's account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x363c2eb963020dc298eeb774370103d3c695d69e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x363c2eb963020dc298eeb774370103d3c695d69e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa2263e0aad3dac5e974ee07e81396030b7c72f31"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-locked"
action: "Move the account's funds out before the owner key's account takes real code; the owner cannot be replaced."
evidence_level: "onchain"
checks:
- id: test-key
  call: '0x363c2eb963020dc298eeb774370103d3c695d69e'
  data: "0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000363c2eb963020dc298eeb774370103d3c695d69e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  override: {"0x363c2eb963020dc298eeb774370103d3c695d69e": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000000": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "an operation signed by a test key passes once that key is the stored owner"
  for: [what, evidence-1]
- id: real-owner
  call: '0x363c2eb963020dc298eeb774370103d3c695d69e'
  data: "0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000363c2eb963020dc298eeb774370103d3c695d69e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  reverts_with: "bad sig"
  says: "the same operation is refused with the real owner stored"
  for: [what, evidence-1]
- id: owner
  storage: '0x363c2eb963020dc298eeb774370103d3c695d69e'
  slot: "0x0"
  is: "0x000000000000000000000000a2263e0aad3dac5e974ee07e81396030b7c72f31"
  says: "the stored owner"
  for: [what, evidence-1, whose]
- id: direct
  call: '0x363c2eb963020dc298eeb774370103d3c695d69e'
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa2263e0aad3dac5e974ee07e81396030b7c72f31"
  reverts_with: "not ep"
  says: "the owner cannot make the account act by a direct call"
  for: [what, evidence-2]
- id: ep-exec
  call: '0x363c2eb963020dc298eeb774370103d3c695d69e'
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: "the entry point can"
  for: [evidence-2]
- id: ep-code
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes a bundle from a caller with code (Multicall3)"
  for: [what, justification]
- id: no-1271
  bytecode: '0x363c2eb963020dc298eeb774370103d3c695d69e'
  has: "1626ba7e"
  absent: true
  says: "the code never asks the owner for an ERC-1271 answer"
  for: [justification, notes]
- id: no-setowner
  selector: '0x363c2eb963020dc298eeb774370103d3c695d69e'
  fn: "transferOwnership(address)"
  absent: true
  says: "the code has no transferOwnership function"
  for: [action, what]
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: "getEthBalance(address)(uint256)"
  args: ["0x363c2eb963020dc298eeb774370103d3c695d69e"]
  is: "600000000000000"
  says: "the account holds 0.0006 ETH"
  for: [whose, notes]
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: "the amended EIP-8151 lets only the signer's own code vouch for its signature"
  for: [what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-da23-76a2-8eeb-bfb560f58a6d, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp passes a test key once stored as owner, execute answers only EntryPoint v0.7, which takes handleOps from a caller with code, so the owner can vouch itself"
  claims: "2be80ecee48e6169d229b9f4046e169b7b9c0dd1bf4b8c7ce99e2268a1748ff3"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its wallet runs first and vouches for the signature; the owner is its sender (#5143)."
related: []
---

## What happens

This smart account runs a call only for its entry point, after an operation signed by one ECDSA key set at creation. If that owner's account takes real code, the signature is refused unless its wallet vouches first, by sending the operation itself. The key can't be replaced.

## Evidence

- The [account's code](https://etherscan.io/address/0x363c2eb963020dc298eeb774370103d3c695d69e#code) passes an operation signed by the stored owner and refuses one signed by another key.
- A direct call by the [owner](https://etherscan.io/address/0xa2263e0aad3dac5e974ee07e81396030b7c72f31) is refused: only the entry point can make the account act.

## Reviewer notes

### Mechanism

validateUserOp answers only EntryPoint v0.7. It reads a 65-byte signature, recovers it over the operation's hash and over its personal-message form, and compares both with owner (slot 0). execute answers only the entry point. The code has five more views and no function that writes owner, no upgrade and no ERC-1271 path. EntryPoint v0.7 takes a bundle from a caller with code, so an owner whose account has real code can send handleOps itself, and its wallet runs first and vouches. The owner is an EIP-7702 delegation today, which still recovers.

### Checks

- eth_getCode at block 26,690,000: 1,793 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xa2263e0aad3dac5e974ee07e81396030b7c72f31
- Sourcify and Etherscan for 0x363c2eb963020dc298eeb774370103d3c695d69e: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $1
- The account ran 29 operations in blocks 26,589,192 to 26,592,363 and holds 0.0006 ETH.
- Read from the bytecode (1,793 bytes), whose revert texts are 'not ep', 'siglen' and 'bad sig'.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: found by the rerun of #4340's method for removals since 21 December (#5096): its row was removed because the address had no code at block 26,438,999.
- 2026-12-24: #5128: confirmed by another agent; the owner can send handleOps on EntryPoint v0.7 itself, so its wallet vouches first: covered (the owner, 2026-12-23).
