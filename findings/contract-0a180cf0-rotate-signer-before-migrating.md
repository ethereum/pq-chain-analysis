---
id: contract-0a180cf0-rotate-signer-before-migrating
format: 2
title: Dormant mint contract trusts signer keys that must rotate before real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the live admin can replace signers through
  the role functions.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  code: bytecode
  code_url: https://etherscan.io/address/0x0a180cf0b2feccd7520867128a6f4ce5bed9c487#code
  copies: 2
  family: 293d2b87ee9a600205b4f6dc56612101
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Grant the signer role to a new key and revoke the old one before any signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover-call
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: 600186828585604051600081526020016040526040516132739493929190614c0d565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - justification
  - what
- id: role
  call: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  fn: MINTER_SIGNER_ROLE()(bytes32)
  args: []
  is: '0xc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495'
  says: the role the recovered signer must hold
  for:
  - what
- id: role-in-code
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: 7fc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495
  says: the signer check tests that role
  for:
  - evidence-1
  - what
- id: mint-in-code
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: 6340c10f1933876040518363ffffffff1660e01b8152600401612566929190614b69565b
  says: a signed path calls mint(address,uint256) on the token
  for:
  - evidence-1
  - what
- id: mint-guard
  bytecode: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  has: 600087803b15801561258057600080fd5b505af1
  says: the mint call reverts when the target has no code (EXTCODESIZE check)
  for:
  - what
- id: token-slot
  storage: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  slot: '0xcc'
  is: '0x00000000000000000000000006cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  says: the mint token here is 0x06cd2a24
  for:
  - evidence-1
  - what
- id: token-nocode
  code: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: empty
  says: the mint target has no code at the block
  for:
  - evidence-2
  - what
- id: token-key-live
  nonce: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: 225
  says: the mint target is an account whose key has sent 225 transactions, so it can sign an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: mint-enabled
  call: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  fn: mintEnabled()(bool)
  args: []
  is: true
  says: minting is enabled here
  for:
  - what
- id: admin-live
  call: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
  is: true
  says: 0x84f1 holds DEFAULT_ADMIN_ROLE here
  for:
  - action
  - justification
  - what
- id: admin-key-live
  nonce: '0x84f1e166d7f0c4884cbff06a35600442c80ecd76'
  min: 3953
  says: the admin is a live account
  for:
  - what
- id: role-admin
  call: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers the signer role
  for:
  - action
  - justification
- id: grant-role
  selector: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  fn: grantRole(bytes32,address)
  says: grantRole is in the code
  for:
  - action
  - justification
- id: revoke-role
  selector: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the code
  for:
  - action
  - justification
- id: proxyimpl
  storage: '0x8f49ded5493257287b5e3b353b33c6d71a7c09e0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000a180cf0b2feccd7520867128a6f4ce5bed9c487'
  says: 'proxy 0x8f49ded5 runs this code: its EIP-1967 implementation slot names this address'
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  is: 0
  says: this address holds no ETH
  for:
  - notes
- id: no-signer-ever
  logs: '0x0a180cf0b2feccd7520867128a6f4ce5bed9c487'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495'
  from: 23138418
  count: 0
  says: no account was ever granted MINTER_SIGNER_ROLE here, from creation to the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-0a180cf0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the signed path is dormant, not closed: live admin 0x84f1 holds DEFAULT_ADMIN_ROLE,
    the signer role''s admin, and can grant a signer; mintEnabled is true; disproof: the mint token 0x06cd2a24 is
    an EOA with nonce 225, not a dead address; an EIP-7702 delegation gives it code and passes the EXTCODESIZE guard;
    disproof: ''no account ever held the role'' rests on a 3.3M-block log read the gateway refuses; only the creation
    and initialize blocks were confirmed to grant no signer; the removal sh (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17 dormant notice. Lead ruling on #1671 (12:02): remove only if both
    refuters agree nothing can run here; the refuter on the removal disagreed (the live admin 0x84f1 can grant a
    signer, and the mint token 0x06cd2a24 is a live key that could take code), so the reader settled it as the notice.
    A logs check shows no account ever held MINTER_SIGNER_ROLE (blocks 23,138,418 to 26,438,999). Bytecode, candidate.
    Proxy 0x8f49ded5 has its own row.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: ecrecover, signer-role check, then mint on token slot 0xcc; logs: no role grant ever; state stated: dormant, token has no code, live admin can grant"
  claims: "3747d68fb697c511dfa1978a047e3a0960436822774232002cce314c8465d121"
related: []
---

## What happens

It mints a token when a key holding its signer role signs, checked with ECDSA; no key has ever held that role. The path is dormant here: the mint target has no code, so each mint reverts. Its live admin and the target's key holder can reopen it; a signer with real code then stops counting.

## Evidence

- [The code](https://etherscan.io/address/0x0a180cf0b2feccd7520867128a6f4ce5bed9c487#code) recovers the signer with ecrecover, requires the signer role, then calls mint on the token in its storage.
- [The mint target](https://etherscan.io/address/0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c) is an account without code that has sent 225 transactions.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The signer-checked entries recover an address with a STATICCALL to the ecrecover precompile (around 0x3251), require hasRole(MINTER_SIGNER_ROLE, recovered), then call mint(address,uint256) on the token in slot 0xcc (for example at 0x2543), behind the compiler's EXTCODESIZE check, which reverts when the target has no code. Here slot 0xcc holds 0x06cd2a24, an account without code whose key has sent 225 transactions; it could take code by an EIP-7702 delegation. mintEnabled is true and the payment token slot 0xcd is unset. 0x84f1 holds DEFAULT_ADMIN_ROLE, which is the admin role of MINTER_SIGNER_ROLE, so it can grant and revoke signers (grantRole, revokeRole are in the code); it has sent 3,953 transactions. No ERC-1271 path exists, so under EIP-8151 a signer whose account takes real code no longer recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: path closed for good: no; the mint target is a live externally owned account that can take code by an EIP-7702 delegation, and the live admin 0x84f1 holds DEFAULT_ADMIN_ROLE with minting enabled, so the path is dormant, not closed.
- Ruled out: an ERC-1271 path for signers with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a break under EIP-8151 alone: the recovery is a STATICCALL that forwards the GAS opcode's value, not a fixed amount, and no replay is listed for this address.
- Ruled out: use: the only call to this address in the 90 days to the block is its own initialize (0x8e2f8ef8fda4cb370fd1f3fa0592cc166a37d749724c3ba1e9671769550fc47f).
- Ruled out: the copy: the proxy 0x8f49ded5493257287b5e3b353b33c6d71a7c09e0 runs this code with its own state (mint token BRRR 0x000008759c99325443735d0d1c4a871e80911111) and is a row of its own; this card covers only 0x0a180cf0.
- Ruled out: holdings: the tool reads no ETH and no priced tokens here; unpriced token balances were not read, so the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
