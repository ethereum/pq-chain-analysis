---
id: rbctoken-317938aa-signed-shortcut-lost
format: 2
title: 'RBC token: permits stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permits of holders who move to real code stop; approve still works and the admin holds every
  RBC.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  name: RBCToken
  code: verified
  code_url: https://etherscan.io/address/0x56ff702be8faa72c89158921d4686d8765acc453#code
  proxy_of: '0x56ff702be8faa72c89158921d4686d8765acc453'
  copies: 2
  family: 4a52ebd512007a5f788566db7584b2be
  upgradeable: 'yes'
  admin: '0xd93559553a8b588b5262f7d4cd21a6f558422258'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders by calling approve, not by permit, once the admin account takes real code, and tell RBC
  holders the same.
evidence_level: source
checks:
- id: permit-recover
  source: '0x56ff702be8faa72c89158921d4686d8765acc453'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner named in the call, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-zero
  source: '0x56ff702be8faa72c89158921d4686d8765acc453'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: ECDSA calls ecrecover and treats a zero recovery as an invalid signature, which recover reverts on
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x56ff702be8faa72c89158921d4686d8765acc453'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x56ff702be8faa72c89158921d4686d8765acc453'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 121
  - 125
  has: _transfer(owner, to, value);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
- id: init-mint
  source: '0x56ff702be8faa72c89158921d4686d8765acc453'
  file: contracts/RBCToken.sol
  lines:
  - 70
  - 72
  has: _mint(treasury, CANONICAL_SUPPLY);
  says: initialize mints the whole supply to the treasury on Ethereum mainnet
  for:
  - evidence-2
- id: upgrade-auth
  source: '0x56ff702be8faa72c89158921d4686d8765acc453'
  file: contracts/RBCToken.sol
  line: 86
  has: function _authorizeUpgrade(address) internal override onlyRole(UPGRADER_ROLE) {}
  says: only UPGRADER_ROLE can upgrade the implementation
  for:
  - notes
- id: impl-slot
  storage: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000056ff702be8faa72c89158921d4686d8765acc453'
  says: the proxy runs RBCToken at 0x56ff...c453
  for:
  - notes
- id: name
  call: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  fn: name()(string)
  is: RBC
  says: the token's name
  for:
  - what
- id: symbol
  call: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  fn: symbol()(string)
  is: RBC
  says: the token's symbol
  for:
  - what
- id: supply
  call: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 RBC (18 decimals) exist
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: default-admin
  call: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  fn: defaultAdmin()(address)
  is: '0xd93559553a8b588B5262f7d4Cd21a6F558422258'
  says: the default admin is 0xd935...2258
  for:
  - action
  - what
  - whose
- id: upgrader
  call: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xd93559553a8b588b5262f7d4cd21a6f558422258'
  is: 'true'
  says: the admin holds UPGRADER_ROLE
  for:
  - notes
- id: admin-code
  code: '0xd93559553a8b588b5262f7d4cd21a6f558422258'
  is: empty
  says: the admin is an account with no code
  for:
  - action
  - what
- id: admin-balance
  call: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd93559553a8b588b5262f7d4cd21a6f558422258'
  is: '1000000000000000000000000000'
  says: the admin holds the whole supply
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: self-balance
  call: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  is: '0'
  says: the contract holds no RBC of its own
  for:
  - notes
- id: admin-permit-nonce
  call: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  fn: nonces(address)(uint256)
  args:
  - '0xd93559553a8b588b5262f7d4cd21a6f558422258'
  is: '0'
  says: no permit of the admin has been accepted
  for:
  - what
- id: no-pause
  selector: '0x56ff702be8faa72c89158921d4686d8765acc453'
  fn: paused()
  absent: true
  says: the token code has no pause flag
  for:
  - notes
- id: born-before
  code: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  at: 26253814
  is: empty
  says: no code at this address at block 26,253,814
  for:
  - evidence-2
- id: born
  code: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  at: 26253815
  is: contract
  says: the proxy's code appears at block 26,253,815
  for:
  - evidence-2
- id: deploy-tx
  tx: '0xa289040fbe1f781c2ab75e1e71aa40482bea6c9c95c001f829d80431dc011c80'
  ok: true
  says: the transaction that deployed the proxy and minted the supply succeeded
  for:
  - evidence-2
- id: mint-log
  logs: '0x317938aaed0eeab6fd6ebf93e332a4ef8b6fd7a8'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000d93559553a8b588b5262f7d4cd21a6f558422258'
  from: 26253815
  to: 26253815
  count: 1
  has: 033b2e3c9fd0803ce8000000
  says: at block 26,253,815 the token minted 1,000,000,000 RBC to the admin
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-317938aa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RBCToken behind ERC-1967 proxy 0x317938aa (impl 0x56ff...c453, OZ ERC20PermitUpgradeable). permit
    recovers the EIP-712 digest with ECDSA.recover, reverts on a zero recovery and unless recovered == owner, then
    sets the allowance; no ERC-1271 branch. approve and transfer need no signature. Default admin 0xd935...2258
    (no code) holds UPGRADER_ROLE and can upgrade; no pause. Deployed and initialized at block 26,253,815, minting
    all 1,000,000,000 RBC to the admin, who holds the whole supply at block 26,438,999 with permit nonce 0. Live,
    INFORMATIONAL migration notice: a holder moving to real code loses permit only, keeps approve. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; pinned checks confirm the live signer, supply, deployment and upgrade authority, with no duplicate finding."
  claims: "cb13afc970365386b88ea6431c5a6baec53326d42de57b9dd9d8fa2104cfccb5"
related: []
---

## What happens

The RBC token approves spenders by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its admin, an account with no code, holds all 1,000,000,000 RBC and has never had a permit accepted.

## Evidence

- [permit](https://etherscan.io/address/0x56ff702be8faa72c89158921d4686d8765acc453#code) accepts a signature only when the recovered address is the owner; approve sets the caller's allowance with no signature.
- [The deployment](https://etherscan.io/tx/0xa289040fbe1f781c2ab75e1e71aa40482bea6c9c95c001f829d80431dc011c80) at block 26,253,815 minted the whole supply to the admin.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x56ff...c453 (RBCToken, OpenZeppelin upgradeable ERC20Permit). permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 digest, recovers it with ECDSA.recover, which calls ecrecover (ECDSA line 190) and reverts on a zero recovery (lines 191-192), and reverts unless the recovered address equals owner; then it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts for that holder. approve (ERC20Upgradeable, lines 143-146) sets the same allowance for msg.sender without a signature; transfer (lines 121-125) moves tokens without one. There is no ERC-1271 branch. initialize mints the canonical supply once to the treasury on chain 1 (RBCToken, lines 70-72) and there is no mint function. At block 26,438,999 totalSupply is 1,000,000,000 RBC and the default admin 0xd935...2258, an account with no code, holds all of it; its permit nonce is 0. The admin holds UPGRADER_ROLE and can upgrade the implementation (RBCToken line 86).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable lines 47-70).
- Ruled out: a rated issue: the recovery is ECDSA.recover with all gas, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: the code has no paused() and RBCToken has no pause modifier, so permit, approve and transfer are open at the block.
- Ruled out: an unused implementation: this address is the proxy, initialized at block 26,253,815, and holds the token's supply and state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
