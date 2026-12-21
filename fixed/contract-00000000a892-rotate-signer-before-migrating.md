---
id: contract-00000000a892-rotate-signer-before-migrating
format: 2
title: Member keys must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a member moves to real code; two other members can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000a892451ab99290edbf4179f0c90f078f'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000a892451ab99290edbf4179f0c90f078f#code
  copies: 2
  family: 3d715bf8d942b40fa0951c2d360a5ad5
  upgradeable: 'no'
value:
  usd: 4400
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have two other members sign the replacement of a member key before that member's account moves to real code.
evidence_level: bytecode
checks:
- id: digest
  bytecode: '0x00000000a892451ab99290edbf4179f0c90f078f'
  has: 6040517f190000000000000000000000000000000000000000000000000000000000000060208201527fff00000000000000000000000000000000000000000000000000000000000000841660218201524660228201527fffffffffffffffffffffffffffffffffffffffff0000000000000000000000003060601b1660
  says: a signed role change is hashed together with the chain id and this contract's address
  for:
  - what
- id: recover
  bytecode: '0x00000000a892451ab99290edbf4179f0c90f078f'
  has: 0060018888888860405160008152602001604052604051613357949392919093845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa1580
  says: the signature is recovered by calling precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x00000000a892451ab99290edbf4179f0c90f078f'
  has: 5b8073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614156137ac576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600160248201527f34000000000000000000000000000000000000000000000000000000000000006044820152606401610a0c565b73ffffffffffffffffffffffffffffffffffffffff821660009081526005602052604090205460ff1661383b576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600160248201527f35000000000000000000000000000000000000000000000000000000000000006044820152606401610a0c565b73ffffffffffffffffffffffffffffffffffffffff811660009081526005602052604090205460ff166112b5576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600160248201527f36000000000000000000000000000000000000000000000000000000000000006044820152606401610a0c56
  says: the two recovered signers must differ and both must be on the member list (storage slot 5), otherwise the
    call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remove
  bytecode: '0x00000000a892451ab99290edbf4179f0c90f078f'
  has: 7f0c00000000000000000000000000000000000000000000000000000000000000858561324a565b600f601560008282546119659190614377565b90915550600090505b8451811015611aac576005600086838151811061198d5761198d6142e0565b60209081029190910181015173ffffffffffffffffffffffffffffffffffffffff1682528101919091526040016000205460ff16611a27576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600260248201527f31300000000000000000000000000000000000000000000000000000000000006044820152606401610a0c565b600060056000878481518110611a3f57611a3f6142e0565b60209081029190910181015173ffffffffffffffffffffffffffffffffffffffff16825281019190915260400160002080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0016911515919091179055
  says: a function that hashes a role change with action tag 0x0c, checks two signatures and then clears entries
    of the member list (slot 5)
  for:
  - action
  - justification
  - what
- id: add
  bytecode: '0x00000000a892451ab99290edbf4179f0c90f078f'
  has: 5b6000611658846110b4565b9050611686817f0b00000000000000000000000000000000000000000000000000000000000000858561324a565b600f601460008282546116999190614377565b90915550600090505b84518110156117e157600560008683815181106116c1576116c16142e0565b60209081029190910181015173ffffffffffffffffffffffffffffffffffffffff1682528101919091526040016000205460ff161561175c576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600260248201527f31300000000000000000000000000000000000000000000000000000000000006044820152606401610a0c565b600160056000878481518110611774576117746142e0565b60209081029190910181015173ffffffffffffffffffffffffffffffffffffffff16825281019190915260400160002080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0016911515919091179055
  says: a function that hashes a role change with action tag 0x0b, checks two signatures and then sets entries of
    the member list (slot 5)
  for:
  - action
  - justification
  - what
- id: isvalid
  bytecode: '0x00000000a892451ab99290edbf4179f0c90f078f'
  has: 600080825160571480610e06575082516058145b15610e1c57610e158484612e36565b9050610e29565b610e268484613040565b90505b73ffffffffffffffffffffffffffffffffffffffff811660009081526007602052604090205460ff16610eb8576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600160248201527f32000000000000000000000000000000000000000000000000000000000000006044820152606401610a0c565b3360009081526008602052604090205460ff1615610ef957507f1626ba7e000000000000000000000000000000000000000000000000000000009050610dec565b507fb0671381
  says: isValidSignature recovers the signer and requires it on a stored signer list (slot 7) and the caller on
    another list (slot 8)
  for:
  - notes
- id: sel1271
  selector: '0x00000000a892451ab99290edbf4179f0c90f078f'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks
  for:
  - notes
- id: member-a
  call: '0x00000000a892451ab99290edbf4179f0c90f078f'
  data: '0x0953b9d3000000000000000000000000d4be0fb6cd35c67d29ac9921c00025684b338586'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the first key is on the member list at the block
  for:
  - evidence-2
