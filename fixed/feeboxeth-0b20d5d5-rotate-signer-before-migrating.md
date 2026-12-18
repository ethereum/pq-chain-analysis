---
id: feeboxeth-0b20d5d5-rotate-signer-before-migrating
format: 2
title: Cian fee box must replace its signer key before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the timelock can then install a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4'
  name: FeeBoxETH
  label: 'Cian: Flagship Fee Box ETH'
  code: verified
  code_url: https://etherscan.io/address/0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4#code
  copies: 2
  family: 768d868cf8b54f65b16b07aa7d26ea55
  upgradeable: 'no'
  admin: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
value:
  usd: 3824
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Install a new balanceController through the timelock (initialize) before moving the current signer's account
  to real code.
evidence_level: source
checks:
- id: verify
  source: '0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4'
  file: contracts/adapters/feeBox/FeeBoxETH.sol
  line: 45
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered ECDSA address must equal the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: wsig
  source: '0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4'
  file: contracts/adapters/feeBox/FeeBoxETH.sol
  lines:
  - 168
  - 177
  has: balanceController,
  says: withdrawWithPermit verifies the signature against balanceController
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4'
  file: contracts/adapters/feeBox/FeeBoxETH.sol
  lines:
  - 71
  - 77
  has: balanceController = _balanceController;
  says: initialize, timelock only, replaces the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ledger
  source: '0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4'
  file: contracts/adapters/feeBox/FeeBoxETH.sol
  line: 65
  has: mapping(address => uint256) public ethBalance;
  says: the box keeps a per-user ETH balance
  for:
  - what
  - whose
- id: signer
  call: '0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4'
  fn: balanceController()(address)
  is: '0x5cd3d24377b517a93d4d32bb015c60dde7e1313e'
  says: the signer key at the block
  for:
  - action
  - what
- id: timelock
  call: '0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4'
  fn: TIMELOCK_ADDRESS()(address)
  is: '0xb39e6f93cff9af7011810f41a4ed9b14582019b7'
  says: the timelock that can call initialize
  for:
  - action
  - justification
  - what
- id: tladmin
  call: '0xb39e6f93cff9af7011810f41a4ed9b14582019b7'
  fn: admin()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the timelock has a set admin
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b20d5d5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cian FeeBoxETH (verified): deposits and withdrawals go only through the adapter manager and need
    the balanceController''s ECDSA signature; the timelock (one-day delay, live admin with 1,815 transactions) can
    set a new balanceController by re-running initialize (onlyTimelock, no one-time flag; it rewrites feeReceiver
    too). Re-rated from LOW to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The deposit and withdraw paths both require an ECDSA signature recovered to the stored balanceController, and the timelock can replace that key through initialize; PQ-17, migration-notice, INFORMATIONAL with liveness impact and the rotate action all follow the rules."
  claims: "adef121075dc2cb78c510421f93f2eb3cf9bbaa2ca2d0368a13cf9b838c39459"
related: []
---

## What happens

This fee box holds users' ETH gas deposits. Deposits and withdrawals need an ECDSA signature from the stored balanceController key. If that key's account moves to real code, its signatures stop recovering and withdrawals halt until the timelock sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawWithPermit](https://etherscan.io/address/0x0b20d5d59e14c71a948d55439019a2aaf74fa7b4#code) requires a signature recovered to balanceController; initialize, callable by the timelock, replaces it.

## Reviewer notes

### Mechanism

depositWithPermit and withdrawWithPermit (FeeBoxETH.sol 107-193), called through the adapter manager, call verify(balanceController, ...) which recovers an eth-signed message hash with ECDSA (VerifierBasic recoverSigner) and compares it to balanceController (line 45). balanceController is 0x5cd3...313e, an account with no code at the block. initialize (lines 71-77, onlyTimelock) sets balanceController and feeReceiver and can be called again; the timelock 0xb39e...19b7 has a one-day delay and admin 0x8fa9...2553.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verify only compares the ECDSA-recovered address (line 45).
- Ruled out: a fixed gas amount: recovery goes through OpenZeppelin ECDSA with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
