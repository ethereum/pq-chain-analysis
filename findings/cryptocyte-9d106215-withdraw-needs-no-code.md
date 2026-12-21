---
id: cryptocyte-9d106215-withdraw-needs-no-code
format: 2
title: Holders whose accounts take code cannot move CryptoCyte tokens
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once a holder's account takes code, which already locks its tokens; the admin can whitelist it
  after.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  name: CryptoCyte
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x9d106215616d7282a1f65ea615517ddf9ad9a3ed#code
  proxy_of: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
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
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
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
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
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
- id: proxy-impl
  storage: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  says: this proxy runs the CryptoCyte code with the gate
  for:
  - what
  - evidence-1
- id: supply
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: totalSupply()(uint256)
  is: 736873000000
  says: holders keep tokens behind the gate at the block
  for:
  - what
  - justification
- id: owner-not-admin
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9e4311e0d875707a3ce476633aee305f799e3cf0'
  is: false
  says: the proxy's initial owner no longer holds the admin role
  for:
  - notes
- id: admin-granted
  logs: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000a52dd3de0dd55035c13b1e0b4d85104b2fe0991a'
  from: 23356111
  to: 23356111
  count: 1
  says: DEFAULT_ADMIN_ROLE was granted to 0xa52dd3de at block 23,356,111
  for:
  - notes
- id: admin-holds
  call: '0x9d106215616d7282a1f65ea615517ddf9ad9a3ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa52dd3de0dd55035c13b1e0b4d85104b2fe0991a'
  is: true
  says: 0xa52dd3de holds DEFAULT_ADMIN_ROLE at the block
  for:
  - notes
  - justification
- id: admin-eoa
  code: '0xa52dd3de0dd55035c13b1e0b4d85104b2fe0991a'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: admin-live
  nonce: '0xa52dd3de0dd55035c13b1e0b4d85104b2fe0991a'
  min: 52
  says: the admin key has sent at least 52 transactions
  for:
  - notes
  - justification
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _update refuses any sender or recipient with code unless whitelisted, on every transfer, burn included, and no other path moves a holder's own tokens. addContractToWhitelist requires the address to already have code. The admin who can whitelist (0xa52dd3de) holds DEFAULT_ADMIN_ROLE and is a live key. Holders exist at the block. INFORMATIONAL PQ-26 fits, since it breaks only if a holder moves its account to code. The PQ-19 permit card is a different issue."
  claims: "944e9619db3103376d3ea8c3e89cb5ee093651822c50dc0f95f810dc1a65802c"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "98b03a06d708ccb89a3070b66233861800a12b71cec3932cd51390411c51970c"
related:
- cryptocyte-9d106215-signed-shortcut-lost
---

## What happens

This CryptoCyte token refuses a transfer from or to any account with code unless the admin role whitelisted it. Holders keep tokens here, so a holder whose account takes code, a delegation included, can no longer move them. No signature is checked, so neither amendment helps.

## Evidence

- [_update](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) refuses a sender with code that is not whitelisted; a transfer from an address with code reverts there, the same from one without code succeeds.

## Reviewer notes

### Mechanism

_update (CryptoCyte.sol lines 5850-5868) runs on every transfer: a sender with code must be in _contractWhitelist (line 5861), and so must a recipient with code (line 5866). _isContract is account.code.length > 0 (line 5876), so an EIP-7702 delegation counts too. addContractToWhitelist is DEFAULT_ADMIN_ROLE only and requires the address to already have code (lines 5807-5809). The gate reads the caller's code, not a signature, so a post-quantum signature does not open it. The initial owner 0x9e4311e0 does not hold DEFAULT_ADMIN_ROLE at the block; the current holder is not established. The initializer also grants UPGRADER_ROLE to the initial owner (line 5689), a second admin path. The permit shortcut is a separate card.

### Checks

- eth_getCode at block 26,438,999: 225 bytes
- EIP-1967 implementation slot at block 26,438,999: 0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,438,999: no answer
- the verified source of 0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5 can upgrade: _authorizeUpgrade in CryptoCyte does not always revert
- Sourcify/Blockscout/Routescan for 0x9d106215616d7282a1f65ea615517ddf9ad9a3ed: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5: verified, name CryptoCyte
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- A transfer of 0 to 0x…dead from WETH (code) reverts at the gate; from 0x0072819b (no code) it succeeds.
- DEFAULT_ADMIN_ROLE at this proxy: granted to 0xa52dd3de at block 23,356,111; 0xa52dd3de holds it at the block, has no code and has sent 52 transactions, so it can whitelist a migrated holder.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: checked and confirmed by parithosh:01a257b2-46d3 (#2867); the open question on the admin is answered by the checks above.
- 2026-12-18: rewritten for the amended EIP-8151.
