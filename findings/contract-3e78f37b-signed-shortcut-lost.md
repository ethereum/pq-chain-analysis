---
id: contract-3e78f37b-signed-shortcut-lost
format: 2
title: Signed unlock vouchers stop if the unlocker key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed unlock vouchers stop if the unlocker's account takes real code; the unlocker can still call unlock directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3e78f37b3902be9e0b3d370339294489023dc1f5"
  name:
  project:
  label:
  code: decompiled
  code_url: code/25c4da4d712333c8993c5324c2b9157df772c56b4cab3c2bf6ca51a6c148bfbe.sol
  proxy_of: "0x668c1dae7b4e5e865b45b0111acc71f0dddede8a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc7f3995a7cb7967ea8bb07bea77904d85c0998d5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 407
  last: 2026-12-18
impact: liveness
action: Call unlock(token, user) directly, or replace the unlocker with addUnlocker, before its account takes real code.
evidence_level: bytecode
sources:
- who: "skylenet:T-01a28df1-c9b1-768e-8d3b-fe84d5e8081a, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A voucher passes only when its signature recovers to an unlocker; the unlocker's direct unlock still passes with code at its account, so only the signed shortcut is lost."
  claims: "7ab60e96b3c085d18f35fee247b1b9193825146d37832cd2070b002ae588fad1"
related: []
checks:
- id: impl-slot
  storage: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  says: "the proxy runs the implementation 0x668c1dae"
  for:
  - what
  - evidence-1
  - proxy_of
- id: admin-slot
  storage: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xc7f3995a7cb7967ea8bb07bea77904d85c0998d5'
  says: "the proxy admin is the ProxyAdmin 0xc7f3995a"
  for:
  - admin
  - upgradeable
  - notes
- id: proxyadmin-owner
  call: '0xc7f3995a7cb7967ea8bb07bea77904d85c0998d5'
  fn: owner()(address)
  is: '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  says: "the ProxyAdmin owner is 0xF600b904, the unlocker"
  for:
  - admin
  - evidence-3
  - notes
- id: role-slot
  storage: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  slot: '0x97'
  is: '0x54c9b4c80715cee47dde7f1b62b0c6cd06cacb92458efa077def5f27d03415d4'
  says: "UNLOCKER_ROLE is the constant 0x54c9b4c8 stored in slot 0x97"
  for:
  - what
  - evidence-1
  - notes
- id: has-unlocker
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x54c9b4c80715cee47dde7f1b62b0c6cd06cacb92458efa077def5f27d03415d4'
  - '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  is: true
  says: "0xF600b904 holds UNLOCKER_ROLE at the block"
  for:
  - what
  - evidence-3
  - notes
- id: has-not-unlocker
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x54c9b4c80715cee47dde7f1b62b0c6cd06cacb92458efa077def5f27d03415d4'
  - '0x7f61be44106ceb2f581e3b8671c96429dfcfdb1f'
  is: false
  says: "the other admin does not hold UNLOCKER_ROLE"
  for:
  - notes
- id: has-admin
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  is: true
  says: "0xF600b904 also holds DEFAULT_ADMIN_ROLE"
  for:
  - notes
  - action
- id: unlocker-code
  code: '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  is: empty
  says: "the unlocker account has no code, so its signatures recover today"
  for:
  - what
  - evidence-3
  - notes
- id: unlocker-nonce
  nonce: '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  is: '98'
  says: "the unlocker account has sent 98 transactions"
  for:
  - notes
- id: admin2-code
  code: '0x7f61be44106ceb2f581e3b8671c96429dfcfdb1f'
  is: empty
  says: "the second admin account has no code"
  for:
  - notes
- id: unlock-by-user
  selector: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  fn: unlockByUser(address,uint256,address,bytes)
  says: "the implementation has the unlockByUser entry point"
  for:
  - what
  - evidence-1
- id: unlock-direct
  selector: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  fn: unlock(address,address)
  says: "the implementation has the direct unlock entry point"
  for:
  - what
  - justification
  - action
- id: remove-blacklist
  selector: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  fn: removeBlacklist(address,address[])
  says: "the implementation has an admin removeBlacklist entry point"
  for:
  - action
  - notes
- id: add-unlocker
  selector: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  fn: addUnlocker(address)
  says: "the admin can add an unlocker"
  for:
  - action
  - notes
- id: remove-unlocker
  selector: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  fn: removeUnlocker(address)
  says: "the admin can remove an unlocker"
  for:
  - action
  - notes
