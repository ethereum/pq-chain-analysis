---
id: fashtoken-a179025e-signed-shortcut-lost
format: 2
title: 'Unminted sh token: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and delegate stay, and no tokens
  exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  name: FashToken
  code: verified
  code_url: https://etherscan.io/address/0xa179025eef85ad119373c6e9253126d1dff0d50f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1f89f1e92af96f4043baf93aea2f3480ad167155'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If sh is ever minted, tell holders to use approve and delegate, not signatures, once their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: name()(string)
  is: sh
  says: the token's name is sh
  for:
  - what
- id: symbol
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: symbol()(string)
  is: shh
  says: the token's symbol is shh
  for:
  - what
- id: supply
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no tokens exist at the block'
  for:
  - evidence-3
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: paused
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: owner
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: owner()(address)
  is: '0x1f89f1e92af96f4043baf93aea2f3480ad167155'
  says: owner() is 0x1f89f1e9
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0x1f89f1e92af96f4043baf93aea2f3480ad167155'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: admin-owner
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - '0x1f89f1e92af96f4043baf93aea2f3480ad167155'
  is: true
  says: the owner holds the ADMIN role at the block
  for:
  - evidence-3
  - what
- id: minter-owner
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  - '0x1f89f1e92af96f4043baf93aea2f3480ad167155'
  is: false
  says: the owner does not hold the MINTER role at the block
  for:
  - notes
- id: minter-admin
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  is: '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  says: the MINTER role is administered by the ADMIN role
  for:
  - evidence-3
  - what
- id: mint-src
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: contracts/FashToken.sol
  lines:
  - 56
  - 58
  has: function mint(address to, uint256 amount) external onlyMinter {
  says: a holder of the MINTER role mints
  for:
  - what
- id: grant-owner
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0x2f2ff15df0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc90000000000000000000000001f89f1e92af96f4043baf93aea2f3480ad167155'
  from: '0x1f89f1e92af96f4043baf93aea2f3480ad167155'
  is: 0x
  says: the owner can grant the MINTER role to itself at the block
  for:
  - evidence-3
  - what
- id: mint-owner-now
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0x40c10f190000000000000000000000001f89f1e92af96f4043baf93aea2f3480ad16715500000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x1f89f1e92af96f4043baf93aea2f3480ad167155'
  reverts_with: '0xe66c48da'
  says: the owner cannot mint before granting itself the MINTER role
  for:
  - what
- id: grant-other
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0x2f2ff15df0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc90000000000000000000000001f89f1e92af96f4043baf93aea2f3480ad167155'
  from: '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  reverts_with: '0xe2517d3f'
  says: an account without the ADMIN role cannot grant the MINTER role
  for:
  - notes
- id: permit-recover
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - what
- id: dbs-recover
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates the recovered address's votes
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 149
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: zero-dbs
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a delegateBySig whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8cfc984a80c3e48066135e8ed9af6bbb45fa65c15ba6c37385606b23d6e88a795ad7f9cc4bee05a1bd02cad3b97b5ab76945ca3087a5f5c9945a84f2f63219dc'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: dbs-ok
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b12a5ccf50970ee1665708bd25b664fb841fe26ef80f654b527adb923bed4cccf1457346a331e577a1109460fae15ae4cf6975e5f9c2b594fb83b9cf34cbd3c3e'
  is: 0x
  says: 'a delegateBySig a fresh key signed is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8cfc984a80c3e48066135e8ed9af6bbb45fa65c15ba6c37385606b23d6e88a795ad7f9cc4bee05a1bd02cad3b97b5ab76945ca3087a5f5c9945a84f2f63219dc'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: a holder whose code answers every call with the ERC-1271 magic value is still refused by permit
  for:
  - evidence-1
  - what
- id: no1271-sel
  bytecode: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 128
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate moves the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
- id: approve-direct
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - what
- id: delegate-direct
  call: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  is: 0x
  says: an account delegates its votes by a direct call at the block
  for:
  - action
  - evidence-2
  - what
- id: no-proxy
  storage: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: deploy-tx
  tx: '0x3355ae292b580a4687a3d7f85dfe98847cb1b363c6becf5e0b3e59eb52a742a0'
  ok: true
  says: the owner's transaction at block 23,054,697 created this token and granted the ADMIN role to the owner
  for:
  - notes
- id: deploy-before
  code: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  at: 23054696
  is: empty
  says: no code at the address at block 23,054,696
  for:
  - notes
- id: deploy-at
  code: '0xa179025eef85ad119373c6e9253126d1dff0d50f'
  at: 23054697
  is: contract
  says: the code is there from block 23,054,697
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a179025e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FashToken (name sh, symbol shh) at 0xa179025e, a standalone, non-upgradeable OZ 5 ERC20 created
    at block 23,054,697. Its permit and delegateBySig recover the signer with OZ ECDSA.recover and accept only that
    signer. A zero recovery reverts. It has no ERC-1271 path. approve and delegate do the same acts by direct call.
    At block 26,438,999 the supply is 0, the token holds 0 ETH and it is not paused. owner() 0x1f89f1e9 is an account
    without code and holds ADMIN, the role that administers MINTER. A grantRole(MINTER) call from it succeeds. Fresh-key
    permit and delegateBySig calls succeed at the block. Dormant: INFORMATIONAL migration notice, signed shortcut
    lost. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish live ECDSA-only permit/delegateBySig, surviving direct calls, zero supply and mint authority; no duplicate is listed."
  claims: "f175b3b7e244819dc9556d9adc2ede1565ff7a601249bfdddac2b4ff5b95799e"
related: []
---

## What happens

The sh (shh) token has a supply of 0; its owner, an account without code, holds the admin role that grants minting. A holder could then approve or delegate votes by signature or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0xa179025eef85ad119373c6e9253126d1dff0d50f#code) accept only an ECDSA signature; a zero recovery reverts, and the holder's account is never asked.
- [approve and delegate](https://etherscan.io/address/0xa179025eef85ad119373c6e9253126d1dff0d50f#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0xa179025eef85ad119373c6e9253126d1dff0d50f#readContract) has a supply of 0; its owner 0x1f89f1e9 holds the ADMIN role, which grants the MINTER role.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61) and requires it to equal the named owner (line 62) before setting the allowance. delegateBySig (Votes, lines 143-162) recovers the signer of a delegation with ECDSA.recover, consumes its nonce and delegates the recovered address's votes. ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA lines 148-149, 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so its signed calls revert; an EIP-7702 delegation still recovers. approve (ERC20, line 126) and delegate (Votes, line 135) act for msg.sender with no signature, so the same acts stay open by a direct call. The supply is 0 at block 26,438,999. mint needs the MINTER role; the owner 0x1f89f1e9, an account without code, holds the ADMIN role, which administers MINTER, and a grantRole call from it succeeds at the block. The token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit and a delegateBySig signed by a fresh key succeed in an eth_call at the block, and the owner can grant itself the MINTER role.
- Ruled out: an unused implementation: this address is not a proxy; its own constructor, run by the owner's transaction at block 23,054,697, set its owner and ADMIN role, so it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and no signature is held by another party for a later on-chain check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
