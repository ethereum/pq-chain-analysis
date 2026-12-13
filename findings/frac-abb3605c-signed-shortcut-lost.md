---
id: frac-abb3605c-signed-shortcut-lost
format: 2
title: Argonaut Piece permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  name: Frac
  code: verified
  code_url: https://etherscan.io/address/0xabb3605c2d03533f4a471c39422a496b8207b322#code
  copies: 2
  family: d7c8601b07814d6641b385f3f8f74656
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  fn: name()(string)
  is: Argonaut Piece
  says: the token calls itself Argonaut Piece on chain
  for:
  - what
- id: permit
  selector: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  has: 5f60015afa93853d5103610544577f8c5be1e5
  says: the code calls the ecrecover precompile with all remaining gas, compares the result with the owner, and
    only then emits Approval
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  has: ddafbaef
  says: the code carries the InvalidPermit error it reverts with when the recovered address is not the owner
  for:
  - evidence-1
  - what
- id: approve
  selector: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  fn: approve(address,uint256)
  says: the code has a direct approve function that takes no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens of this contract exist at the block
  for:
  - evidence-2
  - what
- id: vault
  call: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  fn: vault()(address)
  is: '0x2adb81852b1b4f349cadd042e24fb4eb7e4076ea'
  says: the token's vault, which alone may mint and burn, is 0x2adb…76ea
  for:
  - notes
- id: vault-owner
  call: '0x2adb81852b1b4f349cadd042e24fb4eb7e4076ea'
  fn: owner()(address)
  is: '0xeb48d8a53842fa186c74cef41d8f3bd0b6ed5991'
  says: the vault's owner is 0xeb48…5991
  for:
  - notes
- id: owner-eoa
  code: '0xeb48d8a53842fa186c74cef41d8f3bd0b6ed5991'
  is: empty
  says: the vault's owner has no code
  for:
  - notes
- id: decl
  source: '0xabb3605c2d03533f4a471c39422a496b8207b322'
  file: src/Frac.sol
  line: 13
  has: contract Frac is ERC20, OwnerSweepable {
  says: the verified source declares the contract Frac
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abb3605c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card shows ''Code: verified'', but this address''s code is not verified (dossier facts
    verified=false, no source); it should say ''Code: bytecode'' as the scaffold writes (the card was edited after
    this answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xabb3605c is Argonaut Piece (pARGONAUT; verified as a similar match, judged from bytecode):
    its ERC-2612 permit checks the signer with ecrecover only, with no ERC-1271 path, so a holder whose account
    takes real code loses permit; approve stays open. Supply 0 and no calls in 90 days. PQ-19, INFORMATIONAL (re-rated
    from LOW), candidate: whether its vault mints it again is open. Refuter''s one objection (the code label) does
    not hold: the source is verified now; the mechanism''s wording was corrected. Reopened before filing to state
    the contract name the newly verified source declares.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ecrecover only (no ERC-1271 branch) and approve takes no signature, so a coded account loses permit but keeps approve: PQ-19; all node checks ok at block 26438999."
  claims: "6ea3b1077f9228e71dc14e14a9cd0b3eb4fef330f1bd9dc68c2df3f0e81a3fd2"
related: []
---

## What happens

Argonaut Piece is an ERC-20 token whose permit grants an allowance when the holder signs it with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve needs no signature. No tokens exist at the block.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xabb3605c2d03533f4a471c39422a496b8207b322#code) has permit, which recovers the signer with ecrecover and reverts unless it is the owner.
- The [token's](https://etherscan.io/address/0xabb3605c2d03533f4a471c39422a496b8207b322#readContract) total supply is zero at the block.

## Reviewer notes

### Mechanism

Code of 5,390 bytes, judged from its bytecode and a decompilation; a verified source (Frac, Solady ERC20) exists as a similar match on Etherscan and a partial match on Blockscout. permit(owner, spender, value, deadline, v, r, s) reverts with PermitExpired (0x1a15a3cc) after the deadline, builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (PUSH1 1 GAS STATICCALL), compares the returned address with owner and reverts with InvalidPermit (0xddafbaef) on a mismatch; otherwise it bumps the nonce, stores the allowance and emits Approval. There is no ERC-1271 call. approve(spender, amount) sets the caller's allowance with no signature. mint and burn are gated on the vault 0x2adb81852b1b4f349cadd042e24fb4eb7e4076ea (vault() returns it; its owner() is an EOA, 0xeb48d8a53842fa186c74cef41d8f3bd0b6ed5991). The code also hard-codes Permit2 with an unlimited allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the bytecode shows a single recovery whose result is compared with owner and no other branch (decompiled permit).
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount breaks under the change by itself; the dossier lists no replays.
- Ruled out: proxy or upgrade: the address has 5,390 bytes of its own code and the tool read no proxy and no admin.

### Questions

- Total supply is zero at block 26,438,999 and the dossier records no call in the 90 days before it: will the vault mint pieces of this token again, or is the token retired?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
