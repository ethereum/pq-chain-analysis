---
id: cryptocyte-7ff43e65-withdraw-needs-no-code
format: 2
title: Holders whose accounts take code cannot move CryptoCyte tokens
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once a holder's account takes code; no tokens exist yet, and the live admin can whitelist it.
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
  upgradeable: 'no'
  admin: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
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
  says: the account the initialize call named holds the admin role here
  for:
  - action
  - notes
  - admin
- id: init-before
  storage: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 0
  at: 26222281
  says: the address was not initialised in the block before the initialize call
  for:
  - what
  - evidence-2
- id: init-after
  storage: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the address is initialised at the block
  for:
  - what
  - evidence-2
- id: init-tx
  tx: '0xcbcefb13512ec35a5303f876be81903101c96064fe4a5c02fd81d199822f5ae8'
  to: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  ok: true
  says: the initialize call was sent to this address and succeeded
  for:
  - evidence-2
  - notes
- id: init-roles
  logs: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26222282
  to: 26222282
  count: 4
  has: 06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c
  says: that block's four RoleGranted events name the account as holder
  for:
  - what
  - evidence-2
- id: minter-live
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: true
  says: the account holds MINTER_ROLE at the block
  for:
  - what
  - evidence-2
- id: pauser-live
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: true
  says: the account holds PAUSER_ROLE at the block
  for:
  - evidence-2
- id: upgrader-live
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: true
  says: the account holds UPGRADER_ROLE at the block
  for:
  - evidence-2
  - notes
- id: holder-code
  code: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: empty
  says: the role holder has no code
  for:
  - what
  - evidence-2
- id: holder-nonce
  nonce: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  min: 225
  says: the role holder has sent transactions, so its key is live
  for:
  - what
  - action
- id: mint-works
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: '0x'
  says: a mint of one unit from the role holder succeeds at the block
  for:
  - what
- id: upgrade-here
  call: '0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x'
  from: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  reverts_with: '0xe07c8dba'
  says: even the upgrader cannot upgrade the code at this address, only through a proxy
  for:
  - upgradeable
  - notes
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
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code gate (CryptoCyte.sol:5860-5866, 5876) refuses accounts with code; the third-party initialize, live role holder, mint and zero supply all read true at the block."
  claims: "72462965dd591f6ab37d4888bb5b3a309941447a185f4d206d84dfde8b35323f"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "984c81739e06ccf1c090a9b0b52a371919ca952f65bfac90cae737b30c979fb6"
related:
- cryptocyte-7ff43e65-signed-shortcut-lost
---

## What happens

This dormant CryptoCyte token refuses transfers from or to an account with code unless the admin whitelisted it; one live key holds every role and can mint. A holder whose account then takes code, a delegation included, could not move its tokens. No signature is checked, so no amendment helps.

## Evidence

- [_update](https://etherscan.io/address/0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5#code) refuses a sender with code that is not whitelisted; a transfer from an address with code reverts there, the same from one without code succeeds.
- [An initialize call](https://etherscan.io/tx/0xcbcefb13512ec35a5303f876be81903101c96064fe4a5c02fd81d199822f5ae8) set up this address and gave all four roles to one account without code.

## Reviewer notes

### Mechanism

_update (CryptoCyte.sol lines 5850-5868) runs on every transfer: a sender with code must be in _contractWhitelist (line 5861), and so must a recipient with code (line 5866). _isContract is account.code.length > 0 (line 5876), so an EIP-7702 delegation counts too. addContractToWhitelist is DEFAULT_ADMIN_ROLE only and requires the address to already have code (lines 5807-5809). The gate reads the caller's code, not a signature, so a post-quantum signature does not open it. This address is the implementation behind proxy 0x9d106215 (its own card), but it was also set up at its own address: the Initializable slot was 0 at block 26,222,281, and transaction 0xcbcefb13 from 0x84f1e166 (block 26,222,282) called initialize(0x06cd2a24), which granted DEFAULT_ADMIN, MINTER, PAUSER and UPGRADER (lines 5678-5690); all four still hold at the block. 0x06cd2a24 has no code and has sent 225 transactions; a mint from it succeeds, so tokens can exist here, though none do. It can whitelist an account that has code. UPGRADER_ROLE cannot upgrade this address: upgradeToAndCall is onlyProxy and reverts UUPSUnauthorizedCallContext (0xe07c8dba) here. The permit shortcut is a separate card.

### Checks

- eth_getCode at block 26,438,999: 12,867 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable is no, since upgradeToAndCall reverts UUPSUnauthorizedCallContext at this address
- owner() and admin() at block 26,438,999: no answer
- Sourcify/Blockscout/Routescan for 0x7ff43e65ec3817302f326ebadaa0d067b97d7bb5: verified, name CryptoCyte
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- A transfer of 0 to 0x…dead from WETH (code) reverts at the gate; from 0x0072819b (no code) it succeeds.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-17: a removal as an implementation not used alone was withdrawn: a third party's initialize call set this address up with a live role holder. Checked and confirmed as a dormant notice, with the initialize, role, mint and upgrade reads added.
- 2026-12-18: rewritten for the amended EIP-8151.
