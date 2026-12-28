---
id: stakedush-ed69b81a-signed-shortcut-lost
format: 2
title: Staked USH holders whose accounts take real code lose signed permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder that moves to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  name: StakedUSH
  code: verified
  code_url: https://etherscan.io/address/0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: approve
  source: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  fn: name()(string)
  is: Staked USH
  says: the token is Staked USH
  for:
  - what
- id: supply
  call: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  fn: totalSupply()(uint256)
  is: '500000000'
  says: 500 sUSH exist at the block, the initial vault deposit
  for:
  - what
- id: asset-held
  call: '0xcf843905aa524a019cbea3ae766f3733fe6ca683'
  fn: balanceOf(address)(uint256)
  args:
  - '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  is: '500000000'
  says: the vault holds 500 USH, its asset
  for:
  - what
- id: total-assets
  source: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  file: contracts/sush/StakedUSHBase.sol
  line: 187
  has: return IERC20(asset()).balanceOf(address(this)) - getUnvestedAmount();
  says: the USH the vault holds backs the holders' shares
  for:
  - notes
- id: rescue
  source: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  file: contracts/sush/StakedUSHBase.sol
  line: 149
  has: if (address(token) == asset()) revert InvalidToken();
  says: the admin cannot rescue the USH that belongs to stakers
  for:
  - notes
- id: initial
  source: '0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e'
  file: contracts/sush/StakedUSHBase.sol
  line: 13
  has: uint256 constant INITIAL_VAULT_DEPOSIT = 500 * 10 ** 6; // 500 USH
  says: the initial vault deposit is 500 USH, the whole supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ed69b81a, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the whole 500 sUSH supply is the initial deposit that initializeVault takes from the admin
    and mints to the admin; no user holding is shown, so whose should be operator or left empty, not users (the
    card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakedUSH: permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter: nothing shows
    that the 500 USH is a user''s, since it is the admin''s initial deposit; whose is left empty now.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the share's permit is ECDSA-only; approve, cooldown and unstake are direct calls: PQ-19, INFORMATIONAL."
  claims: "c94b62744862afb98f77e8bc171e7b49f74b9347548be58db2503c98ae8a3449"
related: []
---

## What happens

Staked USH is a staking vault share that a holder can approve by an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The holder can still call approve directly. The vault holds 500 USH, the size of its initial deposit.

## Evidence

- [permit](https://etherscan.io/address/0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e#code) recovers the signer with ECDSA and requires it to equal the owner before approving.
- [approve](https://etherscan.io/address/0xed69b81a51e9c9bf5dce08075f192fe7b3ae662e#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) hashes the EIP-712 permit, recovers the signer with ECDSA.recover, which calls ecrecover (ECDSA.sol line 148) and has no ERC-1271 branch, and reverts unless the signer equals owner; it then calls _approve. approve (ERC20.sol, lines 120-124) gives the same allowance for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit fails for that holder, while approve stays open. The vault (StakedUSHBase/StakedUSH) uses allowances for transferFrom and for ERC4626 withdraw/redeem by a spender; cooldown is 28 days at the block, so withdraw/redeem are off and holders exit by cooldownShares/cooldownAssets then unstake, all by direct calls without signatures. At the block the vault is initialized: totalSupply is 500,000,000 (500 sUSH, 6 decimals), it holds 500 USH (its asset), and the owner, an account with an EIP-7702 delegation, holds no shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: ECDSA.recover only calls ecrecover (line 148); the contracts have no isValidSignature call.
- Ruled out: breaks-by-itself: no fixed gas to the precompile; permit is the only recovery and it forwards all gas through Solidity's ecrecover.
- Ruled out: unused: the vault is initialized (totalSupply 500,000,000) and holds 500 USH, so the address is in use.
- Ruled out: rated signature: permit is checked once, by whoever submits it; no party holds a signature that the contract checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
