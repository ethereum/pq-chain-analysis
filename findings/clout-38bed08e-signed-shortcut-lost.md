---
id: clout-38bed08e-signed-shortcut-lost
format: 2
title: 'Unminted CLOUT: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays, and no tokens exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  name: Clout
  code: verified
  code_url: https://etherscan.io/address/0x38bed08e41b050e14b03c2ff7e5e46559287c4ef#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If CLOUT is ever minted, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - evidence-1
  - what
- id: zero-check
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'a zero recovery reverts with ECDSA: invalid signature'
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: '@openzeppelin/contracts/utils/Context.sol'
  lines:
  - 17
  - 19
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: contracts/Clout.sol
  lines:
  - 14
  - 18
  has: _grantRole(MINTER_ROLE, admin);
  says: the constructor gives the default admin, pauser and minter roles to one admin address
  for:
  - what
- id: mint-src
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: contracts/Clout.sol
  lines:
  - 28
  - 30
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: only a holder of the minter role mints
  for:
  - what
- id: grant-src
  source: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 142
  - 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a role is granted only by a holder of that role's admin role
  for:
  - what
- id: role-admin-minter
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role is administered by the default admin role
  for:
  - what
- id: role-admin-admin
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role is administered by itself
  for:
  - what
- id: name
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  fn: name()(string)
  is: Clout
  says: the token's name is Clout
  for:
  - what
- id: symbol
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  fn: symbol()(string)
  is: CLOUT
  says: the token's symbol is CLOUT
  for:
  - what
- id: supply
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no tokens exist'
  for:
  - evidence-2
  - justification
  - what
- id: deploy-before
  code: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  at: 22589558
  is: empty
  says: no code at the address at block 22,589,558
  for:
  - evidence-2
  - what
- id: deploy-at
  code: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  at: 22589559
  is: contract
  says: the code is there from block 22,589,559
  for:
  - evidence-2
  - what
- id: deploy-tx
  tx: '0x8f4e036e41205e7861da6b0fda45d8536ea467622a51b936af2559ac906b1788'
  ok: true
  says: 0x19dd3213473863c4f2e38ad093d8c346f6f991c5 created this address at block 22,589,559 with admin 0xcb7ae401feeaa97b4efecd0505464256271d1e7c
  for:
  - what
- id: grants
  logs: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22589559
  to: 22589559
  count: 3
  says: three roles were granted in the deploy block
  for:
  - what
- id: grant-admin
  logs: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22589559
  to: 22589559
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000cb7ae401feeaa97b4efecd0505464256271d1e7c'
  count: 1
  says: the default admin role went to 0xcb7ae401feeaa97b4efecd0505464256271d1e7c
  for:
  - what
- id: grant-pauser
  logs: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22589559
  to: 22589559
  topics:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x000000000000000000000000cb7ae401feeaa97b4efecd0505464256271d1e7c'
  count: 1
  says: the pauser role went to the same account
  for:
  - what
- id: grant-minter
  logs: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22589559
  to: 22589559
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x000000000000000000000000cb7ae401feeaa97b4efecd0505464256271d1e7c'
  count: 1
  says: the minter role went to the same account
  for:
  - what
- id: admin-has-admin
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  is: true
  says: the admin still holds the default admin role at the block
  for:
  - what
- id: admin-has-minter
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  is: true
  says: the admin still holds the minter role at the block
  for:
  - what
- id: admin-eoa
  code: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - what
- id: admin-nonce-before
  nonce: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  at: 22589558
  is: 18
  says: the admin's nonce is 18 at block 22,589,558, before the deploy
  for:
  - evidence-2
  - what
- id: admin-nonce-23m
  nonce: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  at: 23000000
  is: 18
  says: the admin's nonce is 18 at block 23,000,000
  for:
  - what
- id: admin-nonce-24m
  nonce: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  at: 24000000
  is: 18
  says: the admin's nonce is 18 at block 24,000,000
  for:
  - what
- id: admin-nonce-25m
  nonce: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  at: 25000000
  is: 18
  says: the admin's nonce is 18 at block 25,000,000
  for:
  - what
- id: admin-nonce-26m
  nonce: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  at: 26000000
  is: 18
  says: the admin's nonce is 18 at block 26,000,000
  for:
  - what
- id: admin-nonce-now
  nonce: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  is: 18
  says: 'the admin''s nonce is still 18 at the block: it has sent no transaction since before the deploy'
  for:
  - evidence-2
  - what
- id: mint-admin
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  data: '0x40c10f19000000000000000000000000cb7ae401feeaa97b4efecd0505464256271d1e7c00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  is: 0x
  says: the admin can still mint at the block
  for:
  - what
- id: permit-ok
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  data: '0xd505accf000000000000000000000000a246f3eed01a2ac30794f2131d81194067cf3f04000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001b841d13acb5326209a8b5f21c3c3440873b171a197798801693b45e8bcae1549a069c818286387c454a6a8b5cdd562a2b2385ab364f8c14cf748a577db1e9dd98'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is live'
  for:
  - evidence-1
