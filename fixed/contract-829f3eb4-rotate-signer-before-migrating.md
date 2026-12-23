---
id: contract-829f3eb4-rotate-signer-before-migrating
format: 2
title: Bot's order-signing keys must be swapped before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a listed key moves to real code; two admin keys can then swap that key out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  code: bytecode
  code_url: https://etherscan.io/address/0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Remove a signing key and add a new one with the two-admin signed update before moving that key's account
  to real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 signature checks
  for:
  - justification
  - what
- id: signer-list
  selector: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  fn: _signers(address)
  says: the code has a public signer list
  for:
  - what
- id: recover
  bytecode: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  has: 6020604051602081039080840390855afa15
  says: the ecrecover STATICCALL forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: add-signer
  bytecode: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  has: '600160086000'
  says: one function sets an address true in the signer mapping (slot 8)
  for:
  - action
  - evidence-1
  - justification
- id: remove-signer
  bytecode: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  has: '600060086000'
  says: one function sets an address false in the signer mapping (slot 8)
  for:
  - action
  - justification
- id: two-admins
  bytecode: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  has: '600660205260409020'
  says: the two recovered update signers are looked up in the admin mapping (slot 6)
  for:
  - action
  - evidence-1
  - justification
- id: adds-done
  storage: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  slot: '0x13'
  is: '0x0000000000000000000000000000000000000000000000000000000000000036'
  says: the nonce of the signer-add update is 54, so signers have been added by signed update
  for:
  - action
- id: removes-done
  storage: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  slot: '0x14'
  is: '0x0000000000000000000000000000000000000000000000000000000000000019'
  says: the nonce of the signer-remove update is 25, so signers have been removed by signed update
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-829f3eb4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot contract: its signer list changes only with signatures from two different admins
    (3 listed; 0x0c79...d557 live, last list update May 2024), so a signer can be rotated: moved from fixed-signer
    MEDIUM to rotate-signer-before-migrating, INFORMATIONAL PQ-17. The latest signer is plain and holds no other
    role (no direct path, so not PQ-19). Holds no ETH or WETH. Stays a candidate (bytecode only, whose open). The
    refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks back every claim: ERC-1271 and _signers selectors, the ecrecover call, slot-8 signer writes, the slot-6 two-admin lookup, and add/remove nonces 54 and 25"
  claims: "2761963c1ce8f53b8cee8523dfe730505c8424b038ddbd945cbe96507040a88f"
related: []
---

## What happens

This contract answers other contracts' signature checks (ERC-1271) by recovering an ECDSA signature and accepting it only from a key on its stored signer list. A key whose account moves to real code stops being recovered, so its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c#code) recovers signers with ECDSA and changes its signer list only on two admin signatures.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. isValidSignature (0x1626ba7e) takes an 87-byte signature, recovers the signer with ecrecover (STATICCALL forwarding all gas) and requires the recovered address in the mapping at slot 8 (_signers, 0xbab89e7b) and msg.sender in the mapping at slot 9, then returns the ERC-1271 magic. Configuration functions build 0x19 || op byte || chainid || this || data, wrap it as an eth-signed message, recover two signatures (routine at 0x3c88), require them distinct (error D) and both in the admin mapping at slot 6 (errors E, F), and bump a per-op nonce. One such op sets _signers[a] = true (write at 0x3926, nonce slot 0x13), another sets it false (write at 0x0ef5, nonce slot 0x14); admins in slot 6 are added and removed the same way. Nonce slot 0x13 reads 54 and slot 0x14 reads 25 at the block, so signer updates have run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-signer, the row's old issue: the signer list has an add write (600160086000) and a remove write (600060086000), each behind a two-admin signed update.
- Ruled out: a fixed gas amount: every ecrecover STATICCALL forwards GAS.
- Ruled out: an ERC-1271 path for signers with code: the recovered address is only looked up in the list; the EXTCODEHASH helper serves the token-call library.
- Ruled out: the path closed: the per-op nonces are non-zero, so signed updates have been used.

### Questions

- Who runs this bot and which admin and signer keys are listed: only event logs or the team can tell; the action assumes at least two admin keys stay live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
