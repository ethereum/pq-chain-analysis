---
id: contract-9a00dabc-rotate-signer-before-migrating
format: 2
title: Stored signers, validators and admins must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer, validator or admin moves to real code; the live owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a00dabcb2cc9086fc5a663ce15bed080b43df22'
  code: bytecode
  code_url: https://etherscan.io/address/0x9a00dabcb2cc9086fc5a663ce15bed080b43df22#code
  proxy_of: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb89c582b590d5364eaa3365b1170a98dbc415ec1'
value:
  usd: 58
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer, validator or admin key through the owner's role setter before that key's account moves
  to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-cmp
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 600090815260a0602052604090205490915060ff161515600114611eea57
  says: the recovered address is looked up in the signer mapping at slot 0xa0, and a miss reverts INVALID_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: validator-cmp
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 600090815260a4602052604090205490915060ff16610b6657
  says: on the second signed call each recovered address is looked up in the validator mapping at slot 0xa4, and
    a miss reverts INVALID_SIGNATURE
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 5b806001141561328c5773ffffffffffffffffffffffffffffffffffffffff8316600090815260a06020526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0016831515179055
  says: the setter writes a boolean for an address into the signer mapping at slot 0xa0 (role 1)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-validator
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 5b80600314156133425773ffffffffffffffffffffffffffffffffffffffff8316600090815260a46020526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00168315151790555b
  says: the same setter writes a boolean for an address into the validator mapping at slot 0xa4 (role 3)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 63f00d6137146106235780
  says: selector 0xf00d6137 dispatches to the setter's entry
  for:
  - action
  - evidence-2
- id: owner-guard
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 5b60655473ffffffffffffffffffffffffffffffffffffffff16331461322f57
  says: the setter first requires the caller to be the owner stored at slot 0x65
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9a00dabcb2cc9086fc5a663ce15bed080b43df22'
  fn: owner()(address)
  is: '0xd27ecd309f04bfbea90907ad2359de3f794a7b66'
  says: the proxy's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xd27ecd309f04bfbea90907ad2359de3f794a7b66'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xd27ecd309f04bfbea90907ad2359de3f794a7b66'
  is: 44
  says: the owner has sent 44 transactions, so its key is live
  for:
  - justification
- id: not-paused
  storage: '0x9a00dabcb2cc9086fc5a663ce15bed080b43df22'
  slot: '0x97'
  is: '0x000000000000000000000000000000000000000186a000000000000001f40000'
  says: byte 1 of slot 0x97, the maintenance flag the signed functions check, is zero
  for:
  - notes
- id: admin-caller
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 33600090815260a1602052604090205460ff1661341a57
  says: 0xf280c91c requires the caller to be in the admin mapping 0xa1
  for:
  - notes
- id: admin-recovered
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff8316600090815260a1602052604090205490915060ff16801561355b57
  says: the two addresses recovered in 0xf280c91c are both looked up in the admin mapping 0xa1
  for:
  - what
- id: admin-recovered-2
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff8316600090815260a1602052604090205490915060ff1680156124
  says: the two addresses recovered in 0xc502615a are both looked up in the admin mapping 0xa1
  for:
  - what
- id: admin-pays-caller
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 609d546136619073ffffffffffffffffffffffffffffffffffffffff16338a613847
  says: after the admin checks, 0xf280c91c sends the token at slot 0x9d to the caller
  for:
  - what
- id: setter-admin
  bytecode: '0xc465b061c4814d01da3e80dbea82f7ea3990d9f0'
  has: 5b80600214156132e95773ffffffffffffffffffffffffffffffffffffffff8316600090815260a160205260409020
  says: the owner's role setter writes role 2 into the admin mapping 0xa1
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9a00dabc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title/action: a third stored ECDSA key set, the admins of slot 0xa1 (setter role 2), co-signs
    payouts (0xf280c91c pays the 0x9d token to an admin; 0xc502615a approves a payout claimed via 0x71de2ffc); the
    card should name admins with signers and validators and tell the owner to replace them too (the card was edited
    after this answer)'
- who: reader-42, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy in use for the unverified implementation 0xc465b061, judged from bytecode (candidate): withdrawals
    and payouts need ECDSA signatures from stored signers, validators or admins, no ERC-1271; the owner (a live
    account without code) replaces any of them through its role setter, so moved from signer-upgrade-only to rotate-signer-before-migrating,
    INFORMATIONAL PQ-17 (was LOW). Reader''s correction on the refuter''s objection (upheld): the card now names
    the third key set, admins (mapping 0xa1), whose signatures approve payouts, with the refuter''s bytecode checks.
    Open: who holds the keys and whose 8 it is (logs); the refuter could not trace two swap functions that move
    tokens without a signature.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks recover, signer-cmp, validator-cmp, admin-recovered and the owner-guarded role setter 0xf00d6137 all pass; owner 0xd27e... is a live EOA (nonce 44); no ERC-1271; no other card."
  claims: "219901a9a97e73d36a4ec4f13c2e67a51551715a8806c019d28015230c9b4a48"
related: []
---

## What happens

This contract accepts withdrawal and payout approvals only as ECDSA signatures from stored signers, validators or admins. A key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace keys.

## Evidence

- The [contract's code](https://etherscan.io/address/0xc465b061c4814d01da3e80dbea82f7ea3990d9f0#code) recovers each signer and rejects one not in its stored signer list.
- Its [owner-only setter](https://etherscan.io/address/0xc465b061c4814d01da3e80dbea82f7ea3990d9f0#code) adds or removes signers and validators; the owner is an account without code.

## Reviewer notes

### Mechanism

Read from the unverified implementation's bytecode behind the EIP-1967 proxy. The ECDSA helper (OpenZeppelin style, 'ECDSA: invalid signature' strings) calls the precompile with all remaining gas. In the withdrawal function (selector 0xa6cbd76a) each signature is recovered and the result looked up in the mapping at slot 0xa0; a miss reverts INVALID_SIGNER; the function then pays out the caller's balance (mapping 0xa7). In selector 0x101586c2 the caller must itself be in mapping 0xa0 (a direct-call check, not a recovery); when three or more signatures are given, each recovered address must be in mapping 0xa4 (validators), else it reverts INVALID_SIGNATURE. Selector 0xf00d6137 checks msg.sender against the owner at slot 0x65 and, by a role number, writes a boolean into mapping 0xa0 (1), 0xa1 (2) or 0xa4 (3). The owner read at the block is an account without code that has sent 44 transactions. The maintenance flag (byte 1 of slot 0x97) is zero, so the signed functions are not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim that no function replaces the keys: selector 0xf00d6137 is an owner-only setter for the signer and validator mappings, so the root issue is rotate-signer-before-migrating, not signer-upgrade-only.
- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's bytecode.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a paused contract: byte 1 of slot 0x97 (the MAINTAINING flag) is zero at the block.
- Ruled out: the implementation address alone is not the subject: this proxy is initialized (its owner is set) and is the address in use.

### Questions

- Which addresses are signers (mapping at slot 0xa0) and validators (slot 0xa4) and admins (slot 0xa1) at block 26,438,999, and do any of them have real code? This needs the setter's events (topic of selector 0xf00d6137's log) or the role logs of 0x9a00dabcb2cc9086fc5a663ce15bed080b43df22.
- Whose money is the ETH and token balance at this address (user deposits credited in mapping 0xa7, or the operator's)? The bytecode alone does not show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
