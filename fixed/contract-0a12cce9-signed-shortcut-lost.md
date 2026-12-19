---
id: contract-0a12cce9-signed-shortcut-lost
format: 2
title: Few Wrapped Usdc permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit and keeps approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  code: bytecode
  code_url: https://etherscan.io/address/0x0a12cce92b079cd8e0928cbdba2d8863290342ed#code
  copies: 17
  family: 5891df7959faccfff98fe4c870b15604
  upgradeable: 'no'
  admin: '0xee8967fa3edccf6fca80c7453a1f5f3a7e8505ec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve instead of signing a permit before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  fn: name()(string)
  is: Few Wrapped Usdc
  says: the token is named Few Wrapped Usdc on chain
  for:
  - what
- id: supply
  call: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wrapped tokens exist at the block
  for:
  - what
- id: permit-sel
  selector: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - what
- id: approve
  call: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: any account can call approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ecdsa
  bytecode: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  has: 5afa158015610c94573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615801590610cca5750886001600160a01b0316816001600160a01b031614
  says: the precompile is called with all remaining gas and the recovered address must be non-zero and equal the
    owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  has: 4665773a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason Few: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  bytecode: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  has: 5b610d1f898989610e2156
  says: after the signature check, permit calls the internal approve at 0x0e21
  for:
  - evidence-2
  - justification
- id: approve-sets
  bytecode: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  has: 5b60006105ba338484610e2156
  says: approve calls the same internal approve at 0x0e21 with the caller as owner
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector either
  for:
  - what
- id: revert-text
  call: '0x0a12cce92b079cd8e0928cbdba2d8863290342ed'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000164665773a20494e56414c49445f5349474e4154555245'
  says: 'a permit with a future deadline and a bad signature reverts with the 22-byte reason ''Few: INVALID_SIGNATURE'''
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a12cce9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: permit reverts with ''Few: INVALID_SIGNATURE'', not ''RuFew: INVALID_SIGNATURE'';
    the author''s invalid-sig check matched the MSTORE and PUSH22 opcode bytes before the string. The bullet should
    quote ''Few: INVALID_SIGNATURE'' and be backed by a call that reverts with it (the card was edited after this
    answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Few Wrapped Usdc (unverified code, read from the bytecode): permit reverts with ''Few: INVALID_SIGNATURE''
    unless ecrecover returns the owner named in the call, with no ERC-1271 path, and approve sets the same allowance
    with no signature. A holder whose account takes real code loses only permit: a migration notice (PQ-19), re-rated
    from the old LOW to INFORMATIONAL. The refuter objected that the card quoted the revert reason as ''RuFew: ...'',
    reading two opcode bytes as text; a live call returns ''Few: INVALID_SIGNATURE''. The reader corrected the Evidence
    bullet, the check and the notes, and added the refuter''s call. A candidate: unverified code. Its in-use copy,
    Few Wrapped Wrapped Ether, gets a row added from this one.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover-equals-owner check and INVALID_SIGNATURE revert, approve to the same internal approve, and no ERC-1271 selector all hold on the node at 26438999"
  claims: "ec34b862d461204e6c94bcdda31a06f9e42077e8fbf2f6bea66f6a69c391a5ec"
related: []
---

## What happens

This token, Few Wrapped Usdc, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Once a holder's account takes real code, its permits are refused; an EIP-7702 delegation keeps working. No wrapped tokens exist today.

## Evidence

- [permit](https://etherscan.io/address/0x0a12cce92b079cd8e0928cbdba2d8863290342ed#code) recovers the signer with ecrecover and reverts with Few: INVALID_SIGNATURE unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0x0a12cce92b079cd8e0928cbdba2d8863290342ed#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

Unverified code (Solidity 0.6.6), a wrapped-token contract whose revert strings say Few; token() is a token named Usdc at 0x8bd344fe17892ffb00765c9bd8e7d30a3c318704. permit (0xd505accf, body at 0x0b47) checks the deadline, builds the EIP-712 digest, calls the ecrecover precompile forwarding all remaining gas (GAS STATICCALL at 0x0c82-0x0c83), requires the recovered address to be non-zero and equal to the owner argument (0x0c9a-0x0cc9), else reverts Few: INVALID_SIGNATURE, then calls the internal approve at 0x0e21 (0x0d14-0x0d1e). approve (0x095ea7b3, body at 0x05ad) calls the same internal approve at 0x0e21 with msg.sender as owner, with no signature; a read-only call of approve from an arbitrary address returns true. totalSupply is 0 at the block, so no holder exists today; anyone who wraps later holds tokens with the same two paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) and permit compares the recovered address directly.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x0c82), so the new price breaks nothing by itself.
- Ruled out: a proxy or an unused implementation: the tool reads no proxy and not upgradeable; the address has its own name, symbol and underlying token set in storage.
- Ruled out: a blocklist keyed by tx.origin (slot 0x0b) guards wrapTo and unwrapTo only; neither approve nor permit reads it.
- Ruled out: 16 other addresses run the same code (code hash 0x5129f3cf…); 0x345dcaf6c33a04d8d4a496aa03e9793617bf619c (Few Wrapped Wrapped Ether) has supply at the block. Each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
