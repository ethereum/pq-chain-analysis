---
id: contract-9f98e620-rotate-signer-before-migrating
format: 2
title: Wallet co-signing operator must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the operator's account moves to real code; the owner can then register a new operator
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f98e620f086f90a83e39b1b6f2460bac9c70fdb'
  code: bytecode
  code_url: https://etherscan.io/address/0x9f98e620f086f90a83e39b1b6f2460bac9c70fdb#code
  proxy_of: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7fe6775907f93acc85981925a56ab881b40d513d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register a new operator key with addOperator and remove the old one before the operator's account moves
  to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  has: 6001608085825afa
  says: signatures are recovered by a call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: caller-match
  bytecode: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  has: 339336906106879261110b565b61069091611236565b16036106d857
  says: validate reverts unless the first signature recovers the calling account
  for:
  - what
- id: op-registered
  bytecode: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  has: 5b6001600160a01b03958616600081815260026020526040902054909695919491939060ff161561122a57
  says: the operator check fails unless the operator address is marked in the operators mapping
  for:
  - evidence-1
  - justification
  - what
- id: op-match
  bytecode: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  has: 33611152565b156106ca57
  says: validate runs the operator check and reverts when it fails
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: only-owner
  bytecode: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  has: 5b638b78c6d8195433036110fd57
  says: the owner check compares the caller with the stored owner and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-op
  bytecode: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  has: 5b9061085a6110ee565b6001600160a01b0391821692831561091457838552600260205260ff81862054166109075783855260026020528420805460ff19166001179055
  says: addOperator runs the owner check and marks the new operator in the operators mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rm-op
  bytecode: '0x52abb0966ee87dd5fa91b102b3c06e8673879a75'
  has: 5b61073c6110ee565b6001600160a01b031680845260026020528184205490929060ff1615610796575081835260026020528220805460ff19169055
  says: removeOperator runs the owner check and clears the operator's mark
  for:
  - action
  - evidence-2
- id: owner
  call: '0x9f98e620f086f90a83e39b1b6f2460bac9c70fdb'
  fn: owner()(address)
  is: '0x7fe6775907f93acc85981925a56ab881b40d513d'
  says: the owner at the block is a live address
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x7fe6775907f93acc85981925a56ab881b40d513d'
  is: empty
  says: the owner is an account without code, which can call the owner functions directly
  for:
  - action
  - evidence-2
- id: oplist-0
  call: '0x9f98e620f086f90a83e39b1b6f2460bac9c70fdb'
  fn: operatorList(uint256)(address)
  args:
  - 0
  is: '0x193147c991f77f5f8a01a738a559f2b661a3f87b'
  says: the first listed operator
  for:
  - evidence-2
- id: oplist-1
  call: '0x9f98e620f086f90a83e39b1b6f2460bac9c70fdb'
  fn: operatorList(uint256)(address)
  args:
  - 1
  reverts: true
  says: the operator list has one entry
  for:
  - evidence-2
- id: is-op
  call: '0x9f98e620f086f90a83e39b1b6f2460bac9c70fdb'
  fn: operators(address)(bool)
  args:
  - '0x193147c991f77f5f8a01a738a559f2b661a3f87b'
  is: true
  says: that operator is registered at the block
  for:
  - evidence-2
- id: op-eoa
  code: '0x193147c991f77f5f8a01a738a559f2b661a3f87b'
  is: empty
  says: the operator's account has no code at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9f98e620, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PrivyAdmin proxy: validate accepts the co-signature only if ECDSA recovers a registered operator,
    no ERC-1271; the live owner can addOperator/removeOperator first. Judged from bytecode and a local run. Key-rotation
    notice: INFORMATIONAL (PQ-17), from LOW. Refuter agreed. Candidate: whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "bf7e5446ab7113947ecd7970eb557b93f68862f34cf4820faddf3094bcfc15a0"
related: []
---

## What happens

This contract checks that a call is signed by the calling account and co-signed by an operator the owner registered, both with ECDSA. If the operator's account takes real code, its co-signatures stop counting until the owner registers a new operator key.

## Evidence

- The [code](https://etherscan.io/address/0x52abb0966ee87dd5fa91b102b3c06e8673879a75#code) recovers the co-signature with ECDSA and accepts it only from a registered operator; it has no ERC-1271 call.
- One [operator](https://etherscan.io/address/0x193147c991f77f5f8a01a738a559f2b661a3f87b) is registered, an account without code; the owner, also without code, adds and removes operators.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation is unverified; judged from its bytecode. validate(calls, walletSig, operatorSig, operator) builds an Ethereum-signed-message hash over the caller, the calls, the caller's wallet nonce, the chain id and the admin proxy address, recovers walletSig (64 or 65 bytes, ecrecover with all remaining gas, InvalidSignature on an empty result) and reverts unless it equals msg.sender (offset 0x67b). It then calls the operator check (offset 0x1152): the operator argument must be marked true in the operators mapping (slot 2), and operatorSig, recovered over a hash with the operator's nonce, must equal it (offset 0x1225); otherwise it reverts. addOperator (0x836) and removeOperator (0x718) first run the Solady onlyOwner check (0x10ee) and set or clear the mapping. At the block owner() is the EOA 0x7fe67759 and one operator, the EOA 0x193147c9, is registered (operatorList(1) reverts).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a gas amount fixed in the code: the recovery passes GAS to the precompile (6001608085825afa), so nothing breaks with nobody migrating.
- Ruled out: the caller's own signature must recover msg.sender; an account with an EIP-7702 delegation still recovers. A caller whose account takes real code stops passing that check; that is a separate notice for the calling wallet, not filed here.
- Ruled out: logs: no event from this address in blocks 26,389,000 to 26,438,999 (25 windows of 2,000 blocks); validate writes no state, so this does not show the contract unused.
- Ruled out: the owner acts by direct calls, not by signature, so the owner's own migration does not stop operator rotation.

### Questions

- Which wallets call validate and rely on the operator's co-signature, and whose funds do they hold? Without that, whose is left empty.
- Who holds the operator key 0x193147c991f77f5f8a01a738a559f2b661a3f87b: the team that owns this contract, or another party?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
