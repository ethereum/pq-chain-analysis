---
id: reclammpool-000ab385-signed-shortcut-lost
format: 2
title: Mock ReClamm pool share holders with real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  name: ReClammPool
  code: verified
  code_url: https://etherscan.io/address/0x000ab3853737842bed7dabe3540e3e5336fe62a6#code
  copies: 14
  family: 481a629e79cd07027c389014fb7a8217
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 145
  - 147
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 94
  - 97
  has: _vault.approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balance
  source: '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 77
  - 79
  has: return _vault.balanceOf(address(this), account);
  says: shares are balances of holder accounts kept by the vault
  for:
  - whose
- id: transfer
  source: '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 82
  - 85
  has: _vault.transfer(msg.sender, to, amount);
  says: a holder moves its own shares
  for:
  - whose
- id: name
  call: '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  fn: name()(string)
  is: DO NOT USE - Mock ReClamm Pool
  says: the pool names itself a mock that should not be used
  for:
  - what
- id: supply
  call: '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: registered
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolRegistered(address)(bool)
  args:
  - '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  is: 'true'
  says: the vault has the pool registered
  for:
  - what
- id: initialized
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolInitialized(address)(bool)
  args:
  - '0x000ab3853737842bed7dabe3540e3e5336fe62a6'
  is: 'false'
  says: the pool has not been initialized with liquidity
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-000ab385, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Balancer v3 ReClamm test pool (''DO NOT USE - Mock ReClamm Pool'', TEST): its share token''s permit
    checks only an ECDSA signature (ecrecover precompile), no ERC-1271; approve stays open directly. A holder whose
    account takes real code loses only permit: PQ-19, INFORMATIONAL. Dormant: registered in the vault but not initialized,
    share supply 0, no ETH. Project not set: nothing shows who deployed it. Refuter agreed on every part. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BalancerPoolToken permit recovers with ECDSA and requires the owner; approve is direct; the vault shows it registered, not initialized, with no shares (dormant, stated)"
  claims: "9cca89c7fb4eb10ac5d54fdd98dd3916b4919a7d2ddaaa86bd0a1f85230cbd66"
related: []
---

## What happens

This test pool's share token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool is registered but not initialized, and no shares exist at this date.

## Evidence

- [permit](https://etherscan.io/address/0x000ab3853737842bed7dabe3540e3e5336fe62a6#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.

## Reviewer notes

### Mechanism

ReClammPool inherits BalancerPoolToken (ReClammPool.sol line 35). permit (BalancerPoolToken.sol, lines 127-151) checks the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (ECDSA.sol line 148, the ecrecover precompile with all gas) and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then asks the vault to set the allowance. There is no ERC-1271 branch. approve (lines 94-98) asks the vault to set the same allowance for msg.sender with no signature, so a holder with real code keeps the act by a direct call. Balances and allowances live in the vault (balanceOf, lines 77-79). At the block the vault reports the pool registered but not initialized, its supply is 0, and the pool names itself 'DO NOT USE - Mock ReClamm Pool' (symbol TEST).

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 127-151), and no isValidSignature appears in the verified source.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity with all gas (ECDSA.sol line 148).
- Ruled out: a rated issue: nothing else in this pool recovers a signature; nothing is locked when permit stops for one holder.
- Ruled out: a project slug: the source imports Balancer v3 libraries and the pool's vault is 0xba1333333333a1ba1108e8412f11850a5c319ba9, but nothing read names who deployed this test pool, so no project is set.
- Ruled out: 13 other addresses run this code; their state is their own and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
