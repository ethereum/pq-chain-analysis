---
id: contract-1fca087c-signed-shortcut-lost
format: 2
title: Signed trade entry fails for approved senders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed entry breaks, and only for a sender that moves to real code; the unsigned entry stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  code: bytecode
  code_url: https://etherscan.io/address/0x1fca087c1e5726c073558a8b3a0c82a364ebc159#code
  copies: 2
  family: f191f38907a43b892e059fd8a8b630c3
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 958
impact: liveness
action: Send trades through the unsigned entry from any approved sender whose account moves to real code.
evidence_level: bytecode
checks:
- id: signed-entry
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 5b610260615041565b6102693261060e56
  says: the signed entry (0xdc9bd510) first checks tx.origin against the approved list
  for:
  - what
- id: list-check
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 5b6001600160a01b03811660009081526002602052604090205460ff1661060b57
  says: the list check reads a flag for the address from the mapping at slot 2 and reverts when it is not set
  for:
  - evidence-2
  - what
- id: sig-is-origin
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 5b6000610655328686868661145b565b9050326001600160a01b0382161461067f57
  says: the helper hashes tx.origin with the call's parameters, recovers the signer, and requires it to equal tx.origin
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 5b600184828585604051600081526020016040526040516115529493929190615a3d565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: unsigned-entry
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 5b6113d33261060e565b6113db615080565b6113e6818585610686565b60008060006113f584866107ef56
  says: the unsigned entry (0xfde6db1d) checks tx.origin against the same list and runs the same route setup, with
    no recovery
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unsigned-exec
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 61141d848484846110e056
  says: the unsigned entry jumps to the same execution routine (0x10e0) the signed entry uses
  for:
  - action
  - what
- id: signed-exec
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 8560200151866040015187608001516110e056
  says: the signed entry jumps to the execution routine at 0x10e0
  for:
  - what
- id: withdraw-owner
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 5b610496336105c656
  says: withdraw (0xf3fef3a3) first checks msg.sender with the owner check
  for:
  - whose
- id: owner-check
  bytecode: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  has: 5b6000546001600160a01b03828116911614806105ef57506001546001600160a01b038281169116145b61060b
  says: the owner check accepts only the addresses stored in slots 0 and 1
  for:
  - whose
- id: owner0
  storage: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  slot: '0x0'
  is: '0x000000000000000000000000506a1003c66d943dfee90b1173634ab62c296666'
  says: the first owner is 0x506a1003c66d943dfee90b1173634ab62c296666
  for:
  - notes
- id: owner1
  storage: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  slot: '0x1'
  is: '0x000000000000000000000000d7ee81c778e2a4d789b3ff19e2c0b3b00c4e79d6'
  says: the second owner is 0xd7ee81c778e2a4d789b3ff19e2c0b3b00c4e79d6
  for:
  - notes
- id: owner0-listed
  storage: '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  slot: '0x943fbd443dd346f62641aed52f155942e6be69c3420fd3b9fa78e56db54bea8a'
  is: 1
  says: the first owner is on the approved list
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1fca087c1e5726c073558a8b3a0c82a364ebc159'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1fca087c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract: the signed entry requires an ECDSA signature recovering to tx.origin;
    an unsigned entry runs the same trade code. PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the signed entry recovers via precompile 1 and requires tx.origin, the unsigned entry runs the same trade code after the list check. Candidate on bytecode; PQ-19 INFORMATIONAL fits."
  claims: "9545fe93bb91b6504057be3bbecf7e4fc171d644cbc520c2799b60e733b2a8db"
related: []
---

## What happens

This unverified trading contract runs trade routes only for transaction senders on an approved list. One entry also needs an ECDSA signature that recovers to the sender; it fails once that account has real code. A second entry runs the same trade code with no signature.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x1fca087c1e5726c073558a8b3a0c82a364ebc159#code) recovers the signer with ECDSA and requires it to equal the transaction's sender.
- The [same bytecode](https://etherscan.io/address/0x1fca087c1e5726c073558a8b3a0c82a364ebc159#code) has a second trade entry that checks only the approved list, with no signature.

## Reviewer notes

### Mechanism

Bytecode only (unverified). Selector 0xdc9bd510 checks the approved list for tx.origin (helper at 0x060e: mapping at slot 2, byte nonzero), a deadline against block.timestamp, then calls the helper at 0x0646, which hashes tx.origin with the call's parameters (0x145b), recovers the signer through the precompile at address 1 with all remaining gas (0x152f-0x1563; 65-byte and 64-byte compact signatures), and requires the result to equal tx.origin. It then sets up the route (0x0686, 0x07ef) and executes it (0x10e0). Selector 0xfde6db1d checks the same list for tx.origin (0x13ca), runs the same setup (0x0686, 0x07ef) and the same execution (0x10e0) with no signature. Withdrawals (0xf3fef3a3) and an arbitrary call (0x4d33678a) are gated on msg.sender being one of two stored owners (slots 0 and 1: 0x506a1003c66d943dfee90b1173634ab62c296666, which is also on the approved list, and 0xd7ee81c778e2a4d789b3ff19e2c0b3b00c4e79d6). The disassembly shows no SSTORE, so the owners and the approved list are fixed since deployment. The contract holds no ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery STATICCALL is given GAS (all remaining gas), at 0x1562-0x1563.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a relayed or third-party signature: the recovered address must equal tx.origin, so the signer is always the sender itself; nothing is held by another party (not PQ-15).
- Ruled out: the sender losing the act: the unsigned entry 0xfde6db1d checks only the approved list and runs the same setup and execution code.
- Ruled out: a copy: the dossier lists one other address with this code; it is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
