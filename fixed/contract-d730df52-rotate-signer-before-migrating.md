---
id: contract-d730df52-rotate-signer-before-migrating
format: 2
title: Bridge relayers must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if relayers move their accounts to real code; the admin can replace relayers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd730df52f2575da8560d02d84fe39fbf518f5497'
  code: bytecode
  code_url: https://etherscan.io/address/0xd730df52f2575da8560d02d84fe39fbf518f5497#code
  proxy_of: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  copies: 2
  family: 5fdbad8627f67c11973f55a74e48bfd9
  upgradeable: 'yes'
  admin: '0x95f77c94b2e4943e4860827794782a6e9a6a85d3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Replace a relayer with addRelayer and removeRelayer before that relayer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: siglen
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 5b600082516041146117aa57
  says: the recovery takes only 65-byte ECDSA signatures
  for:
  - evidence-1
- id: zeroed
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: '6040805160008152'
  says: the output word is set to zero before the recovery, so an empty answer reads as address(0)
  for:
  - what
- id: isrelayer
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 600061124d86838151811061123f5761123f612192565b602002602001015186611761565b905061125881610914565b61126257
  says: each signature is recovered and kept only if the signer is in the stored relayer set
  for:
  - evidence-1
  - justification
  - what
- id: quorum-check
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 5b5060055482101561134c57
  says: the batch reverts unless the counted relayers reach the quorum in slot 5
  for:
  - evidence-1
  - what
- id: paused-guard
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 5b60035460ff161561059057
  says: executeTransfer first reverts when the paused flag in slot 3 is set
  for:
  - what
- id: safe-call
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 6010546001600160a01b031663dbba0f01
  says: each transfer is paid by calling transfer(token, amount, recipient) on the safe stored in slot 0x10
  for:
  - what
  - whose
- id: add-admin
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 5b33610f256000546001600160a01b031690565b6001600160a01b031614610f4b57
  says: addRelayer requires the caller to be the admin stored in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rem-admin
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 5b336109d56000546001600160a01b031690565b6001600160a01b03161461053e57
  says: removeRelayer requires the caller to be the admin stored in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setq-admin
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 5b33610d976000546001600160a01b031690565b6001600160a01b031614610dbd57
  says: setQuorum requires the caller to be the admin stored in slot 0
  for:
  - evidence-2
- id: setq-min
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 5b6003811015610e035760
  says: setQuorum refuses a quorum below 3
  for:
  - evidence-2
- id: no1271
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 1626ba7e
  absent: true
  says: 'the ERC-1271 selector is not in the code: a relayer with code is never asked'
  for:
  - what
- id: no1271-shifted
  bytecode: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - what
- id: sel-exec
  selector: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  fn: executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])
  says: the signed payout function
  for:
  - notes
- id: sel-add
  selector: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  fn: addRelayer(address)
  says: the admin's function that adds a relayer
  for:
  - action
- id: sel-remove
  selector: '0x587507a6560620bf18f36ea2e2a5bd2914d03459'
  fn: removeRelayer(address)
  says: the admin's function that removes a relayer
  for:
  - action
- id: paused
  call: '0xd730df52f2575da8560d02d84fe39fbf518f5497'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - evidence-2
  - what
- id: quorum
  call: '0xd730df52f2575da8560d02d84fe39fbf518f5497'
  fn: quorum()(uint256)
  is: 3
  says: a batch needs 3 relayer signatures
  for:
  - what
- id: relayers
  call: '0xd730df52f2575da8560d02d84fe39fbf518f5497'
  fn: getRelayers()(address[])
  is:
  - '0x9dc2c2cf86036fc88410aeb85021ece23dfd568b'
  - '0xe8f7b14669cd243b6907096c577aed13c2416c5c'
  - '0x9dee4e0de416a1c1c7fe4f1727fcc554800deeb6'
  - '0xadb54b05d14f4df490fe46ad668b4fd0df4f3d04'
  says: the stored relayer set has 4 members
  for:
  - what