- id: member-b
  call: '0x00000000a892451ab99290edbf4179f0c90f078f'
  data: '0x0953b9d30000000000000000000000006e56d27ab6485104fed136c11e4300534e79f444'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the second key is on the member list at the block
  for:
  - evidence-2
- id: code-a
  code: '0xd4be0fb6cd35c67d29ac9921c00025684b338586'
  is: empty
  says: the first member key is a plain account without code
  for:
  - evidence-2
- id: code-b
  code: '0x6e56d27ab6485104fed136c11e4300534e79f444'
  is: empty
  says: the second member key is a plain account without code
  for:
  - evidence-2
- id: op-a
  call: '0x00000000a892451ab99290edbf4179f0c90f078f'
  data: '0xa77007d0000000000000000000000000d4be0fb6cd35c67d29ac9921c00025684b338586'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the first member is not on the operator list (slot 2) at the block
  for:
  - notes
- id: op-b
  call: '0x00000000a892451ab99290edbf4179f0c90f078f'
  data: '0xa77007d00000000000000000000000006e56d27ab6485104fed136c11e4300534e79f444'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the second member is not on the operator list (slot 2) at the block
  for:
  - notes
- id: dobby-a
  call: '0x00000000a892451ab99290edbf4179f0c90f078f'
  data: '0xecfdae1a000000000000000000000000d4be0fb6cd35c67d29ac9921c00025684b338586'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the first member is not on the caller list of slot 3 at the block
  for:
  - notes
- id: dobby-b
  call: '0x00000000a892451ab99290edbf4179f0c90f078f'
  data: '0xecfdae1a0000000000000000000000006e56d27ab6485104fed136c11e4300534e79f444'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the second member is not on the caller list of slot 3 at the block
  for:
  - notes
- id: member-count
  storage: '0x00000000a892451ab99290edbf4179f0c90f078f'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the member counter that add and remove adjust is 3
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: replacing a member needs two other members, so a third must exist; no author check reads
    the member count; add a storage check on slot 6 (member counter, value 3) or drop the claim (the card was edited
    after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract (bytecode): role lists, member keys included, change once two different members
    have signed with ECDSA; members have no direct-call path, so PQ-17 rather than the row''s PQ-19; the signers
    are plain accounts, no ERC-1271 branch for them. The refuter objected that ''two other members'' needs at least
    three members and no check read the count: I added the member counter (slot 6 reads 3) as a check and a sentence.
    The third member is not identified; candidate INFORMATIONAL PQ-17. The card''s generated id collides with an
    existing one (contract-00000000-rotate-signer-before-migrating): rename at filing.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/distinct/add/remove bytecode checks ok; members are code-less accounts and count is 3, so two others can replace a key"
  claims: "654388a6576d89274c642571042585f5f19a6a6e7dc7b3c9fce953db0c647564"
related: []
---

## What happens

The contract changes its role lists, member keys included, once two different members have signed the change with ECDSA. A member that moves its account to real code stops counting; an EIP-7702 delegation keeps working. Three members are counted, so two others can sign a replacement.

## Evidence

- [The bytecode](https://etherscan.io/address/0x00000000a892451ab99290edbf4179f0c90f078f#code) recovers two signers and requires both to differ and to be members.
- Members [0xd4be…8586](https://etherscan.io/address/0xd4be0fb6cd35c67d29ac9921c00025684b338586) and [0x6e56…f444](https://etherscan.io/address/0x6e56d27ab6485104fed136c11e4300534e79f444) are plain accounts on the list.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode only (no verified source). Selected functions hash a role-list change (a list of addresses, an action tag byte, a counter) with the chain id and this address (EIP-191 version 0), recover two ECDSA signatures with ecrecover (GAS forwarded), require the two recovered addresses to differ and both be on the slot-5 member list, bump a counter and then set or clear the listed addresses in one role list (slots 1 to 5, 7, 8). The setter prologue calls no caller check. isValidSignature (0x1626ba7e) recovers a signer, requires it on the slot-7 list and the caller on the slot-8 list. The member list can therefore be rewritten by two members' signatures. In 2022 (blocks 14,706,037-14,706,107) the two keys above signed 4 recoveries; they are both still members at the block, nonce 0, no code. Idle: no calls in the last 90 days; the contract holds ETH and tokens. The ERC-1271 check also trusts keys from a stored list (selector and isValidSignature checks in the draft); the member count is 3 (slot 6), the refuter could not identify the third member.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path for members: the caller gates read in the code check the operator list (slot 2), the slot-3 list and the slot-8 list; neither known member is on any of them (op-a, op-b, dobby-a, dobby-b), so the old claim that members act by direct calls is not shown.
- Ruled out: an ERC-1271 branch for signers with code: neither the role-change path nor isValidSignature asks the signer; both compare the recovered address with a stored list.
- Ruled out: a gas amount fixed in the code: ecrecover is called with GAS (all remaining gas).

### Questions

- How many member keys exist and who holds them? The member list is a mapping with no event, so only a key that signed is known (two of them).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
