---
id: ovault-ff00d988-signed-shortcut-lost
format: 2
title: OVAULT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  name: OVAULT
  code: verified
  code_url: https://etherscan.io/address/0x66b203099132713edc5de034aa56e16e8dae20b8#code
  proxy_of: '0x66b203099132713edc5de034aa56e16e8dae20b8'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; approve and EIP-7702 delegations keep
  working.
evidence_level: source
checks:
- id: name
  call: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  fn: name()(string)
  is: OVAULT
  says: the token at this proxy calls itself OVAULT
  for:
  - what
- id: supply
  call: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: holders
  call: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  fn: holders()(uint256)
  is: '3'
  says: the token counts three holders
  for:
  - what
- id: paused
  call: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: impl
  storage: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x66b203099132713edc5de034aa56e16e8dae20b8'
  says: the proxy's EIP-1967 slot names the OVAULT implementation
  for:
  - what
- id: permit-src
  source: '0x66b203099132713edc5de034aa56e16e8dae20b8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit checks only the deadline before the signature
  for:
  - what
- id: recover
  source: '0x66b203099132713edc5de034aa56e16e8dae20b8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x66b203099132713edc5de034aa56e16e8dae20b8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x66b203099132713edc5de034aa56e16e8dae20b8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x66b203099132713edc5de034aa56e16e8dae20b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x66b203099132713edc5de034aa56e16e8dae20b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  data: '0xd505accf000000000000000000000000cc6054012e35de6d20616f49b94f2adfe429bf51000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6710ccdc03c1dd48cf67855345db35c4e1004f4e9c1e8d7c6515bfc16df5d708306fcfb58bdccf740c5e3060c7016d7cd1143707a0fe2c3f4c1db8a71a6ff2ff'
  is: ''
  says: 'a permit signed by a throwaway key for its own address succeeds at the block: nothing else guards the signed
    path'
  for:
  - what
- id: permit-bad
  call: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  data: '0xd505accf000000000000000000000000cc6054012e35de6d20616f49b94f2adfe429bf51000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6710ccdc03c1dd48cf67855345db35c4e1004f4e9c1e8d7c6515bfc16df5d708306fcfb58bdccf740c5e3060c7016d7cd1143707a0fe2c3f4c1db8a71a6ff2ff'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature with a changed value reverts: the recovered address must be the holder'
  for:
  - evidence-1
- id: approve-ok
  call: '0xff00d98863a854f0dd904a6a8800cf4db1b27617'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  from: '0xCC6054012E35dE6d20616f49b94f2AdFE429BF51'
  is: 'true'
  says: a direct approve by a holder's own address succeeds at the block
  for:
  - action
  - evidence-2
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
- who: r-ff00d988, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: OVAULT proxy running 0x66b20309: permit ECDSA-only, approve open; supply 1e29, 3 holders,
    not paused. PQ-19 INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ovault-ff00d988-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "3ba60920953a1ebc612e27278f605806e670c5397bfe3a762f005af124cac30a"
related: []
---

## What happens

The OVAULT token lets a holder approve a spender by calling approve or by a permit, an ECDSA signature of the holder. It is not paused, and a fresh permit goes through at this block. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x66b203099132713edc5de034aa56e16e8dae20b8#code) recovers the signer with ECDSA and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x66b203099132713edc5de034aa56e16e8dae20b8#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy (ProxyWrapper, an ERC1967Proxy) delegates to the OVAULT implementation named in its EIP-1967 slot. OVAULT inherits ERC20PermitUpgradeable: permit checks the deadline (line 65), hashes the EIP-2612 struct with the holder's nonce, builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71, which calls ecrecover with all remaining gas) and requires it to equal the owner argument (line 72) before _approve. approve (ERC20Upgradeable, lines 141-143) sets the caller's allowance directly. The pause in OVAULT guards only _beforeTokenTransfer, not permit or approve; paused() is false at the block anyway. A permit signed by a throwaway key succeeds in an eth_call at the block; the same signature with a changed value reverts 'ERC20Permit: invalid signature'. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: a gas amount fixed in code: ECDSAUpgradeable calls ecrecover through Solidity's builtin (line 139), which forwards all remaining gas.
- Ruled out: a pause, role or other guard that closes permit: the deadline and nonce are the only guards; a fresh permit succeeds at the block.
- Ruled out: another signed function: OVAULT's own source recovers no signature; permit is the only caller of ECDSA recovery.
- Ruled out: an unused address: this proxy is initialized and in use (supply 1e29 base units, 3 holders); its implementation is a separate row, removed as not in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