- id: admin
  call: '0xd730df52f2575da8560d02d84fe39fbf518f5497'
  fn: admin()(address)
  is: '0x5d70e4dba834f82aa02258a28843eb1c9d5b394f'
  says: the admin that can add and remove relayers is 0x5d70...394f
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x5d70e4dba834f82aa02258a28843eb1c9d5b394f'
  is: contract
  says: the admin is a 9,663-byte contract
  bytes: 9663
  for:
  - action
- id: safe
  storage: '0xd730df52f2575da8560d02d84fe39fbf518f5497'
  slot: '0x10'
  is: '0x000000000000000000000000e617e604db5ef0018b11b25fdf6d62234e974b39'
  says: the safe the bridge pays transfers from
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d730df52, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified bridge (bytecode evidence): it accepts a batch payout only when 3 of its 4 stored relayers
    sign with ECDSA; it is unpaused at block 26438999, and its admin, a contract with submitTransaction and executeTransaction,
    adds and removes relayers and sets the quorum. A relayer whose account takes real code stops counting until
    replaced: PQ-17 INFORMATIONAL notice, kept a candidate (bytecode, and the paying safe''s own guards are an open
    question). Corrections after the card check: dropped the bullet citing a payout transaction, since no check
    tied it to executeTransfer, and unbacked activity figures in the notes. Refuter agreed. Card check still to
    run: Blockscout gave HTTP 500 for the implementation on every try.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover via STATICCALL to 0x1, a stored relayer set, a slot-5 quorum and admin-only addRelayer/removeRelayer; node reads give unpaused, quorum 3, 4 relayers"
  claims: "a051ebc0f9bd4d2e33b9ea50ab840e9a336784bf81bcbdd61d31d4d9f3edb83c"
related: []
---

## What happens

The bridge accepts a batch payout only when enough of its relayers sign it with ECDSA; at the block it is not paused and needs 3 of its 4 relayers. A relayer whose account takes real code stops counting until the admin replaces it; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x587507a6560620bf18f36ea2e2a5bd2914d03459#code) recovers each signature with ecrecover, counts stored relayers, reverts below the quorum.
- The bridge's [admin](https://etherscan.io/address/0x5d70e4dba834f82aa02258a28843eb1c9d5b394f), a contract, adds and removes relayers and sets the quorum (3 or more); the bridge is unpaused.

## Reviewer notes

### Mechanism

executeTransfer (0x51db0518) on the proxy runs the implementation: it requires not paused (slot 3), a relayer as caller, at least quorum signatures (slot 5) and an unexecuted batch nonce (mapping 0x11, then set). It hashes the batch with the signed-message prefix and, for each signature, recovers the signer through a STATICCALL to address 1 with all gas, keeps it only if it is in the relayer set (slots 1-2) and not seen before, and requires the count to reach the quorum. It then calls transfer(token, amount, recipient) on the safe stored in slot 0x10 for each entry and records the statuses. The output word is zeroed before the recovery, so a signer with real code under EIP-8151 recovers address(0), is not a relayer and is skipped. addRelayer, removeRelayer and setQuorum (minimum 3) check msg.sender against the admin in slot 0; a relayer can also renounce itself; the admin can transfer or renounce the role. The proxy's ProxyAdmin can replace the implementation. At the block the admin is 0x5d70...394f, a 9,663-byte contract; the quorum is 3 and the set has 4 relayers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f, nor 20c13b0b, is in the implementation's runtime code; the only EXTCODESIZE reads the contract's own address in the initializer.
- Ruled out: A fixed gas amount (PQ-14): the recovery STATICCALL forwards GAS.
- Ruled out: A direct twin (PQ-19): transfer(address,uint256,address) on the safe (dbba0f01) is called only from executeTransfer; the admin functions change the relayers, they do not pay out.
- Ruled out: A replay: the dossier lists none for this code, so no replay check; the old note's executed claim is not used.
- Ruled out: Not in use: this address is the proxy users call, and the implementation is only its code.

### Questions

- The safe 0xe617...4b39 that pays each transfer is a proxy whose transfer guards (caller check, any pause) were not read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
