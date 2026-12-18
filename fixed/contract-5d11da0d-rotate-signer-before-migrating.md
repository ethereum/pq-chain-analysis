---
id: contract-5d11da0d-rotate-signer-before-migrating
format: 2
title: Token launcher stops creating tokens if its signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key moves to real code; the owner can approve a new key or turn the check
  off first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  code: bytecode
  code_url: https://etherscan.io/address/0x5d11da0d13f38893f23f40e83d5684d3b40bf843#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07711fdd45f2cb0f2445aba84f489d1655fa60ab'
value:
  usd: 177
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new signing key with the owner's signer setter, or turn verification off, before the current key's
  account takes real code.
evidence_level: bytecode
checks:
- id: gate
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 5b60105460ff16156117b6576101808401516117b69032906117a26020850185615ab6565b84602001358560400135866060013561383256
  says: token creation calls the signature routine with tx.origin only when the switch in slot 0x10 is on
  for:
  - what
- id: recover
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 60019060a0016020604051602081039080840390855afa
  says: the routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 6001600160a01b03811660009081526011602052919091205490925060ff169050613a4757
  says: the recovered address must be marked true in the approved-signer mapping at slot 0x11, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 70496e76616c6964207369676e6174757265
  says: the revert reason is 'Invalid signature'
  for:
  - evidence-1
- id: setter
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 5b6000546001600160a01b031633146116785760405162461bcd60e51b81526004016108a09061599c565b6001600160a01b03919091166000908152601160205260409020805460ff191691151591909117905556
  says: an owner-only function (owner in slot 0) sets or clears an address in the approved-signer mapping at slot
    0x11
  for:
  - action
  - justification
- id: setsel
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 63393d59c71461043157
  says: the dispatcher sends selector 0x393d59c7 to 0x0431
  for:
  - action
  - justification
- id: setroute
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 5b34801561043d57600080fd5b506102ca61044c3660046150a3565b61164e56
  says: 0x0431 decodes the arguments and jumps to the owner-only signer setter at 0x164e
  for:
  - action
  - justification
- id: verifset
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 5b6000546001600160a01b031633146116cd5760405162461bcd60e51b81526004016108a09061599c565b6010805460ff1916911515919091179055
  says: an owner-only function writes the verification switch in slot 0x10
  for:
  - action
  - justification
- id: verifsel
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 80634a6584871461047e57
  says: the dispatcher sends selector 0x4a658487 to 0x047e
  for:
  - action
  - justification
- id: verifroute
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 5b34801561048a57600080fd5b506102ca61049936600461519b565b6116a356
  says: 0x047e decodes the argument and jumps to the owner-only switch setter at 0x16a3
  for:
  - action
  - justification
- id: verifon
  storage: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  slot: '0x10'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: verification is on at the block
  for:
  - what
- id: owner
  storage: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  slot: '0x0'
  is: '0x00000000000000000000000007711fdd45f2cb0f2445aba84f489d1655fa60ab'
  says: the owner that can change the signer list and the switch
  for:
  - action
  - justification
- id: ownercode
  nonce: '0x07711fdd45f2cb0f2445aba84f489d1655fa60ab'
  is: 57
  says: the owner is a live account that has sent 57 transactions
  for:
  - action
  - justification
- id: signer
  call: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  data: '0xece9bb0200000000000000000000000031108996ebcc3cb28ea14c7ef92207e8abb6d14d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the key 0x31108996ebcc3cb28ea14c7ef92207e8abb6d14d is approved at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x31108996ebcc3cb28ea14c7ef92207e8abb6d14d'
  is: 0
  says: the approved key has never sent a transaction
  for:
  - evidence-2
- id: signercode
  code: '0x31108996ebcc3cb28ea14c7ef92207e8abb6d14d'
  is: empty
  says: the approved key's account has no code today
  for:
  - evidence-2
- id: no1271
  bytecode: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  has: 1626ba7e
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: tx
  tx: '0x8c55948f83e1b111793dc58562da53f54de90107e34417ff0f374612c824d2bc'
  to: '0x5d11da0d13f38893f23f40e83d5684d3b40bf843'
  ok: true
  says: a token creation (selector 0x7affc811) with a signature succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5d11da0d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified token launcher (bytecode): createToken (0x7affc811) needs a signature from an owner-approved
    key while the verification switch is on, which it is; key 0x31108996 has no code. The live owner (57 txs) can
    approve a new key (0x393d59c7) or turn the switch off (0x4a658487). The old note''s updateAnchorManager setter
    does not exist in this code: corrected. Candidate: whose money the 0.098 ETH is and who holds the key stay questions.
    PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified token launcher (bytecode): createToken (0x7affc811) needs a signature from an owner-approved key while the verification switch is on, which it is; key 0x31108996 has no code. The live ow..."
  claims: "805d39733fe6efca15e9fa41c16cf7d0c4a7dc7981f712a63fba12a6dd481670"
related: []
---

## What happens

This token launcher creates a token only when the request carries an ECDSA signature from a key the owner has approved, while its verification switch is on, as it is today. If that key's account takes real code, creation fails; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x5d11da0d13f38893f23f40e83d5684d3b40bf843#code) recovers the signer and reverts with "Invalid signature" unless it is in the approved list.
- A signed [token creation](https://etherscan.io/tx/0x8c55948f83e1b111793dc58562da53f54de90107e34417ff0f374612c824d2bc) succeeded; the one key approved today has never sent a transaction.

## Reviewer notes

### Mechanism

Function 0x7affc811 (token creation, payable) checks slot 0x10: when its low byte is set (verificationEnabled, 1 at the block) it calls an internal routine at 0x3832 with tx.origin, the token data and three signature words. That routine rejects a reused nonce (mapping slot 0x12, 'Nonce already used'), hashes the message with the Ethereum signed-message prefix, calls the ecrecover precompile with all gas (no fixed amount), and requires mapping slot 0x11 [recovered] to be true, else reverts 'Invalid signature'. Function 0x393d59c7(address,bool), owner-only (slot 0), writes mapping slot 0x11, so the owner can approve or revoke signing keys. Function 0x4a658487(bool), owner-only, writes the switch in slot 0x10; with it off, creation needs no signature. The owner at the block is 0x07711fdd45f2cb0f2445aba84f489d1655fa60ab, an account without code that has sent 57 transactions. The approved key 0x31108996ebcc3cb28ea14c7ef92207e8abb6d14d recovered in 302 of the creations up to block 21,272,244; it has never sent a transaction, so it only signs. Judged from the disassembly of the unverified bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing key with code: neither the 0x1626ba7e nor the 0x20c13b0b selector is in the bytecode.
- Ruled out: a fixed gas amount to the precompile: the call passes GAS, all remaining gas.
- Ruled out: the path being closed: verification is on (slot 0x10 is 1) and the approved key is set; no transaction called the contract in the 90 days to the block, so it is idle but open.
- Ruled out: the old note's setter 'updateAnchorManager': no such function here; the signer list is set by 0x393d59c7.
- Ruled out: the address being unused implementation code: it is not a proxy target; it made the creations itself and holds 0.098 ETH.

### Questions

- Whose is the 0.098 ETH the contract holds (token creators' curve reserves, buyers' funds, or platform fees)? The bytecode alone does not show it.
- Who holds the approved signing key 0x31108996ebcc3cb28ea14c7ef92207e8abb6d14d: the owner's backend or another service?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
