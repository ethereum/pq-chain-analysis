---
id: flatethvaultv3-096ed190-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5'
  name: FlatEthVaultV3
  code: verified
  code_url: https://etherscan.io/address/0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xddf493752e2578f64dd78249d846e3c87a6936bc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell share holders to approve spenders with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: inherits
  source: '0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5'
  file: src/FlatEthVaultV3.sol
  line: 18
  has: contract FlatEthVaultV3 is ERC4626, ERC20Permit, Ownable2Step, ReentrancyGuard {
  says: the vault's share token includes OpenZeppelin's ERC20Permit
  for:
  - what
- id: permit
  source: '0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the share holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist at the block
  for:
  - what
- id: deposits
  call: '0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5'
  fn: depositsEnabled()(bool)
  is: false
  says: deposits are disabled at the block
  for:
  - what
- id: enable
  source: '0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5'
  file: src/FlatEthVaultV3.sol
  lines:
  - 168
  - 182
  has: depositsEnabled = true;
  says: only the owner queues and then enables deposits
  for:
  - what
- id: delay
  source: '0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5'
  file: src/FlatEthVaultV3.sol
  line: 23
  has: uint64 public constant DEPOSIT_ENABLE_DELAY = 48 hours;
  says: the wait between queueing and enabling deposits is fixed in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-096ed190, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FlatEthVaultV3 shares: permit is OpenZeppelin ERC20Permit with ECDSA only, beside approve for
    the caller; no shares exist and deposits are off at the block, and the owner can enable them after a 48-hour
    delay, so it is dormant. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed after one read; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is OpenZeppelin ERC20Permit with ECDSA only (inherits, permit); approve stays direct (approve); no shares and deposits off, owner can enable after delay (supply, deposits, enable, delay)"
  claims: "7918a41989341040111645e4912a75d95f588335c13436c6be036f5bd6ed4454"
related: []
---

## What happens

The vault's shares (FETH) take an ECDSA permit: the holder's signature sets a spender's allowance. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. No shares exist and deposits are off; the owner can turn them on after 48 hours.

## Evidence

- [permit](https://etherscan.io/address/0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5#code) recovers the signer with ECDSA and requires it to be the share holder.
- [approve](https://etherscan.io/address/0x096ed1908f9cfc362f9666231c9f3c8e4838b0e5#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

FlatEthVaultV3 inherits OpenZeppelin ERC20Permit (FlatEthVaultV3.sol line 18). permit (ERC20Permit.sol lines 44-67) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (line 61), requires it to equal owner (line 62) and calls _approve(owner, spender, value). ERC20.approve (lines 132-136) does the same _approve for msg.sender with no signature. The allowance set either way is what transferFrom (ERC20.sol line 156), ERC4626 withdraw/redeem (ERC4626.sol line 268) and redeemUnderlying (FlatEthVaultV3.sol line 308) spend. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve still works. At the block totalSupply is 0 and depositsEnabled is false; the owner can call queueDepositEnable and, after DEPOSIT_ENABLE_DELAY, enableDeposits (lines 168-184).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code in permit: ERC20Permit.permit uses ECDSA.recover only (line 61).
- Ruled out: other recoveries in the vault's own code: FlatEthVaultV3.sol has no other signature check; deposits, redemptions, rewards and owner functions use msg.sender.
- Ruled out: a rated issue: the recovery forwards all gas through ECDSA.recover (no fixed gas amount), and no signature is checked after another party acted on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
