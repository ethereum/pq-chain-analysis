---
id: cryptocyte-7ff43e65-withdraw-needs-no-code
format: 2
title: Holders whose accounts take code cannot move CryptoCyte tokens
status: candidate
severity: INFORMATIONAL
justification: Breaks only once a holder's account takes code; nothing is held here, and the live admin can whitelist it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  name: CryptoCyte
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Tell holders to move tokens before their accounts take code; the admin can whitelist one only after.
evidence_level: source
checks:
- id: gate-from
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  lines:
  - 5860
  - 5861
  has: 'require(_contractWhitelist[from], "CryptoCyte: sender contract not whitelisted");'
  says: a sender with code must be on the contract whitelist
  for:
  - what
  - evidence-1
- id: gate-to
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  lines:
  - 5865
  - 5866
  has: 'require(_contractWhitelist[to], "CryptoCyte: recipient contract not whitelisted");'
  says: a recipient with code must be on the contract whitelist
  for:
  - what
  - notes
- id: is-code
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  line: 5876
  has: return account.code.length > 0;
  says: any account with code counts, a delegated account included
  for:
  - what
  - evidence-1
  - justification
- id: caller-with-code
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: 'CryptoCyte: sender contract not whitelisted'
  says: a transfer from an address with code reverts at the gate
  for:
  - what
  - evidence-1
  - justification
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the caller of the previous check has code
  for:
  - evidence-1
- id: caller-without-code
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0x0072819b8aabe3f5975453b0c44817c18535a59d'
  is: true
  says: the same transfer from an address without code succeeds
  for:
  - evidence-1
  - justification
- id: eoa-code
  code: '0x0072819b8aabe3f5975453b0c44817c18535a59d'
  is: empty
  says: that caller has no code
  for:
  - evidence-1
- id: wl-admin
  source: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  file: CryptoCyte.sol
  lines:
  - 5807
  - 5809
  has: 'require(_isContract(contractAddress), "CryptoCyte: not a contract");'
  says: the admin role whitelists only an address that already has code
  for:
  - action
  - notes
- id: no-supply
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist here at the block
  for:
  - what
  - justification
- id: admin-live
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: true
  says: the initial owner still holds the admin role here
  for:
  - action
  - notes
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- cryptocyte-7ff43e65-signed-shortcut-lost
---

## What happens

This CryptoCyte token refuses a transfer from or to any account with code unless the admin role has whitelisted it. No tokens exist here at the block, but the minter can mint them; a holder whose account takes code, a delegation included, could then not move its tokens.

## Evidence

- [_update](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) refuses a sender with code that is not whitelisted; a transfer from an address with code reverts there, the same from one without code succeeds.

## Reviewer notes

### Mechanism

_update (CryptoCyte.sol lines 5850-5868) runs on every transfer: a sender with code must be in _contractWhitelist (line 5861), and so must a recipient with code (line 5866). _isContract is account.code.length > 0 (line 5876), so an EIP-7702 delegation counts too. addContractToWhitelist is DEFAULT_ADMIN_ROLE only and requires the address to already have code (lines 5807-5809). The gate reads the caller's code, not a signature, so a post-quantum signature does not open it. The initial owner 0x06cd2a24 holds DEFAULT_ADMIN_ROLE at the block and can whitelist an account that has code. The initializer also grants UPGRADER_ROLE to the initial owner (line 5689), a second admin path. The permit shortcut is a separate card.

### Checks

- eth_getCode at block 26,438,999: 12,867 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,438,999: no answer
- Sourcify/Blockscout/Routescan for 0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5: verified, name CryptoCyte
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- A transfer of 0 to 0x…dead from WETH (code) reverts at the gate; from 0x0072819b (no code) it succeeds.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
