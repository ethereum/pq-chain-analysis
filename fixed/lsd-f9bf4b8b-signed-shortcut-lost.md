---
id: lsd-f9bf4b8b-signed-shortcut-lost
format: 2
title: Cavro ETH holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migration to real code stops a holder's permits; direct approval remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9bf4b8bd40bc82269841769350c8eeeb7184759'
  name: LSD
  code: verified
  code_url: https://etherscan.io/address/0x1047efc83e1ae3f0d0941ccb1f236cba67f80355#code
  proxy_of: '0x1047efc83e1ae3f0d0941ccb1f236cba67f80355'
  copies: 1
  upgradeable: 'yes'
  admin: '0x95db075945866d13505968865da2d774ec5a4656'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch integrations to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: proxy
  storage: '0xf9bf4b8bd40bc82269841769350c8eeeb7184759'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001047efc83e1ae3f0d0941ccb1f236cba67f80355'
  says: The proxy runs the reviewed implementation.
  for:
  - notes
- id: name
  call: '0xf9bf4b8bd40bc82269841769350c8eeeb7184759'
  fn: name()(string)
  is: Cavro ETH
  says: The token's on-chain name is Cavro ETH.
  for:
  - what
- id: supply
  call: '0xf9bf4b8bd40bc82269841769350c8eeeb7184759'
  fn: totalSupply()(uint256)
  is: 15086120134385354
  says: The proxy has issued token supply.
  for:
  - notes
- id: paused
  call: '0xf9bf4b8bd40bc82269841769350c8eeeb7184759'
  fn: paused()(bool)
  is: true
  says: The proxy is paused at the pinned block.
  for:
  - what
- id: inheritance
  source: '0x1047efc83e1ae3f0d0941ccb1f236cba67f80355'
  file: src/LSD.sol
  lines:
  - 47
  - 302
  has: ERC20PermitUpgradeable
  says: LSD inherits permit and ERC20 approvals without overriding their authorization or allowance functions.
  for:
  - evidence-2
  - what
- id: permit
  source: '0x1047efc83e1ae3f0d0941ccb1f236cba67f80355'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit verifies deadline, nonce and holder recovery before approving; it has no pause guard or ERC-1271
    fallback.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recovery
  source: '0x1047efc83e1ae3f0d0941ccb1f236cba67f80355'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 170
  - 205
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the affected precompile and propagates invalid recovery as an error.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1047efc83e1ae3f0d0941ccb1f236cba67f80355'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: Direct approval sets the caller's allowance without signature recovery.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x1047efc83e1ae3f0d0941ccb1f236cba67f80355'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 297
  - 309
  has: $._allowances[owner][spender] = value;
  says: Allowance writes check address validity but not pause state.
  for:
  - evidence-2
  - justification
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
- who: r-f9bf4b8b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Cavro ETH proxy is paused and has supply, but inherited permit and direct approve do not apply the
    deposit and withdrawal pause. INFORMATIONAL PQ-19 concerns holder migration; use direct approvals before moving
    to real code. Author and refuter agree, including a pinned direct-call check. No correction or fork replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy supply and pause match the notice; LSD leaves inherited permit and approve unchanged, and their allowance writer does not apply the deposit pause."
  claims: "1f3ff05069f95b56bbabeb297c225cb5062acbf169852d839a72a24cdb8e76e4"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy supply and pause match the notice; LSD leaves inherited permit and approve unchanged, and their allowance writer does not apply the deposit pause."
  claims: "1f3ff05069f95b56bbabeb297c225cb5062acbf169852d839a72a24cdb8e76e4"
related: []
---

## What happens

Cavro ETH is paused, but permit and approve are not pause-gated. Under EIP-8151, holders who move to real code lose ECDSA permits but keep direct approvals. EIP-7702 delegations keep recovering.

## Evidence

- [Permit](https://etherscan.io/address/0x1047efc83e1ae3f0d0941ccb1f236cba67f80355#code) recovers the holder's signature before setting an allowance.
- [Approve](https://etherscan.io/address/0x1047efc83e1ae3f0d0941ccb1f236cba67f80355#code) sets the caller's allowance without a signature or pause check.

## Reviewer notes

### Mechanism

The EIP-1967 implementation is LSD, inheriting ERC20PermitUpgradeable and ERC20Upgradeable. Permit checks its deadline, consumes the owner's nonce, hashes the typed permit, and calls ECDSA.recover. The recovered address must equal the permit owner before _approve writes the allowance. ECDSA uses ecrecover and rejects a failed recovery. No ERC-1271 branch exists here. Direct approve uses _msgSender and the same _approve. Neither approval path is pause-gated; LSD does not override them. The proxy has issued supply at the pinned block, so this is not a finding about unused implementation code. Paused deposits and withdrawals are distinct from the approval path reviewed here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Wrong code or unused implementation: the proxy implementation slot matches the reviewed source; name and issued supply were read through the proxy.
- Ruled out: Path closed by pause: paused() is true, but inherited permit, approve and _approve have no pause guard, and LSD does not override them.
- Ruled out: ERC-1271 fallback: the permit path calls ECDSA.recover directly and has no contract-signature alternative.
- Ruled out: Own-signature-only exit and later reliance: this signature sets an allowance, which the holder can also replace with direct approve.
- Ruled out: Activation gas failure: no replay is supplied for this added row, and the source uses Solidity ecrecover without a literal gas cap. No gas-failure claim is made.
- Ruled out: No claim is made that the proxy holds no assets or that all withdrawals remain available. The notice concerns approvals only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
