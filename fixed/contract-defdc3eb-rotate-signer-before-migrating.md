---
id: contract-defdc3eb-rotate-signer-before-migrating
format: 2
title: Claim payouts stop if the witness key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the witness account moves to real code, and the owner can set a new witness
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  code: bytecode
  code_url: https://etherscan.io/address/0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41d055587ea1b401365757cbbbf9e172483b6dc3'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new witness with setWitness before the current witness account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  has: 600154835160208501207f19457468657265756d205369676e6564204d6573736167653a0a3332000000006000908152601c91909152603c90206001600160a01b03909116906103e09083610606565b6001600160a01b03161461043657
  says: claim recovers the signer of the prefixed message and reverts 'Signature verify failed' unless it equals
    slot 1
  for:
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
- id: selclaim
  selector: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  fn: claim(uint256,uint256,bytes)
  says: the claim function is in the runtime code
  for:
  - what
- id: selset
  selector: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  fn: setWitness(address)
  says: the setWitness function is in the runtime code
  for:
  - evidence-2
  - what
- id: setw
  bytecode: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  has: 6101b261055c565b600180546001600160a01b0319166001600160a01b0392909216919091179055
  says: setWitness runs the owner check and then overwrites slot 1 with the new address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  has: 5b6000546001600160a01b0316331461034b
  says: the owner check compares slot 0 with the caller
  for:
  - notes
- id: withdraw
  bytecode: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  has: 5b6104bc61055c565b600080836001600160a01b03168360405160006040518083038185875af1925050503d
  says: withdraw runs the owner check and sends the requested ETH amount with a call forwarding all gas
  for:
  - evidence-2
  - whose
- id: witness
  storage: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  slot: '0x1'
  is: '0x000000000000000000000000946a53bd77b170e0a9545533fbcc0e2386836919'
  says: the stored witness is 0x946a53bd77b170e0a9545533fbcc0e2386836919
  for:
  - evidence-1
  - what
- id: witnesscode
  code: '0x946a53bd77b170e0a9545533fbcc0e2386836919'
  is: empty
  says: the witness account has no code today
  for:
  - notes
- id: witnessnonce
  nonce: '0x946a53bd77b170e0a9545533fbcc0e2386836919'
  is: 0
  says: the witness has never sent a transaction
  for:
  - notes
- id: owner
  call: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  fn: owner()(address)
  is: '0x41d055587ea1b401365757cbbbf9e172483b6dc3'
  says: the owner that can call setWitness and withdraw
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0x41d055587ea1b401365757cbbbf9e172483b6dc3'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: ownernonce
  nonce: '0x41d055587ea1b401365757cbbbf9e172483b6dc3'
  min: 58
  says: the owner has sent transactions
  for:
  - notes
- id: no1271
  bytecode: '0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-defdc3eb, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): claim pays ETH only on an ECDSA
    signature (chainid, amount, caller, deadline) from the witness in slot 1 (no ERC-1271 path); the live owner
    replaces it with setWitness and can withdraw the ETH, cancelling unpaid claims without migrating, so it stays
    a notice. The author''s open question (who holds the witness key) remains on the card. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the signed path compares the ECDSA-recovered address with one stored key and has no ERC-1271 path, and a live owner can replace that key. A PQ-17 notice at INFORMATIONAL."
  claims: "9c399286077d7492df7a1f059fd84789f2096b92f41eaef09f04a674b58a0df4"
related: []
---

## What happens

This contract pays ETH to a caller who presents a claim signed by a stored witness key, checked with ECDSA. If the witness account moves to real code, claims stop; the owner can set a new witness first. An EIP-7702 delegation keeps working.

## Evidence

- In the [bytecode](https://etherscan.io/address/0xdefdc3ebadb2d80602fe7ca5f3c90fa16e63af1b#code), claim recovers the signer with ECDSA and reverts unless it is the stored witness.
- The [owner](https://etherscan.io/address/0x41d055587ea1b401365757cbbbf9e172483b6dc3) can replace the witness with setWitness and withdraw the contract's ETH.

## Reviewer notes

### Mechanism

claim(uint256,uint256,bytes) (selector 0x5eddd157) requires the amount to exceed what the caller was already paid and the deadline to be in the future, hashes a message that includes the chain id, prefixes it with the Ethereum signed-message header, recovers the signer through the ecrecover precompile with all remaining gas (OpenZeppelin ECDSA), and reverts with 'Signature verify failed' unless it equals storage slot 1 (the witness). It then sends the difference to the caller with a call forwarding all gas and records the new total. setWitness(address) is onlyOwner (slot 0 compared with the caller) and overwrites slot 1. withdraw(address,uint256) is onlyOwner and sends any amount of ETH with a call forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a witness with real code: the bytecode has no 0x1626ba7e selector and compares the recovered address directly with slot 1.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks at activation with nobody migrating.
- Ruled out: an unset or code-holding key: slot 1 holds 0x946a53bd77b170e0a9545533fbcc0e2386836919, an account with no code (nonce 0, presumed live); the owner 0x41d055587ea1b401365757cbbbf9e172483b6dc3 has no code and nonce 58, so it can still call setWitness.
- Ruled out: a re-checked voucher: a claimant's signed claim pays out of ETH the owner can withdraw at any time and is voided by any setWitness, so migrating the witness takes nothing the operator cannot already take; this rests on who holds the witness key, which is open below.
- Ruled out: a proxy or copies: the address is not a proxy and the dossier lists no other address with this code.

### Questions

- Who holds the witness key 0x946a53bd77b170e0a9545533fbcc0e2386836919, and do claimants give anything they cannot undo in exchange for a signed claim? If the witness is a party separate from the owner and claimants pay for claims, the claim check would be a voucher re-checked on chain rather than a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
