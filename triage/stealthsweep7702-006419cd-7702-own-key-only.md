---
id: stealthsweep7702-006419cd-7702-own-key-only
format: 2
title: "Stealth sweeps stop if the account takes real code with no recovery set"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if an account takes this logic as real code before it names a recovery address; its one user named none."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-28
block: 26726393
contract:
  address: "0x006419cd2b8fd041ec5c0b77206be43437b9e433"
  name: "StealthSweep7702"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x006419cd2b8fd041ec5c0b77206be43437b9e433#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Call setRecovery with a post-quantum account before the account takes real code, or keep the EIP-7702 delegation."
evidence_level: source
checks:
- id: deleg
  code: "0x0e3a77e62da12c97063a68e532cd9f1cc59f852e"
  is: "delegation"
  target: "0x006419cd2b8fd041ec5c0b77206be43437b9e433"
  says: "the account's code is an EIP-7702 delegation to the sweep logic"
  for: [what, evidence-2, justification, action]
- id: own
  source: "0x006419cd2b8fd041ec5c0b77206be43437b9e433"
  file: "src/vendor/StealthSweep7702.sol"
  line: 167
  has: "got == address(this)"
  says: "a signature counts only when it recovers to the account itself"
  for: [what, evidence-1, justification]
- id: sweep
  source: "0x006419cd2b8fd041ec5c0b77206be43437b9e433"
  file: "src/vendor/StealthSweep7702.sol"
  line: 135
  has: "msg.sender != recovery()"
  says: "sweep takes a self-call, a signature by the account, or a call from the recovery address"
  for: [what, evidence-1, justification, action]
- id: setrec
  source: "0x006419cd2b8fd041ec5c0b77206be43437b9e433"
  file: "src/vendor/StealthSweep7702.sol"
  line: 120
  has: "if (msg.sender != address(this)) _checkSig(setRecoveryDigest(r, nonce, deadline), sig);"
  says: "naming a recovery address needs the account itself or its signature"
  for: [what, action, notes]
- id: norec
  call: "0x0e3a77e62da12c97063a68e532cd9f1cc59f852e"
  fn: "recovery()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no recovery address is set at the block"
  for: [what, evidence-2, justification]
- id: nonce
  nonce: "0x0e3a77e62da12c97063a68e532cd9f1cc59f852e"
  is: 1
  says: "the account has used one nonce, its delegation"
  for: [notes]
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0e3a77e62da12c97063a68e532cd9f1cc59f852e"]
  is: 0
  says: "the account holds no ETH"
  for: [notes]
- id: first
  tx: "0xdd2d4229124a682eaf37dbf8c5f46f7a718d529a664a4473969d8b708c72d11b"
  to: "0x0e3a77e62da12c97063a68e532cd9f1cc59f852e"
  ok: true
  says: "the transaction that delegated the account and called it succeeded"
  for: [evidence-2, notes]
- id: eip
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for: [what, justification, action]
- id: eip3607
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An account runs this sweep logic through an EIP-7702 delegation. The logic moves the account's tokens and ETH on its own signature, or on a recovery address's call. The one account that uses it has set none. If it takes this logic as real code first, no signature counts and nothing can be swept.

## Evidence

- [sweep](https://etherscan.io/address/0x006419cd2b8fd041ec5c0b77206be43437b9e433#code) accepts the account itself, a signature that recovers to it, or its recovery address, and nobody else.
- The one [account](https://etherscan.io/address/0x0e3a77e62da12c97063a68e532cd9f1cc59f852e) that delegates to this logic was [used once](https://etherscan.io/tx/0xdd2d4229124a682eaf37dbf8c5f46f7a718d529a664a4473969d8b708c72d11b), and has no recovery address.

## Reviewer notes

### Mechanism

StealthSweep7702 (verified at 0x006419cd) checks signatures in _validSig: the recovered address must equal address(this), and the account's raw code must be empty or a delegation (lines 159 to 167). sweep (line 135) also accepts recovery(), a stored address. setRecovery needs a self-call or the account's signature, so it only works while the key does. With real code the recovery returns nothing, and EIP-3607 stops the account's own transactions.

The logic was written with EIP-8151 in mind and gives a way out, so the notice is about using it in time. One account delegates to it. It holds no ETH.

### Checks

- eth_getCode at block 26,726,393: 5,691 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,726,393: no answer
- Sourcify for 0x006419cd2b8fd041ec5c0b77206be43437b9e433: verified, name StealthSweep7702
- value at block 26,726,393: 0.00 ETH + 0 priced tokens = $0
- Accounts on the delegate: one, from every EIP-7702 authorization to it between blocks 26,680,000 and the block (Xatu).

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726393.
- 2026-12-28: #5973, #6024: filed on the delegate, one card per delegate; it replaces the entry on the account that delegates to it.
