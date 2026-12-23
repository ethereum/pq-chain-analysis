---
id: rescuekit-20921258-signed-shortcut-lost
format: 2
title: RescueKit holders lose the permit shortcut once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the permit signature; the same approval stays open by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
  name: RescueKit
  code: bytecode
  code_url: https://etherscan.io/address/0x20921258212fc8b3ab2ba869226ede1ad7e57605#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to call approve instead of signing a permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has an EIP-2612 permit entry point
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve entry point
  for:
  - action
  - evidence-3
  - what
- id: permit-accepted
  call: '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xef56b4bc4729d2a5fffc5ee6ad10fe2a5e9e8268'
  - '0x000000000000000000000000000000000000dead'
  - 12345
  - 2000000000
  - 28
  - '0x04d33a507a3a908c5ff0a73c261bd836de6fbcd6fce7aa859614a640b55e33c8'
  - '0x3866cd58a4c684481d3b82d879fba146edce5143c9620aea3f6a86afa4d0b5ac'
  is: 0x
  says: a valid ECDSA permit signature is accepted without a revert
  for:
  - evidence-2
  - what
- id: permit-other-owner
  call: '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x000000000000000000000000000000000000dead'
  - 12345
  - 2000000000
  - 28
  - '0x04d33a507a3a908c5ff0a73c261bd836de6fbcd6fce7aa859614a640b55e33c8'
  - '0x3866cd58a4c684481d3b82d879fba146edce5143c9620aea3f6a86afa4d0b5ac'
  reverts_with: 'RESCUE: seal'
  says: a signature that does not recover the named owner is rejected
  for:
  - evidence-1
  - justification
  - what
- id: permit-changed-value
  call: '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xef56b4bc4729d2a5fffc5ee6ad10fe2a5e9e8268'
  - '0x000000000000000000000000000000000000dead'
  - 99999
  - 2000000000
  - 28
  - '0x04d33a507a3a908c5ff0a73c261bd836de6fbcd6fce7aa859614a640b55e33c8'
  - '0x3866cd58a4c684481d3b82d879fba146edce5143c9620aea3f6a86afa4d0b5ac'
  reverts_with: 'RESCUE: seal'
  says: the signed value is bound to the signature
  for:
  - evidence-1
- id: permit-allowance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: aggregate((address,bytes)[])(uint256,bytes[])
  args:
  - - - '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
      - '0xd505accf000000000000000000000000ef56b4bc4729d2a5fffc5ee6ad10fe2a5e9e8268000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c04d33a507a3a908c5ff0a73c261bd836de6fbcd6fce7aa859614a640b55e33c83866cd58a4c684481d3b82d879fba146edce5143c9620aea3f6a86afa4d0b5ac'
    - - '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
      - '0xdd62ed3e000000000000000000000000ef56b4bc4729d2a5fffc5ee6ad10fe2a5e9e8268000000000000000000000000000000000000000000000000000000000000dead'
    - - '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
      - '0xdd62ed3e000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead'
  is:
  - 26438999
  - - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000003039'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a valid permit sets the owner's allowance and leaves another account's at zero
  for:
  - evidence-2
  - what
- id: approve-allowance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: aggregate((address,bytes)[])(uint256,bytes[])
  args:
  - - - '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
      - '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000309'
    - - '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
      - '0xdd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000dead'
  is:
  - 26438999
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000309'
  says: approve sets the caller's allowance without any signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: name-call
  call: '0x20921258212fc8b3ab2ba869226ede1ad7e57605'
  fn: name()(string)
  is: RescueKit
  says: the token's name on chain is RescueKit
  for:
  - name
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address for an account with real code but keeps an EIP-7702 delegation
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20921258, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RescueKit''s token at 0x20921258 lets a holder approve a spender with an EIP-2612 permit or a direct
    approve. permit recovers the signer with ECDSA and reverts unless the recovered address is the owner named in
    the call: a valid signature is accepted, a changed value or another owner is refused, and the allowance is set
    only for that owner and spender. approve sets the caller''s own allowance with no signature and returns true.
    A holder whose account takes real code cannot produce a recoverable signature, so permit stops while approve
    keeps the same approval open: PQ-19 migration notice, INFORMATIONAL; the code is unverified, so the card is
    a candidate.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block. The token's permit recovers the signer with ECDSA and reverts unless the recovered address is the owner named in the call: a valid signature is accepted, a changed value or another owner is refused, and the allowance is set only for that owner and spender. approve sets the caller's own allowance with no signature and the call returns true. A holder whose account takes real code cannot produce a recoverable signature, so permit stops while approve keeps the same approval open: PQ-19 migration notice, INFORMATIONAL, a candidate because the code is unverified."
  claims: "26c01e4933dffe68919ef2c5e7355ca8f6cd49f14d63d58b2bbf89e315a3b656"
related: []
---

## What happens

RescueKit's permit lets a holder approve a spender with an off-chain signature instead of a transaction. When the holder's account takes real code the recovery returns nothing and permit stops; approve sets the same allowance, so nothing is locked. An EIP-7702 delegation keeps permit working.

## Evidence

- [RescueKit's code](https://etherscan.io/address/0x20921258212fc8b3ab2ba869226ede1ad7e57605#code) has a permit that recovers the signer and rejects a signature that is not the named owner's.
- A valid permit signature sets that holder's allowance to the value signed and leaves another account's allowance for the same spender at zero ([code](https://etherscan.io/address/0x20921258212fc8b3ab2ba869226ede1ad7e57605#code)).
- approve sets the caller's allowance with no signature, so a holder whose account takes real code keeps the same approval ([code](https://etherscan.io/address/0x20921258212fc8b3ab2ba869226ede1ad7e57605#code)).

## Reviewer notes

### Mechanism

Selector 0xd505accf dispatches to permit. It builds the EIP-2612 digest from DOMAIN_SEPARATOR (0x3644e515) and nonces (0x7ecebe00), calls the precompile at 0x01 with a staticcall (the code has one recovery, at offset 0x386), and requires the recovered address to be non-zero and equal to the owner argument; otherwise it reverts with "RESCUE: seal". On success it stores the allowance for (owner, spender) and increments the owner's nonce. approve (0x095ea7b3) stores the same allowance for msg.sender and needs no signature. The code is unverified, so the path was read from the runtime bytecode and confirmed by calls at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a path that asks the owner's account (ERC-1271): permit compares the recovered address with the owner argument and reverts with "RESCUE: seal" otherwise, so nothing asks the owner's code (permit-other-owner).
- Ruled out: an allowance shared between accounts: after a permit for one owner, allowance(owner, spender) is the signed value and another account's allowance for the same spender stays zero (permit-allowance).
- Ruled out: a proxy or an upgrade path: the tool reads no proxy, no admin and no upgradeable flag at the block, and the calls run against the code at the address.
- Ruled out: a shared signature: the digest binds owner, spender, value, nonce and deadline, so changing the value makes the same signature revert (permit-changed-value).
- Ruled out: the quantum exposure of the same permit: a forged ECDSA signature could move a holder's tokens; that is an exposure card of the first study, not this migration notice.
- Ruled out: an address out of use: four transactions called it in the 90 days before the block (the tool's activity read), and the permit call succeeds at the block (permit-accepted).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
