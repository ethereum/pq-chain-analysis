---
id: bridgecore-00000000-rotate-signer-before-migrating
format: 2
title: Guardian keys of this message bridge must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a guardian moves its account to real code; the owner can install a new guardian set
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000081ff515989f2bed4c88ebc0aeba8d535'
  name: BridgeCore
  code: verified
  code_url: https://etherscan.io/address/0x0000000081ff515989f2bed4c88ebc0aeba8d535#code
  copies: 3
  family: 7a7adaded49b66e8144a703a5ea1f953
  upgradeable: 'no'
  admin: '0x41bc71f9e805ef9a3228e0b1973c8c4d8b492279'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new guardian set with updateGuardianSet before any guardian moves its account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x0000000081ff515989f2bed4c88ebc0aeba8d535'
  has: 6020604051602081039080840390855afa
  says: the code calls the ECDSA precompile with a staticcall forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  absent: true
  says: the code never asks a signer through ERC-1271
  bytecode: '0x0000000081ff515989f2bed4c88ebc0aeba8d535'
  has: 1626ba7e
  for:
  - what
- id: update
  selector: '0x0000000081ff515989f2bed4c88ebc0aeba8d535'
  fn: updateGuardianSet(address[])
  says: the code has updateGuardianSet to install a new guardian set
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x0000000081ff515989f2bed4c88ebc0aeba8d535'
  fn: owner()(address)
  is: '0x41bc71f9e805ef9a3228e0b1973c8c4d8b492279'
  says: the owner is set to a live address
  for:
  - action
  - evidence-1
  - justification
- id: ownernonce
  nonce: '0x41bc71f9e805ef9a3228e0b1973c8c4d8b492279'
  is: 25
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: set0
  call: '0x0000000081ff515989f2bed4c88ebc0aeba8d535'
  data: '0xfb3ac7a10000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000785e717a23e3aef423490d52e0593c433e6113a6000000000000000000000000f0a3fb5712638876a797071af79686b92b62758e000000000000000000000000443ff4f453c3bdcfe7eb136fc6a1b7958380348c000000000000000000000000941b1278cedb40fca8fa487ff2b8328a651dd26c000000000000000000000000f644409d1e29ab897482e06c0071165df53e4904'
  says: guardian set 0 holds five addresses
  for:
  - what
- id: idx
  call: '0x0000000081ff515989f2bed4c88ebc0aeba8d535'
  fn: currentGuardianSetIndex()(uint32)
  is: '0'
  says: set 0 is the current guardian set
  for:
  - notes
- id: publish
  says: the code has the message-publishing function
  bytecode: '0x0000000081ff515989f2bed4c88ebc0aeba8d535'
  has: 63ce29e0af
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eba8d535-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified code (the card first said unverified; the card check found it verified on Sourcify or
    Blockscout), read from bytecode and a decompile. A Wormhole-style core: publishMessage (0xce29e0af) emits LogMessagePublished
    for any sender; a VM-parsing view (0x600b9aa6) hashes the body and recovers each signature with a staticcall
    to the precompile (all gas forwarded), comparing it with guardianSet(currentGuardianSetIndex). currentGuardianSetIndex
    is 0 and set 0 holds five addresses. updateGuardianSet (0x66800950) is owner-only (Ownable, error 0x118cdaa7)
    and installs a new set, giving the old one a one-day grace period. owner() is an EOA. INFORMATIONAL PQ-17 (was
    LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes and the claims hold (owner-only updateGuardianSet confirmed by a call that reverts 0x118cdaa7 for a non-owner); a stored, owner-replaceable guardian set is PQ-17, INFORMATIONAL migration-notice with liveness impact, and the action names the real rotation function."
  claims: "03c0e97127c7eab30c58f037345d02f41d1064b1b484ec9e02b34557aca8b6bc"
related: []
---

## What happens

This contract publishes messages and checks them against a stored set of five guardian keys, recovered with ECDSA. A guardian whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Code](https://etherscan.io/address/0x0000000081ff515989f2bed4c88ebc0aeba8d535#code) calls the ECDSA precompile and has updateGuardianSet, callable by its owner.

## Reviewer notes

### Mechanism

Verified source; the checks read its bytecode. A Wormhole-style core: publishMessage (0xce29e0af) emits LogMessagePublished for any sender; a VM-parsing view (0x600b9aa6) hashes the body and recovers each signature with a staticcall to the precompile (all gas forwarded), comparing it with guardianSet(currentGuardianSetIndex). currentGuardianSetIndex is 0 and set 0 holds five addresses. updateGuardianSet (0x66800950) is owner-only (Ownable, error 0x118cdaa7) and installs a new set, giving the old one a one-day grace period. owner() is an EOA.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for guardians with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS.
- Ruled out: a proxy: no DELEGATECALL, upgradeable no.

### Questions

- Who runs this bridge and whether anything relies on its verified messages: no transaction called it in the 90 days to the block, and the five guardian addresses have never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
