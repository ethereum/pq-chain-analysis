---
id: contract-a1015fab-signed-shortcut-lost
format: 2
title: NOOP token permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder who moves to real code; approve stays open and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1015fab0f1840425fdab5448f68bd89132cfd29'
  code: bytecode
  code_url: https://etherscan.io/address/0xa1015fab0f1840425fdab5448f68bd89132cfd29#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call approve directly once their accounts take real code, since permit then refuses them.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xa1015fab0f1840425fdab5448f68bd89132cfd29'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc4738c58a7100f604cc1ee837f24cc5ef45cdd1f7bd35399ffb4008eb823979647a29544e262619542f80334c2908a6e8fe970e2f4c9298986a111be5b90da1c'
  is: 0x
  says: a permit signed with ECDSA by the owner named in the call succeeds at the block
  for:
  - justification
  - what
- id: permit-wrong
  call: '0xa1015fab0f1840425fdab5448f68bd89132cfd29'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc4738c58a7100f604cc1ee837f24cc5ef45cdd1f7bd35399ffb4008eb823979647a29544e262619542f80334c2908a6e8fe970e2f4c9298986a111be5b90da1c'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa1015fab0f1840425fdab5448f68bd89132cfd29'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector, so it never asks an owner's account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: code-ok
  call: '0xa1015fab0f1840425fdab5448f68bd89132cfd29'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc4738c58a7100f604cc1ee837f24cc5ef45cdd1f7bd35399ffb4008eb823979647a29544e262619542f80334c2908a6e8fe970e2f4c9298986a111be5b90da1c'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x60006000fd'
  is: 0x
  says: 'with code at the owner the permit passes the same way today: the token takes no other path for owners with
    code'
  for:
  - what
- id: approve
  call: '0xa1015fab0f1840425fdab5448f68bd89132cfd29'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder can approve a spender by a direct call without a signature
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
- who: r-a1015fab, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NOOP token, judged from bytecode and test calls: permit checks only ECDSA against the
    named owner (reverts ERC2612InvalidSigner otherwise), no ERC-1271; a holder whose account takes real code loses
    permit and keeps approve. INFORMATIONAL PQ-19 candidate; live (no flag or window; the one admin launch switch
    is spent and does not touch permit). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok and permit-wrong show permit live and recovering to the named owner, no-1271 and code-ok show no account path, approve returns true: a PQ-19 shortcut beside a direct call"
  claims: "cbd0002651976cf788b5953cf3162df10f15675b17dd20fcd46fa1aee511ef1b"
related: []
---

## What happens

The NOOP token lets a holder approve a spender by calling approve or by a permit signed with ECDSA, which is open at this block. Permit never asks the holder's account, so a holder whose account takes real code loses it; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xa1015fab0f1840425fdab5448f68bd89132cfd29#code) reverts with ERC2612InvalidSigner when the recovered signer is not the owner; the code has no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code (3,944 bytes), an ERC-20 with EIP-2612 permit (selector 0xd505accf) whose revert data match OpenZeppelin's ERC20Permit: ERC2612InvalidSigner(recovered, owner). At the block, a permit for owner 0xf39f...2266 (a public test key, nonce 0) signed over the contract's DOMAIN_SEPARATOR returns successfully by eth_call; the same signature with owner 0x...dEaD reverts with ERC2612InvalidSigner naming the recovered address and the owner, so the recovered address is compared with the owner named in the call. With code placed at the owner by a state override, the permit still passes today: the code takes no branch on the owner's code and does not call isValidSignature (selector 0x1626ba7e absent). approve(address,uint256) called by the holder returns true at the block, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the bytecode holds no 0x1626ba7e, and a permit with code at the owner passes the same way as without (state override).
- Ruled out: a closed permit path: a freshly signed permit with a 2100 deadline succeeds by eth_call at the block; the only guards seen are the deadline and the per-owner nonce.
- Ruled out: a rated issue that breaks by itself: the dossier lists no replays for this code and no fixed gas constant (ec_gas_const empty).
- Ruled out: the deployer-only function 0xbaffc15c(address,address) reverts with NotDeployer for other callers; it is not a signed path and was not needed for this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
