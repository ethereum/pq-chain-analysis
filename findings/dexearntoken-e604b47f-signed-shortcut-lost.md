---
id: dexearntoken-e604b47f-signed-shortcut-lost
format: 2
title: 'Unminted DEXN: holders taking real code lose permit and signed delegation'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and delegate stay, and no DEXN exist
  today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe604b47f96895825768931108db14c2ee63c8177'
  name: DexEarnToken
  code: verified
  code_url: https://etherscan.io/address/0xe604b47f96895825768931108db14c2ee63c8177#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If DEXN is ever minted, tell holders to use approve and delegate, not signatures, once their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  fn: name()(string)
  is: Dex Earn Network
  says: the token's name is Dex Earn Network
  for:
  - what
- id: symbol
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  fn: symbol()(string)
  is: DEXN
  says: the token's symbol is DEXN
  for:
  - what
- id: supply
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no DEXN exist at the block'
  for:
  - evidence-3
  - justification
  - what
- id: mint-src
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: DexEarnToken.sol
  lines:
  - 36
  - 40
  has: 'require(hasRole(MINTER_ROLE, msg.sender), "DexEarn: Caller is not a minter");'
  says: only a holder of MINTER_ROLE mints, up to the cap
  for:
  - what
- id: grant-src
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin role grants it; MINTER_ROLE's admin is the default admin
  for:
  - evidence-3
  - what
- id: admin-role
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9c9068ab1dd800671652e5fcf5f70185134d4481'
  is: true
  says: 0x9c9068ab holds the default admin role at the block
  for:
  - evidence-3
  - what
- id: admin-eoa
  code: '0x9c9068ab1dd800671652e5fcf5f70185134d4481'
  is: empty
  says: the admin has no code at the block
  for:
  - what
- id: grant-admin
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000009c9068ab1dd800671652e5fcf5f70185134d4481'
  from: '0x9c9068ab1dd800671652e5fcf5f70185134d4481'
  is: 0x
  says: the admin can grant MINTER_ROLE at the block
  for:
  - evidence-3
  - what
- id: grant-other
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000009c9068ab1dd800671652e5fcf5f70185134d4481'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe2517d3f'
  says: an account without the admin role cannot grant MINTER_ROLE
  for:
  - what
- id: mint-admin
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  fn: mint(address,uint256)
  args:
  - '0x9c9068ab1dd800671652e5fcf5f70185134d4481'
  - '1000'
  from: '0x9c9068ab1dd800671652e5fcf5f70185134d4481'
  reverts_with: 'DexEarn: Caller is not a minter'
  says: the admin does not mint itself before granting the role
  for:
  - what
- id: permit-recover
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-delegate
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig spends the signer's nonce and delegates the signer's votes
  for:
  - what
- id: ecdsa-zero
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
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
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  data: '0xd505accf000000000000000000000000ad5255fad5b92fdb5523e7936217494884fc0b15000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: zero-dbs
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a delegateBySig whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: no1271
  call: '0xe604b47f96895825768931108db14c2ee63c8177'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b7c81f9587d32eb3c2c67ae5198d4cdf136838a89dca3bfe326f96e81424e7bf01539506cf2fb42d0944b0af777d40d1a79e40eca2cce8210acad275cb7ddbfe6'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0xe604b47f96895825768931108db14c2ee63c8177'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: no1271-bytes
  bytecode: '0xe604b47f96895825768931108db14c2ee63c8177'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: approve
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 137
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0xe604b47f96895825768931108db14c2ee63c8177'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0xe604b47f96895825768931108db14c2ee63c8177'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: deploy-tx
  tx: '0xe801f0a44acdcbe5d2d45da223d9ca40ebc1c21448e747e98c80019a64548df8'
  ok: true
  says: the transaction at block 24,345,433 created this token and granted the default admin role to 0x9c9068ab
  for:
  - notes
- id: deploy-before
  code: '0xe604b47f96895825768931108db14c2ee63c8177'
  at: 24345432
  is: empty
  says: no code at the address at block 24,345,432
  for:
  - notes
- id: deploy-at
  code: '0xe604b47f96895825768931108db14c2ee63c8177'
  at: 24345433
  is: contract
  says: the code is there from block 24,345,433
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
- who: r-e604b47f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DexEarnToken (DEXN) 0xe604b47f, a standalone non-proxy OpenZeppelin 5 ERC20 token with Permit
    and Votes. permit and delegateBySig recover the signer with ECDSA.recover, which reverts when the recovery is
    zero. The code has no ERC-1271 path. approve and delegate act for msg.sender with no signature. State at block
    26,438,999: totalSupply 0, so the token is dormant. The default admin 0x9c9068ab has no code. It does not hold
    MINTER_ROLE, but a call shows it can grant that role, so minting can start. The token was created at block 24,345,433
    (tx 0xe801f0a4). Rating: INFORMATIONAL migration notice, PQ-19 signed-shortcut-lost. A holder whose account
    takes real code loses only the signed way, and an EIP-7702 delegation keeps working. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only permit/delegateBySig with direct alternatives, zero supply and admin-enabled minting; no duplicate is filed."
  claims: "1491f8603e28fbafa63ecca4a510c0fedf314d3b997b2fe1ede5aef52c108317"
related: []
---

## What happens

The DEXN token has a supply of 0; its admin, an account without code, can grant the role that mints. A holder could then approve or delegate votes by signature or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0xe604b47f96895825768931108db14c2ee63c8177#code) recover the signer with ECDSA only; a zero recovery reverts.
- [approve and delegate](https://etherscan.io/address/0xe604b47f96895825768931108db14c2ee63c8177#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0xe604b47f96895825768931108db14c2ee63c8177#readContract) has a supply of 0; its admin 0x9c9068ab can grant the minting role.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 42-65) builds the EIP-712 digest with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 59), reverts unless it equals the named owner (line 60) and sets that owner's allowance (line 64). delegateBySig (Votes, lines 143-162) recovers the signer with ECDSA.recover (line 154), spends its nonce and delegates the signer's votes. ECDSA.recover calls ecrecover with all remaining gas (line 148) and reverts with ECDSAInvalidSignature() when it returns zero (lines 149, 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (ERC20 lines 120-122) and delegate (Votes lines 135-137) act for msg.sender with no signature. State at block 26,438,999: totalSupply is 0. mint (DexEarnToken lines 36-40) needs MINTER_ROLE; the default admin 0x9c9068ab, an account without code, does not hold it but can grant it (grantRole succeeds from it in a call at the block), so minting can start.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds no isValidSignature selector, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: the code has no pause, and the admin can grant the minting role at the block.
- Ruled out: an unused implementation: this address is not a proxy; its constructor granted the admin role at block 24,345,433, and it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and a permit or delegation signature is spent when submitted, so no other party holds one the token checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
