---
id: poolmptoken-16936cf5-signed-shortcut-lost
format: 2
title: mpBTC pool token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  name: PoolMpToken
  code: verified
  code_url: https://etherscan.io/address/0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036#code
  copies: 2
  family: 7831dc2f652e5b3599e38cf386cc03c0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the holder, then sets the holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  fn: symbol()(string)
  is: mpBTC
  says: the token's symbol is mpBTC
  for:
  - what
- id: name
  call: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  fn: name()(string)
  is: Satohsi Mining Pool Token
  says: the token's name
  for:
  - notes
- id: supply
  call: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: restrict
  call: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  fn: restrictTransfer()(bool)
  is: 'false'
  says: transfers are not limited to a whitelist
  for:
  - notes
- id: pool-dao
  call: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  fn: poolDAO()(address)
  is: '0xA5bB59E30E2CC0Ae3d667623322c7755807e9F9E'
  says: the token's pool contract
  for:
  - what
- id: pool-minter
  call: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xA5bB59E30E2CC0Ae3d667623322c7755807e9F9E'
  is: 'true'
  says: the pool contract holds MINTER_ROLE
  for:
  - what
- id: pool-admin
  call: '0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xA5bB59E30E2CC0Ae3d667623322c7755807e9F9E'
  is: 'true'
  says: the pool contract holds the admin role
  for:
  - notes
- id: pool-token
  call: '0xa5bb59e30e2cc0ae3d667623322c7755807e9f9e'
  fn: mpToken()(address)
  is: '0x16936cF5A8b32e5Bcb85E18c8dA0ef06423AC036'
  says: the pool contract names this token as its mpToken
  for:
  - notes
- id: pool-mint
  bytecode: '0xa5bb59e30e2cc0ae3d667623322c7755807e9f9e'
  has: 6340c10f19
  says: the pool contract's code pushes the mint(address,uint256) selector
  for:
  - notes
- id: pool-owner
  call: '0xa5bb59e30e2cc0ae3d667623322c7755807e9f9e'
  fn: owner()(address)
  is: '0x5285B8c3c28e1C50D939Ab3e1ebBC739b80EBf80'
  says: the pool contract's owner
  for:
  - notes
- id: pool-stranger
  call: '0xa5bb59e30e2cc0ae3d667623322c7755807e9f9e'
  data: '0x7f9b77d70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x118cdaa70000000000000000000000003333333333333333333333333333333333333333'
  says: the pool's reward function reverts with OwnableUnauthorizedAccount for anyone but its owner
  for:
  - notes
- id: pool-by-owner
  call: '0xa5bb59e30e2cc0ae3d667623322c7755807e9f9e'
  data: '0x7f9b77d70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5285B8c3c28e1C50D939Ab3e1ebBC739b80EBf80'
  reverts_with: Not registered
  says: for its owner the same call passes the owner check and stops at an unregistered reward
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
- who: r-16936cf5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PoolMpToken (mpBTC) at 0x16936cf5 is an OpenZeppelin 5 ERC20Permit token and is not upgradeable.
    permit recovers the signer with ECDSA.recover and has no ERC-1271 path. A holder whose account takes real code
    loses permit but can still call approve. An EIP-7702 delegation keeps working. At block 26438999 totalSupply
    is 0 and the token holds no ETH. The pool contract 0xa5bb59e3 holds MINTER_ROLE and the admin role and names
    this token as its mpToken. Its code contains the mint selector. Its reward function reverts for a stranger and
    gets past the owner check for its owner, 0x5285b8c3. So the token is dormant, and the pool''s owner can restart
    it. restrictTransfer is false. Rated INFORMATIONAL, migration notice PQ-19 (signed shortcut lost). The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20Permit's ECDSA-only recovery and ERC20.approve establish PQ-19; source shows no closure guard, pinned reads confirm supply and pool roles, and no duplicate is filed."
  claims: "0294a95310121c926ebb580b463c4d2634c269885e0ed2ef60767b30e7955370"
related: []
---

## What happens

The mpBTC pool token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens exist at the block; its pool contract holds the minter role.

## Evidence

- [permit](https://etherscan.io/address/0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036#code) recovers the signer with ECDSA and requires it to be the holder.
- [approve](https://etherscan.io/address/0x16936cf5a8b32e5bcb85e18c8da0ef06423ac036#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

PoolMpToken is a plain (not upgradeable) OpenZeppelin 5 ERC-20 with ERC20Permit and AccessControl. permit (ERC20Permit, lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover, reverts unless it equals owner, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so its permit reverts. approve (ERC20, lines 120-124) sets the caller's allowance with no signature, so the act stays open. At block 26,438,999 totalSupply is 0. hasRole at the block shows the immutable poolDAO, 0xa5bb59e30e2cc0ae3d667623322c7755807e9f9e, holds MINTER_ROLE and the admin role. That pool contract (unverified) names this token as mpToken, its runtime contains the mint selector, and a simulated call of its reward function 0x7f9b77d7 reverts with OwnableUnauthorizedAccount for a stranger and passes the owner check for its owner 0x5285b8c3c28e1c50d939ab3e1ebbc739b80ebf80, reverting later with Not registered. restrictTransfer is false, so transfers are not limited to a whitelist.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 42-65); it only fails for them, nothing else is lost.
- Ruled out: a second signed path: the only recovery in the source is permit's ECDSA.recover; mint, burn and the whitelist functions are role-gated calls with no signature.
- Ruled out: a fault with nobody migrating: ECDSA.recover forwards all gas to the precompile, so the higher price does not break permit.
- Ruled out: a closed path: the supply is 0 at the block, but the pool contract holds the minter role and its owner-only reward functions pass the owner check for its owner, so tokens can still be minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