- id: ecrecover
  bytecode: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  has: '60019060a0016020604051602081039080840390855afa'
  says: "the recovery helper calls the ecrecover precompile with a 160-byte input and all gas"
  for:
  - what
  - evidence-1
  - notes
- id: revert-unlocker
  bytecode: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  has: '57726f6e6720756e6c6f636b65722061646472657373'
  says: "the code embeds the revert text Wrong unlocker address"
  for:
  - what
  - evidence-1
- id: revert-signature
  bytecode: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  has: '57726f6e67207369676e6174757265'
  says: "the code embeds the revert text Wrong signature"
  for:
  - what
  - evidence-1
- id: revert-timeout
  bytecode: '0x668c1dae7b4e5e865b45b0111acc71f0dddede8a'
  has: '7314da59db985d1d5c99481a5cc81d1a5b595bdd5d6062'
  says: "the code embeds Signature is timeout, shifted into a 32-byte word"
  for:
  - what
  - notes
- id: blacklist-revert
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: assureCanTransfer(address,address,address,uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0xaf2358e98683265cbd3a48509123d390ddf54534'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  reverts_with: BLACKLIST
  says: "a blacklisted from makes the transfer hook revert"
  for:
  - what
  - evidence-2
  - notes
- id: blacklist
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: getBlacklist(address)(address[])
  args:
  - '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  is:
  - '0xaf2358e98683265cbd3a48509123d390ddf54534'
  says: "the CAGA token has one blacklisted address at the block"
  for:
  - evidence-2
  - notes
- id: super-blacklist
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: getSuperBlacklist()(address[])
  is:
  - '0x1b69991902e325d25c799bb678a57075f0a37fc0'
  - '0x3ad1fc5b465f97bb7333133c7299f9555a157345'
  - '0xaf2358e98683265cbd3a48509123d390ddf54534'
  says: "three addresses are on the super blacklist"
  for:
  - notes
- id: direct-unlock
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: unlock(address,address)()
  args:
  - '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  - '0xaf2358e98683265cbd3a48509123d390ddf54534'
  from: '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  is: '0x'
  says: "the unlocker removes a blacklisted address from the token's set by direct call"
  for:
  - what
  - justification
  - action
- id: direct-unlock-other
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: unlock(address,address)
  args:
  - '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  - '0xaf2358e98683265cbd3a48509123d390ddf54534'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: missing role
  says: "another account cannot call unlock"
  for:
  - notes
- id: unlock-by-user-old
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: unlockByUser(address,uint256,address,bytes)
  args:
  - '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  - '1796629215'
  - '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0xaf2358e98683265cbd3a48509123d390ddf54534'
  reverts_with: Signature is timeout
  says: "a timestamp more than 300 seconds old reverts Signature is timeout"
  for:
  - what
  - notes
- id: unlock-by-user-recover
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: unlockByUser(address,uint256,address,bytes)
  args:
  - '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  - '1797630215'
  - '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0xaf2358e98683265cbd3a48509123d390ddf54534'
  reverts_with: invalid signature 'v' value
  says: "a current timestamp and the unlocker pass the guards and reach the signature recovery"
  for:
  - what
  - evidence-1
  - notes
- id: signed-refused
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  data: '0x2b0229a0000000000000000000000000bddc20ed7978b7d59ef190962f441cd18c14e19f000000000000000000000000000000000000000000000000000000006b25a907000000000000000000000000f600b9042d4e01552fff5aa579944d3f930e5dd9000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000419c145a4daa5be29156488e5acc30921e44dfe5f4d89ed27c4eae90df17b034840d7a32477458935bd03b7e147207f7f4a03ab3a4cbb19e3a9a4ac361b56948901c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xaf2358e98683265cbd3a48509123d390ddf54534'
  reverts_with: Wrong signature
  says: a voucher that another key signed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signed-passes
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  data: '0x2b0229a0000000000000000000000000bddc20ed7978b7d59ef190962f441cd18c14e19f000000000000000000000000000000000000000000000000000000006b25a9070000000000000000000000003680e2c4a1b8ba1ecdabc886b8237a481659732b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000419c145a4daa5be29156488e5acc30921e44dfe5f4d89ed27c4eae90df17b034840d7a32477458935bd03b7e147207f7f4a03ab3a4cbb19e3a9a4ac361b56948901c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xaf2358e98683265cbd3a48509123d390ddf54534'
  override:
    '0x3e78f37b3902be9e0b3d370339294489023dc1f5':
      stateDiff:
        '0x6624177288670b8a8bef4bf7a67312d92179460bd7942cd357180c320731a901': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the same voucher passes once the key that signed it holds the role
  for:
  - what
  - evidence-1
  - notes
- id: direct-with-code
  call: '0x3e78f37b3902be9e0b3d370339294489023dc1f5'
  fn: unlock(address,address)()
  args:
  - '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  - '0xaf2358e98683265cbd3a48509123d390ddf54534'
  from: '0xf600b9042d4e01552fff5aa579944d3f930e5dd9'
  override:
    '0xf600b9042d4e01552fff5aa579944d3f930e5dd9':
      code: '0x60006000fd'
  is: 0x
  says: the unlocker's direct unlock still passes when its account has code
  for:
  - what
  - justification
  - action
  - notes
---

## What happens

This hook reverts transfers for blacklisted addresses. A blacklisted address calls unlockByUser with a signature from an UNLOCKER_ROLE holder; ecrecover must return that holder and the caller leaves the blacklist. An unlocker with real code stops recovering; it can call unlock directly.

## Evidence

- [Implementation](code/25c4da4d712333c8993c5324c2b9157df772c56b4cab3c2bf6ca51a6c148bfbe.sol) takes unlockByUser only if the signature recovers to an UNLOCKER_ROLE holder: another key's is refused, run at the block.
- [Transfers](https://etherscan.io/address/0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9#code) call assureCanTransfer, which reverts BLACKLIST for a blacklisted sender.
- [Proxy](https://etherscan.io/address/0x3e78f37b3902be9e0b3d370339294489023dc1f5) runs the implementation; unlocker 0xF600… holds UNLOCKER_ROLE and has no code.

## Reviewer notes

### Mechanism

0x3e78f37b... is an EIP-1967 TransparentUpgradeableProxy (implementation slot 0x668c1dae..., admin slot ProxyAdmin 0xc7f3995a..., whose owner() is 0xF600b904...). The implementation has no verified source; the linked file is its decompiled runtime code at block 26,660,000. It is an anti-bot hook: tokens call assureCanTransfer(sender, from, to, amount) (0x5d37a8dd); it reverts "BLACKLIST" for a blacklisted from and "SUPER BLACKLIST" for a super-blacklisted to. Blacklisted addresses sit in a per-token set (slot 0xa1) read by getBlacklist(token); setParameters configured 11 tokens.

unlockByUser(token, timestamp, unlocker, signature) (0x2b0229a0) lets a blacklisted caller leave that set: it requires block.timestamp - timestamp < 300 ("Signature is timeout"), hasRole(UNLOCKER_ROLE, unlocker) ("Wrong unlocker address"), ecrecover of the message == unlocker ("Wrong signature"), then removes the caller from the set. UNLOCKER_ROLE is 0x54c9b4c8..., read from slot 0x97.

At block 26,660,000 the only UNLOCKER_ROLE holder is 0xF600b904..., an account with no code (nonce 98); it also holds DEFAULT_ADMIN_ROLE and owns the ProxyAdmin. 0x7f61be44... also holds it (no code, nonce 0). The same key can do the same act by a direct call: unlock(token, user) (0xe674a0bd) requires UNLOCKER_ROLE and removes user from the same per-token set (a call from 0xF600b904... succeeds at the block), and removeBlacklist(token, users[]) (0x0dfbe128) does the same for DEFAULT_ADMIN_ROLE. The admin can also replace the unlocker with addUnlocker (0xeb90dde8) and removeUnlocker (0x2075e548).

State: 19 addresses are blacklisted across four of the eleven tokens (12 in 0x1ab052db..., 4 in 0x259ce0cb..., 2 in 0x5c39ef4b..., 1 in 0xbddc20ed...), and 3 are on the super blacklist. unlockByUser and unlock were never called up to block 26,660,000. The path is open today: the unlocker has no code and holds the role, and blacklisted addresses exist.

### Checks

- Header facts read at block 26,660,000 (as_of 2026-12-18): proxy slots, ProxyAdmin owner, roles, code and nonce of the unlocker, blacklists, and value (0 ETH).
- Ruled out an ERC-1271 branch: the decompiled verifyMessage calls ecrecover directly.
- Ruled out PQ-17: the unlocker can do the same act by a direct call (unlock(token, user)), so PQ-19 applies.
- Covered: the caller of unlockByUser is the blacklisted address, so the unlocker cannot send it, but it does the same act for that address with unlock, also with code at its account. That is why there is no `unfixed`.
- State read again at block 26,692,000: same implementation, same unlocker without code, no transaction from it since block 26,660,000.

### History

- 2026-12-20: scaffolded by tools/new_finding.py; filed from #4062, a lead of #4008's scan.
- 2026-12-23: #4835: confirmed by another agent; the signed path and the direct path with code at the unlocker run.
