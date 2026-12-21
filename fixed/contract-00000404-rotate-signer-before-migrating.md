---
id: contract-00000404-rotate-signer-before-migrating
format: 2
title: Payout wallet's super admin key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed payouts stop once the super admin key's account takes real code; the owner can add a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000404734b3926572a2f004680a4e496e7da09'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000404734b3926572a2f004680a4e496e7da09#code
  copies: 2
  family: a7594b2b6808bce8dee497c837f06071
  upgradeable: 'no'
  admin: '0x140e07aece8a8bc6820a1b77bc2619a451713d71'
value:
  usd: 531
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Add a new super admin key with toggleSuperAdmin before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: rec-slot5
  bytecode: '0x00000404734b3926572a2f004680a4e496e7da09'
  has: 5b90610f17565b6001600160a01b0381165f9081526005602052604090205490915060ff166109f957
  says: the recovered signer is looked up in the super admin mapping at slot 5, and the call reverts if it is not
    there
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x00000404734b3926572a2f004680a4e496e7da09'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash carries the Ethereum signed-message prefix, as an ECDSA signature by a key
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x00000404734b3926572a2f004680a4e496e7da09'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: only-admin
  bytecode: '0x00000404734b3926572a2f004680a4e496e7da09'
  has: 5b335f9081526004602052604090205460ff166107a057
  says: the payout function first requires the caller to be in the admin mapping at slot 4
  for:
  - what
- id: toggle-super
  bytecode: '0x00000404734b3926572a2f004680a4e496e7da09'
  has: 5b610ba3610e0b565b6001600160a01b03165f908152600560205260409020805460ff19811660ff9091161517905556
  says: toggleSuperAdmin passes the owner check and flips an address in the super admin mapping at slot 5
  for:
  - action
  - justification
  - what
- id: only-owner
  bytecode: '0x00000404734b3926572a2f004680a4e496e7da09'
  has: 5b5f546001600160a01b031633146106da57
  says: the owner check compares the caller with the owner stored at slot 0
  for:
  - notes
- id: toggle-sel
  selector: '0x00000404734b3926572a2f004680a4e496e7da09'
  fn: toggleSuperAdmin(address)
  says: the code exposes toggleSuperAdmin
  for:
  - action
- id: owner
  call: '0x00000404734b3926572a2f004680a4e496e7da09'
  fn: owner()(address)
  is: '0x140e07aece8a8bc6820a1b77bc2619a451713d71'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x140e07aece8a8bc6820a1b77bc2619a451713d71'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x140e07aece8a8bc6820a1b77bc2619a451713d71'
  min: 75
  says: the owner has sent 75 transactions, so its key is in use
  for:
  - notes
- id: signer-is-super
  call: '0x00000404734b3926572a2f004680a4e496e7da09'
  fn: isSuperAdmin(address)(bool)
  args:
  - '0xb0a523a0aaa4c60db62bf674577c9eb6b45a2494'
  is: true
  says: the key that signed the recent payouts is a super admin at the block
  for:
  - evidence-1
- id: signer-eoa
  code: '0xb0a523a0aaa4c60db62bf674577c9eb6b45a2494'
  is: empty
  says: the super admin key's account has no code yet
  for:
  - notes
- id: payout-tx
  tx: '0x724e50bdd0586bc4e82ce5ffd0a968210085695f8d1bfdc489be13e67dac722a'
  to: '0x00000404734b3926572a2f004680a4e496e7da09'
  ok: true
  says: a signed payout batch to this address succeeded
  for:
  - evidence-2
  - what
- id: nonce-used
  call: '0x00000404734b3926572a2f004680a4e496e7da09'
  fn: withdrawNonce()(uint256)
  is: 10
  says: ten signed payout batches have gone through
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000404, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payout wallet: admin-sent payouts need a super admin''s ECDSA signature; the live
    owner adds keys with toggleSuperAdmin. Migration notice PQ-17, INFORMATIONAL, candidate on bytecode. The EIP-8151
    out-of-gas replay is the separate filed card contract-00000404-sender-gas-limits. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers a prefixed hash and requires the signer in the slot-5 super admin mapping; owner-only toggleSuperAdmin can add a key; cited tx (0xa21bd3a7) moved 2 USDT"
  claims: "ff08db1dfee5eebb186e52994a7adb1fbb62b39239ce12e895532f90fb6c280a"
related: []
---

## What happens

This wallet pays out ETH and tokens when an admin sends a batch signed by a super admin key, checked with ECDSA. If that key's account moves to real code, payouts stop until the owner adds another key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x00000404734b3926572a2f004680a4e496e7da09#code) recovers the payout signer with ECDSA and requires it to be a super admin.
- A [signed payout](https://etherscan.io/tx/0x724e50bdd0586bc4e82ce5ffd0a968210085695f8d1bfdc489be13e67dac722a) of 2 USDT went through this path; ten signed batches have gone through in all.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0xa21bd3a7 takes two byte arrays and a signature. It requires the caller to be an admin (mapping at slot 4, revert onlyAdmin). The first array deploys deterministic clones of the slot-2 implementation and calls them, with no signature. If the second array is not empty, the contract hashes the withdraw nonce (slot 3), the chain id and the arrays, adds the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover (reverts on a failed recovery) and requires isSuperAdmin(signer) (mapping at slot 5, revert onlySuperAdmin). Each item is token, amount, recipient: ETH by a call with value when the token is zero, else a safe token transfer; then the nonce is incremented. toggleSuperAdmin (0xd7fbbe61) and toggleAdmin are onlyOwner (slot 0) and flip the mapping. batchCall (0xff08e07b) is onlyOwner and makes calls with zero value from the contract, so the owner can also move tokens, but not ETH, without a signature. The owner is an account without code with 75 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the selector 0x1626ba7e is absent and the recovered address goes straight to the slot-5 lookup.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: breaks by itself: the dossier's replay of the cited payout fails under EIP-8151 alone with out-of-gas at its sender's own gas limit of 89,372 (88,438 used today), with the signer still without code. That is a separate sender-gas-limit issue on this contract for the admin sender, not this notice; the reader should link it.
- Ruled out: the signer key is set and in use: isSuperAdmin(0xb0a523a0aaa4c60db62bf674577c9eb6b45a2494) is true, that account has no code, and the withdraw nonce is 10.
- Ruled out: the copy of this code: the dossier lists 2 addresses in the family but names no other copy; value and activity here are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
