---
id: contract-c0d2af6d-signed-shortcut-lost
format: 2
title: NodeOpsWaveOne holders with real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcuts stop, for a holder that moves to real code; approve and delegate by direct
  call stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  code: bytecode
  code_url: https://etherscan.io/address/0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1#code
  proxy_of: '0x0d231044d4128079e357ee61ec6db57fbe9c1cb2'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve and delegate instead of permit and delegateBySig once their accounts take real
  code.
evidence_level: bytecode
checks:
- id: permitok
  call: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ca8e6cd1f7df055ac4bbe804bc0fd14bcd3cfde3ee91156bc6f9f44cc7383a04f49b71c57d65dda9b93c98ef2b7ce24c28f99fc52ff6ae4dbab329a2d09fea52a'
  is: ''
  says: a permit signed with ECDSA by a test key for its own address is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitbad
  call: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 4102444800
  - 28
  - '0xa8e6cd1f7df055ac4bbe804bc0fd14bcd3cfde3ee91156bc6f9f44cc7383a04f'
  - '0x49b71c57d65dda9b93c98ef2b7ce24c28f99fc52ff6ae4dbab329a2d09fea52a'
  reverts_with: '0x4b800e46'
  says: the recovered address must equal the owner named in the permit (ERC2612InvalidSigner)
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x0d231044d4128079e357ee61ec6db57fbe9c1cb2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: true
  says: a holder can approve by calling approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfers
  call: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  fn: transfersEnabled()(bool)
  is: false
  says: transfers are switched off at the block
  for:
  - what
- id: dbs-sel
  selector: '0x0d231044d4128079e357ee61ec6db57fbe9c1cb2'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the ERC20Votes signed delegation function
  for:
  - what
- id: dbs-ecdsa
  call: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ca8e6cd1f7df055ac4bbe804bc0fd14bcd3cfde3ee91156bc6f9f44cc7383a04f49b71c57d65dda9b93c98ef2b7ce24c28f99fc52ff6ae4dbab329a2d09fea52a'
  reverts_with: '0x752d88c0000000000000000000000000365648a3bbae82ed7b41f95a833a52bc17fc66470000000000000000000000000000000000000000000000000000000000000000'
  says: delegateBySig recovers a signer with ECDSA and checks that signer's nonce (InvalidAccountNonce of the recovered
    address)
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: ''
  says: a holder can delegate by calling delegate directly
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c0d2af6d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2/title: the token also has delegateBySig (ERC20Votes, ECDSA-only), so holders with
    real code lose signed vote delegation too, not only permits; action/justification: should also tell holders
    to call delegate() directly instead of delegateBySig; the rating stays INFORMATIONAL (the card was edited after
    this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NodeOpsWaveOne token proxy (unverified implementation, judged from bytecode and calls): permit
    and delegateBySig both recover with ECDSA only and have no ERC-1271 path; approve and delegate work by direct
    call, and transfers are switched off. LOW to INFORMATIONAL: a migration notice for holders, a candidate because
    the code is unverified. The refuter objected that the card named only permit; I added delegateBySig to the title,
    what, justification and action with the refuter''s checks (dbs-sel, dbs-ecdsa, delegate-direct).'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls at the block show permit accepting a test key's ECDSA signature and refusing a mismatched owner, delegateBySig reverting for the ECDSA-recovered address, approve and delegate working by direct call, and no ERC-1271 selector. The open questions on roles and holders keep it a candidate. INFORMATIONAL fits."
  claims: "0f4a81c9956beec60e5310679f1799cb311310a0a583981ec5b909aa7e8fc8b7"
related: []
---

## What happens

Holders approve by permit or approve, and delegate votes by delegateBySig or delegate; both signed paths check ECDSA only. A holder whose account takes real code loses permit and signed delegation; approve and delegate still work. Transfers are switched off.

## Evidence

- The token's [code](https://etherscan.io/address/0xc0d2af6d32240494742ae486b9b73ec6dcc54aa1#code) accepts a permit signed with a test key and rejects one whose signer is not the owner.
- The [implementation](https://etherscan.io/address/0x0d231044d4128079e357ee61ec6db57fbe9c1cb2#code) has no ERC-1271 call, and approve from the holder succeeds.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0x0d23...1cb2, an OpenZeppelin 5 style ERC20Votes token with permit (selector 0xd505accf), delegateBySig (0xc3cda520), AccessControl roles and UUPS upgrade (upgradeToAndCall, UPGRADE_INTERFACE_VERSION 5.0.0). eip712Domain names it NODE version 1. A permit signed for a fresh test key at nonce 0 succeeds in eth_call at the block; the same signature with another owner reverts ERC2612InvalidSigner(recovered, owner), so the recovered address is compared with the owner argument. The ERC-1271 selector 0x1626ba7e does not appear in the code, so a holder with real code has no signed path. approve from the same address succeeds, so the act stays open by direct call. transfersEnabled() is false at the block, so transfers (outside whitelist rules) are off; totalSupply is 35,000,000 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount for the recovery: every STATICCALL and CALL in the implementation takes its gas from the GAS opcode just before it, so the recovery gets the gas left.

### Questions

- Who holds DEFAULT_ADMIN_ROLE and the role that authorises upgrades? Only role-grant logs show it.
- Who holds the 35,000,000-token supply, and whose value it is? Only transfer logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
