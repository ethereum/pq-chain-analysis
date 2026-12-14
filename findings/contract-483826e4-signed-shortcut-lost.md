---
id: contract-483826e4-signed-shortcut-lost
format: 2
title: Token holders lose permit and signed delegation once accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders who move to real code lose only the signed shortcuts; approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  code: bytecode
  code_url: https://etherscan.io/address/0x483826e4daa91eb05a8e848bdb0c604bbaacccdf#code
  copies: 1
  admin: '0x0fc0f78fc939606db65f5bbf2f3715262c0b2f6e'
value:
  usd: 88
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, once their accounts take
  real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b39133078a0cb529ed8abf635230b7bff167a1c6daf0992f32d66182b0ddc1f7f7290d22e57bc263083662c1f6eb756a1780175d1d0f0b8cf70c40c0c9218ae90'
  is: 0x
  says: permit accepts an ECDSA signature made by a test key for its own address
  for:
  - evidence-1
  - justification
  - what
- id: permit-1271
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b39133078a0cb529ed8abf635230b7bff167a1c6daf0992f32d66182b0ddc1f7f7290d22e57bc263083662c1f6eb756a1780175d1d0f0b8cf70c40c0c9218ae90'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a permit with a wrong signature reverts (ERC2612InvalidSigner) even when the owner''s address has code
    answering ERC-1271: no ERC-1271 path'
  for:
  - action
  - evidence-1
  - what
- id: dbs-signer
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9cf957be2205df2597806c65269ec05d38c68851469ade9478c0b9dec7fa90943c02ab109298cc6fd5d5efba955222a183b44bc3b8157145c022527e80189f30'
  reverts_with: '0x752d88c0000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: 'delegateBySig acts for the recovered signer: a nonce-1 signature reverts InvalidAccountNonce naming the
    test key'
  for:
  - justification
  - what
- id: dbs-ok
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b9af36f3f4f7cb96e6948ed48deaaf82ae663a6b4a8202745a4c6187e30a772ed69fc6147097392b61698f9a9fb8c6024bfd4935e51b229e3fc82dd59811c2860'
  is: 0x
  says: delegateBySig with a correct ECDSA signature succeeds
  for:
  - what
- id: ecrecover-gas
  bytecode: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  has: 5afa
  says: the one call to the recovery precompile forwards all remaining gas (GAS STATICCALL)
  for:
  - notes
- id: not-paused
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: permit-paused
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b39133078a0cb529ed8abf635230b7bff167a1c6daf0992f32d66182b0ddc1f7f7290d22e57bc263083662c1f6eb756a1780175d1d0f0b8cf70c40c0c9218ae90'
  override:
    '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf':
      stateDiff:
        '0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: permit still succeeds with the pause flag set
  for:
  - what
- id: dbs-paused
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b9af36f3f4f7cb96e6948ed48deaaf82ae663a6b4a8202745a4c6187e30a772ed69fc6147097392b61698f9a9fb8c6024bfd4935e51b229e3fc82dd59811c2860'
  override:
    '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf':
      stateDiff:
        '0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: delegateBySig still succeeds with the pause flag set
  for:
  - what
- id: pause-owner
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0x8456cb59'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: pause() is owner-only (OwnableUnauthorizedAccount)
  for:
  - what
- id: owner
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  fn: owner()(address)
  is: '0x0fc0f78fc939606db65f5bbf2f3715262c0b2f6e'
  says: the owner is 0x0fc0…2f6e
  for:
  - what
- id: approve-direct
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: a holder can delegate votes by a direct call
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  is: 48759750000000000
  says: the token holds 0.04875975 ETH
  for:
  - whose
- id: withdraw-owner
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0x3ccfd60b'
  from: '0x0fc0f78fc939606db65f5bbf2f3715262c0b2f6e'
  is: 0x
  says: the owner can call withdraw()
  for:
  - whose
- id: withdraw-other
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  data: '0x3ccfd60b'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: anyone else calling withdraw() is refused (OwnableUnauthorizedAccount)
  for:
  - whose
- id: own-balance
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  is: 0
  says: the token holds none of itself
  for:
  - notes
- id: no-proxy
  storage: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: initialized
  call: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  fn: initialize(address,string,string,uint256,uint256,uint256)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - a
  - b
  - 1
  - 1
  - 1
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot be called again (InvalidInitialization)
  for:
  - notes
- id: used
  tx: '0xbb26db7de7c828838da949091596346532519859ca3747a015047a21d9a30724'
  to: '0x483826e4daa91eb05a8e848bdb0c604bbaacccdf'
  ok: true
  says: a holder's permit to this token succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-483826e4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-19; permit and delegateBySig live beside
    approve and delegate; ETH is the operator''s.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node calls settle it: permit and delegateBySig accept ECDSA, refuse a bad signature despite ERC-1271 code, pass with pause set; paused() false; approve/delegate work; cited tx is a permit"
  claims: "95831b16f2d7ac0004f4e7c88b317921978b66c5f328783f5adfcc58b4f88c53"
related: []
---

## What happens

This token takes ECDSA-signed permits and vote delegations, with no ERC-1271 check for holders with code. Both are live: the token is not paused, and the owner's pause stops neither. A holder whose account takes real code loses both; approve and delegate still work, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x483826e4daa91eb05a8e848bdb0c604bbaacccdf#code) accepts a test key's ECDSA signature and refuses a wrong one even when the owner's address has code answering ERC-1271.
- [A holder's permit](https://etherscan.io/tx/0xbb26db7de7c828838da949091596346532519859ca3747a015047a21d9a30724) went through on this token.

## Reviewer notes

### Mechanism

Unverified code (12,991 bytes), shaped like OpenZeppelin's upgradeable ERC20 with Permit, Votes, FlashMint, Pausable and Ownable, deployed initialized (initialize reverts InvalidInitialization). permit (0xd505accf) and delegateBySig (0xc3cda520) share one call to the ecrecover precompile, which forwards all gas (GAS STATICCALL). Simulated at the block: permit with a test key's signature succeeds; a wrong signature reverts ERC2612InvalidSigner even with ERC-1271-answering code placed at the owner, so no ERC-1271 path; delegateBySig signed for nonce 1 reverts InvalidAccountNonce naming the test key, so it acts for the recovered address. The pause flag (ERC-7201 slot 0xcd5e…3300) is 0; with it set, transfers revert EnforcedPause but permit and delegateBySig still pass. approve and delegate work by direct call. The token holds 0.04875975 ETH from paid mint(); only the owner (0x0fc0…2f6e, an account with an EIP-7702 delegation) can call withdraw().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the only precompile call forwards all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a proxy or an unused implementation: the EIP-1967 slot is empty and the address is initialized and was used (mints and a permit).
- Ruled out: ERC-1271 for holders with code: a wrong signature is refused even when the owner's address answers ERC-1271.
- Ruled out: the two DELEGATECALL opcodes sit at 0x320f and 0x322f, at the end of the code after the last function, read as data.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