- id: permit-wrong
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  data: '0xd505accf000000000000000000000000cb7ae401feeaa97b4efecd0505464256271d1e7c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001b841d13acb5326209a8b5f21c3c3440873b171a197798801693b45e8bcae1549a069c818286387c454a6a8b5cdd562a2b2385ab364f8c14cf748a577db1e9dd98'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature with the admin named as holder is refused: the recovered signer must equal the named
    holder'
  for:
  - evidence-1
- id: no1271
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001b841d13acb5326209a8b5f21c3c3440873b171a197798801693b45e8bcae1549a069c818286387c454a6a8b5cdd562a2b2385ab364f8c14cf748a577db1e9dd98'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - what
- id: no1271-sel
  bytecode: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: recover-gas
  bytecode: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the recovery precompile at address 1 with all remaining gas (PUSH1 1 ... GAS STATICCALL)
  for:
  - notes
- id: approve-direct
  call: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xcb7ae401feeaa97b4efecd0505464256271d1e7c'
  is: true
  says: an account can approve a spender by a direct call at the block
  for:
  - notes
- id: no-proxy
  storage: '0x38bed08e41b050e14b03c2ff7e5e46559287c4ef'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: dep-nonce-deploy
  nonce: '0x19dd3213473863c4f2e38ad093d8c346f6f991c5'
  at: 22589559
  is: 175
  says: 'the deployer''s nonce is 175 at the deploy block: this address came from its nonce 174'
  for:
  - notes
- id: dep-nonce
  nonce: '0x19dd3213473863c4f2e38ad093d8c346f6f991c5'
  is: 178
  says: 'the deployer''s nonce is 178 at the block: it sent nonces 175 to 177 after this deploy'
  for:
  - notes
- id: dep-175
  code: '0x458fcf6de192a74bf0a19f6164fcb61afadd0057'
  is: empty
  says: the deployer's CREATE address for nonce 175 holds no code
  for:
  - notes
- id: dep-176
  code: '0x479544252890fa3d4e6f30cec957ebd4127e5a95'
  is: empty
  says: the deployer's CREATE address for nonce 176 holds no code
  for:
  - notes
- id: dep-177
  code: '0x0c9b8ad7f0f1b828f0be04516a5db045bcd09923'
  is: empty
  says: the deployer's CREATE address for nonce 177 holds no code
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
- who: r-38bed08e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Clout (CLOUT): permit is ECDSA only (no ERC-1271), and a zero recovery reverts ''ECDSA: invalid
    signature''; approve stays open. Supply 0; the admin EOA holds every role, and its nonce (18) is the same before
    the deploy and at the block, so it never minted. Live: a fresh-key permit succeeds; the admin can still mint.
    LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish live ECDSA-only permit, surviving approve, zero supply and an inactive but mint-capable admin; PQ-19 fits and no duplicate exists."
  claims: "4140a4d00bb4074a62abf1099c80c923caab40863b2b8be0b0abe83888150e34"
related: []
---

## What happens

The Clout (CLOUT) token has a supply of 0: its admin holds every role and has sent no transaction since before the deploy at block 22,589,559, so nothing was ever minted. If it mints, holders whose accounts take real code lose permit and keep approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x38bed08e41b050e14b03c2ff7e5e46559287c4ef#code) accepts only an ECDSA signature that recovers the named holder; approve sets the caller's allowance with no signature.
- [The token](https://etherscan.io/address/0x38bed08e41b050e14b03c2ff7e5e46559287c4ef#readContract) has a supply of 0; its admin, an account without code, has nonce 18 both before the deploy and at the block.

## Reviewer notes

### Mechanism

permit (ERC20Permit lines 49-68) checks the deadline, builds the EIP-712 digest with the holder's nonce and calls ECDSA.recover (line 64). That calls the built-in ecrecover with all remaining gas and reverts with ECDSA: invalid signature when it returns zero (ECDSA lines 169-172 and 27). permit then requires the recovered address to equal the named holder (line 65) and sets the allowance. Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so permit reverts with ECDSA: invalid signature; there is no ERC-1271 branch. approve (ERC20 lines 136-140) sets the allowance of msg.sender, so a holder with real code keeps it by direct call. At the block a permit signed by a fresh key for its own address is accepted: the signed path is live. Clout was created at block 22,589,559 by 0x19dd3213473863c4f2e38ad093d8c346f6f991c5; its constructor gave the default admin, pauser and minter roles to 0xcb7ae401feeaa97b4efecd0505464256271d1e7c, an account without code (three RoleGranted logs in that block, all to it). mint needs the minter role, and every role is granted by the default admin role. That account's nonce is 18 at block 22,589,558, at blocks 23, 24, 25 and 26 million, and at 26,438,999, so it has sent nothing since before the deploy: no role was granted and nothing was minted, and the supply is 0. It can still mint (a call from it succeeds), so the token is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas.
- Ruled out: an ERC-1271 path: a holder whose code answers every call with the ERC-1271 magic value is still refused, and the code holds no ERC-1271 selector.
- Ruled out: a closed path: a freshly signed permit is accepted at the block, and the admin can still mint.
- Ruled out: an unused implementation: this address is not a proxy (EIP-1967 slot empty) and its constructor set its name and roles; it is a standalone token.
- Ruled out: a later deployment by the same deployer: the CREATE addresses of its three later transactions (nonces 175 to 177) hold no code at the block, and the admin has sent nothing since the deploy.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas and no other party holds a signature the token checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
