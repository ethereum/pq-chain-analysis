---
id: rebalancer-91134a04-signed-shortcut-lost
format: 2
title: Rebalancer vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91134a0450628846b3853e93444a7cd20a02f4ba'
  name: Rebalancer
  code: verified
  code_url: https://etherscan.io/address/0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6#code
  proxy_of: '0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x62c62eaaee174245db384cad1fa81e94e350f27e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the vault code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the vault code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: deposit-open
  call: '0x91134a0450628846b3853e93444a7cd20a02f4ba'
  fn: paused(uint8)(bool)
  args:
  - 0
  is: false
  says: deposits are not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x91134a0450628846b3853e93444a7cd20a02f4ba'
  fn: totalSupply()(uint256)
  is: '1000000'
  says: 1,000,000 share units (1 share at 6 decimals) exist
  for:
  - evidence-3
  - what
- id: self-shares
  call: '0x91134a0450628846b3853e93444a7cd20a02f4ba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91134a0450628846b3853e93444a7cd20a02f4ba'
  is: '1000000'
  says: the vault itself holds every share
  for:
  - evidence-3
  - what
- id: permit-head
  source: '0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 55
  has: ) public virtual {
  says: permit carries no pause or role modifier
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-91134a04, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FCE Tether USD vault (proxy to Rebalancer 0x87a66f0a): permit is OpenZeppelin''s, recovering only
    an ECDSA signer, no ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL
    PQ-19; live (no pause or window; deposits open). The vault holds its single share itself at the block. Refuter
    agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the named holder with ECDSA only (ERC20PermitUpgradeable.sol:64-69), approve stays (143-147); live: paused(0) and paused(1) false at the block"
  claims: "bb0c781e4988f65adc0866c65360d7066e584aaf1da36c4f0e1848ec34a812d1"
related: []
---

## What happens

The vault's shares take an ECDSA permit that must recover the named holder; it never asks a holder with real code. Such a holder loses permit; approve still works, and an EIP-7702 delegation keeps permit. Permit is live: it has no pause, deposits are open, and the vault holds all shares itself.

## Evidence

- [permit](https://etherscan.io/address/0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6#code) recovers the signer with ECDSA and reverts unless it is the holder; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x87a66f0a4951025a5b8f59f36c4d66aaf1eee3d6#code) sets the caller's own allowance with no signature.
- The [vault](https://etherscan.io/address/0x91134a0450628846b3853e93444a7cd20a02f4ba) has 1 share in all (6 decimals), held by the vault itself, and deposits are not paused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation is Rebalancer, an ERC-4626 vault over USDT whose shares (fUSDT) inherit OpenZeppelin ERC20PermitUpgradeable. permit (lines 47-70) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers with ECDSA.recover(hash, v, r, s) and reverts unless the result equals the owner argument, then approves. permit has no pause modifier; only deposit/mint and withdraw/redeem check PausableActions. approve (ERC20Upgradeable lines 143-147) sets the caller's allowance with no signature, so a holder with real code keeps the same act by a direct call. Withdraw and redeem by a spender use the allowance either way. At the block the supply is the 1,000,000-unit (1 USDT) initial deposit minted to the vault itself in initialize, deposits and withdrawals are not paused, and the proxy admin is owned by the vault's timelock.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a closed path: permit has no pause or window; deposits are not paused (paused(0) is false), so new holders can arrive.
- Ruled out: a rated issue: no recovery uses a fixed gas amount (OpenZeppelin ECDSA uses the precompile with all gas), and no signature another party already relies on is rechecked later.
- Ruled out: an unused implementation: the row's address is the proxy, initialized, with supply and a domain separator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
