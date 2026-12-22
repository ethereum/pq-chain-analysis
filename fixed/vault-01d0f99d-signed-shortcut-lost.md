---
id: vault-01d0f99d-signed-shortcut-lost
format: 2
title: WBTC vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose only the signed permit; approving directly stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01d0f99d94766f95c62d7a2b968d1ff02057efa0'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x5f7162342028a99fe1f81cbc0fb98589c407d4bb#code
  proxy_of: '0x5f7162342028a99fe1f81cbc0fb98589c407d4bb'
  copies: 43
  family: 3bcb35b82442e2f093a6f7b36fabe6ee
  upgradeable: 'no'
  admin: '0x564fbe59c448743fa9382e691a0320458f6dcde5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5f7162342028a99fe1f81cbc0fb98589c407d4bb'
  file: src/vault/Vault.sol
  line: 756
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5f7162342028a99fe1f81cbc0fb98589c407d4bb'
  file: src/vault/Vault.sol
  lines:
  - 780
  - 783
  has: recoveredAddress != owner
  says: the recovered address must be the holder, then the allowance is set
  for:
  - evidence-1
- id: deadline
  source: '0x5f7162342028a99fe1f81cbc0fb98589c407d4bb'
  file: src/vault/Vault.sol
  line: 751
  has: if (deadline < block.timestamp) revert PermitDeadlineExpired(deadline);
  says: the only guard before recovery is the deadline
  for:
  - what
- id: nopause
  source: '0x5f7162342028a99fe1f81cbc0fb98589c407d4bb'
  file: src/vault/Vault.sol
  lines:
  - 742
  - 750
  has: ) public virtual {
  says: permit carries no pause or other modifier
  for:
  - what
- id: no1271
  bytecode: '0x5f7162342028a99fe1f81cbc0fb98589c407d4bb'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5f7162342028a99fe1f81cbc0fb98589c407d4bb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: asset
  call: '0x01d0f99d94766f95c62d7a2b968d1ff02057efa0'
  fn: asset()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the vault's asset is WBTC
  for:
  - what
- id: supply
  call: '0x01d0f99d94766f95c62d7a2b968d1ff02057efa0'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist at the block
  for:
  - evidence-2
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01d0f99d94766f95c62d7a2b968d1ff02057efa0'
  is: 0
  says: the vault holds no WBTC
  for:
  - evidence-2
- id: adapted
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01d0f99d94766f95c62d7a2b968d1ff02057efa0'
  is: 0
  says: the vault holds no shares of its adapter
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01d0f99d94766f95c62d7a2b968d1ff02057efa0'
  is: 0
  says: the vault holds no ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01d0f99d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Popcorn WBTC vault clone: the EIP-2612 permit accepts only an ECDSA signature from the holder, no
    ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live (only
    the deadline guards it; pause does not cover it). Refuter agreed; an Etherscan-based line was cut before refuting.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Vault.sol:742-785) is ecrecover-only, deadline-guarded, no 1271; approve (ERC20Upgradeable.sol:141-145) stays; live state stated; node reads match"
  claims: "b5ed4691844972fd2c458b2ad2c13b0311ecd66427a0fcbdd19532d34bbb2a81"
related: []
---

## What happens

Holders of this WBTC vault's shares can approve a spender with an ECDSA-signed permit or by calling approve themselves. The permit is live, guarded only by a deadline, though no shares exist yet. A holder whose account takes real code loses the permit only.

## Evidence

- [permit](https://etherscan.io/address/0x5f7162342028a99fe1f81cbc0fb98589c407d4bb#code) accepts only an ecrecover match with the holder, with no ERC-1271 call; approve needs no signature.
- The [vault](https://etherscan.io/address/0x01d0f99d94766f95c62d7a2b968d1ff02057efa0) has issued no shares and holds no WBTC, adapter shares or ETH.

## Reviewer notes

### Mechanism

The address is a minimal clone of Vault 0x5f71…d4bb; the clone cannot be repointed. permit (Vault.sol lines 742-785) reverts past the deadline, recovers the signer with ecrecover over the EIP-712 Permit hash and requires it to equal owner, then sets the allowance. It has no whenNotPaused modifier and no ERC-1271 branch. ERC20 approve and increaseAllowance (lines 141-145, 182-186) set the same allowance for msg.sender with no signature. The owner (0x564f…cde5, a contract) can pause deposits and change fees, the adapter and the deposit limit, none of which touch permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 43 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 742-785) and the selector 0x1626ba7e is not in the implementation's code.
- Ruled out: a pause or other guard on permit: only the deadline check at line 751; paused() is false at the block anyway.
- Ruled out: a rated issue: no replay or real recovery is recorded for this address, and it has no shares, so no holder relies on a signature today.
- Ruled out: other copies: 42 more addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
