---
id: primitivemanager-54522da6-signed-shortcut-lost
format: 2
title: Primitive position holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  name: PrimitiveManager
  code: verified
  code_url: https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct setApprovalForAll call keeps
  working.
evidence_level: source
checks:
- id: permit-selector
  selector: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  fn: permit(address,address,bool,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-1
- id: set-selector
  selector: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  fn: setApprovalForAll(address,bool)
  says: the deployed code has the direct setApprovalForAll
  for:
  - action
  - evidence-2
- id: recover
  source: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  file: ERC1155Permit.sol
  line: 39
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-owner
  source: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  file: ERC1155Permit.sol
  line: 41
  has: if (signer != owner) revert InvalidSigError();
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: set-write
  source: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  file: ERC1155Permit.sol
  line: 44
  has: _setApprovalForAll(owner, operator, approved);
  says: a matching signature grants the operator approval over the owner's tokens
  for:
  - notes
- id: direct
  source: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  file: ERC1155.sol
  lines:
  - 102
  - 105
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the caller's own operator approval, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  file: PositionManager.sol
  line: 37
  has: _mint(account, uint256(poolId), amount, _empty);
  says: position tokens are minted to accounts, the owners whose approvals permit governs
  for:
  - what
- id: no-1271
  bytecode: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, plain or shifted
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x54522da62a15225c95b01bd61ff58b866c50471f'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The manager mints its position tokens to users' accounts; an owner approves an operator over them by signed permit or by a direct call. An owner whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and the direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code) recovers the signature with ECDSA and requires it to equal the owner named in the call.
- [setApprovalForAll](https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code) grants the caller's own operator approval with no signature.

## Reviewer notes

### Mechanism

permit (ERC1155Permit.sol, lines 22-45) hashes the typed data with the contract's EIP-712 domain and recovers the signer with ECDSA.recover (line 39); the recovered address must equal the owner named in the call (line 41) before _setApprovalForAll grants that operator approval over the owner's tokens (line 44). setApprovalForAll (ERC1155.sol, lines 102-105) writes the same approval for its caller with no signature. Under EIP-8151 the precompile answers empty for an owner whose account holds real code, so the permit call reverts instead of granting the approval; an account holding an EIP-7702 delegation still recovers. PositionManager._allocate (line 37) mints the position tokens these approvals govern. The contract also embeds SelfPermit, which forwards permit calls to external ERC-20 tokens and recovers nothing itself (lines 16-62).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners whose accounts hold real code: the permit body (lines 31-45) only recovers the signature and compares it with the owner argument, and the runtime code holds neither ERC-1271 selector in any form (no-1271, no-1271-legacy).
- Ruled out: A fixed gas amount at the recovery (the rated fixed-gas issue): the source calls the ECDSA library, a plain static call that forwards all gas, and the scanner records no gas constant at the precompile call.
- Ruled out: An unused or other address's code: the code hash at the block matches the dossier's facts, the contract is the position token itself, and the dossier counts 13 calls to it in the 90 days before the block, the last in block 26,225,328.
- Ruled out: The selfPermit functions as another recovery here: they call permit on external ERC-20 tokens with the caller's signature (SelfPermit.sol, lines 16-62) and recover nothing in this contract; the one recovery site the scanner found is permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
