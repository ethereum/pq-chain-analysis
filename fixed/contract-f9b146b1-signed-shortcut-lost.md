---
id: contract-f9b146b1-signed-shortcut-lost
format: 2
title: Muscle token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8#code
  copies: 67
  family: 7c6de516b9703da233f760fb128c2bd9
  upgradeable: 'no'
  admin: '0xc8747502ad786713b69a79a3756eeb11efe23181'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: sel-approve
  selector: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - what
- id: no-1271
  bytecode: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cadcd0493cd85208ac2dd7f5cf6d10df2720b3581093b0511c43b5c57c80a0650703567371f7ba23b4b440141243b685b78822d669bb3079f60a709b0355614c7'
  is: 0x
  says: a permit signed with ECDSA by the holder's own key (private key 1, address 0x7e5f...) is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  data: '0xd505accf000000000000000000000000c8747502ad786713b69a79a3756eeb11efe23181000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cadcd0493cd85208ac2dd7f5cf6d10df2720b3581093b0511c43b5c57c80a0650703567371f7ba23b4b440141243b685b78822d669bb3079f60a709b0355614c7'
  reverts_with: '0x4b800e46'
  says: a permit whose signature recovers to another address than the holder reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xc8747502ad786713b69a79a3756eeb11efe23181'
  is: true
  says: a holder can approve a spender by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  fn: owner()(address)
  is: '0xc8747502ad786713b69a79a3756eeb11efe23181'
  says: the token's owner
  for:
  - what
  - whose
- id: supply
  call: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000
  says: the total supply is 100,000 tokens
  for:
  - what
  - whose
- id: owner-balance
  call: '0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc8747502ad786713b69a79a3756eeb11efe23181'
  is: 100000000000000000000000
  says: the owner holds the whole supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9b146b1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Muscle (OTM), unverified (simulated permits at the block): permit accepts only a signature recovering
    to the holder, else ERC2612InvalidSigner; no ERC-1271, one all-gas ecrecover; approve works directly. A holder
    whose account takes real code loses only permit: PQ-19, INFORMATIONAL. The codeless owner holds the whole 100,000
    OTM supply. Refuter agreed on every part. My correction: the action spoke to holders; it now tells the team
    what to tell holders. Candidate: bytecode evidence. 66 other addresses run this code; this card is this address''s
    only.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calls at the block: a holder key's permit passes, a mismatched signature reverts ERC2612InvalidSigner; approve works directly; no ERC-1271 in any form; owner holds all 100,000 OTM (18 decimals)"
  claims: "3f303d43da333652f4020b7a663dc2ba57b6f917e4b05e8142069a82bc488cb0"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with the precompile and compares the result with the holder (a private-key-1 signature for its own address passes, the same signature naming the owner reverts ERC2612InvalidSigner showing the recovered address); the 0x1626ba7e selector is absent from the 7,823-byte code so code signers are never asked; a direct approve from the holder returns true; the owner holds the entire 100,000-token supply"
  claims: "3f303d43da333652f4020b7a663dc2ba57b6f917e4b05e8142069a82bc488cb0"
related: []
---

## What happens

The Muscle (OTM) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit accepts only a signature that recovers to the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Its owner holds the whole supply.

## Evidence

- The [contract's code](https://etherscan.io/address/0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8#code) rejects a permit whose signature recovers to another address than the holder.
- The [contract's code](https://etherscan.io/address/0xf9b146b1c052fe72e1eaeb227b3119c7c803a1b8#code) has no ERC-1271 call, and approve works when the holder calls it directly.

## Reviewer notes

### Mechanism

Unverified bytecode with OpenZeppelin 5 ERC20Permit selectors (permit 0xd505accf, nonces, DOMAIN_SEPARATOR, eip712Domain) and the custom errors ERC2612InvalidSigner (0x4b800e46) and ECDSAInvalidSignature. A simulated permit signed by private key 1 for its own address (nonce 0, domain separator read at the block) succeeds; the same signature with the owner as holder reverts with ERC2612InvalidSigner(recovered 0x521b..., owner 0xc874...), so the recovered address is compared with the holder argument. The code has a single gas-forwarding STATICCALL (the precompile call) and no ERC-1271 selector. approve called from the owner returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 67 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the code.
- Ruled out: a delegateBySig or other signed function: the selector list has only permit as a signed entry point.
- Ruled out: a fixed gas amount: the one STATICCALL forwards GAS (5a fa), so nothing breaks with nobody migrating.
- Ruled out: an implementation used behind proxies: the code has no initializer selector and its state (name, owner, supply) is set at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
