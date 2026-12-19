---
id: contract-245578a3-rotate-signer-before-migrating
format: 2
title: Wallet factory halts if its operator signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator key's account takes real code; the role admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x245578a375b1eac852538ed289a709098354bd18'
  code: bytecode
  code_url: https://etherscan.io/address/0x245578a375b1eac852538ed289a709098354bd18#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 141
impact: liveness
action: Grant the operator role to a new key in the role store before the current operator key's account takes real
  code.
evidence_level: bytecode
checks:
- id: tx-create
  tx: '0x5c3337cf33e80e7ef0e0bcd52b5622c948347d129b67f6c3bc77d19602af1254'
  to: '0x245578a375b1eac852538ed289a709098354bd18'
  ok: true
  says: a real createWallet call to the factory succeeded
  for:
  - evidence-1
  - what
- id: tx-sweep
  tx: '0x2ed61067516436bde0bcc5537b2466b4fbbf4766d47514cb380f3f890b163c04'
  to: '0x245578a375b1eac852538ed289a709098354bd18'
  ok: true
  says: a real signed transferNative sweep of a deposit wallet succeeded
  for:
  - what
- id: deny-create
  call: '0x245578a375b1eac852538ed289a709098354bd18'
  data: '0x0dc4c7940000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000d726576696577636865636b2d31000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041eb54f2f7cfab606094aec829d4db352562a0793be8dcd7dfd38a12a5a2dd45b479b70884270b157db81b59d1d9e308c86b1c30aa53bcc14d204951b05f30a5a81b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa35b150b000000000000000000000000826bd1a51fcb8a7d60c9fffa5d9995055853c4f90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000001757414c4c45545f464143544f52595f4f50455241544f52'
  says: createWallet with a signature that recovers another address reverts Unauthorized(recovered, "WALLET_FACTORY_OPERATOR")
  for:
  - evidence-1
  - justification
  - what
- id: deny-sweep
  call: '0x245578a375b1eac852538ed289a709098354bd18'
  data: '0x766ef503000000000000000000000000fc054e67a9e9fe9d99ddfd09f21c270ea71e00c40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000411b75bbb9055527e28b00cca2262c2a9806ebd46ad199ad87d85e79c879b6dead3fa9809d307ef4894a4503f93fda07dc83df386d435025fc0160446b3e8f64321c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa35b150b000000000000000000000000c1ab3854af9af9200dada4599976230462c8969b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000001757414c4c45545f464143544f52595f4f50455241544f52'
  says: transferNative with a signature that recovers another address reverts Unauthorized(recovered, "WALLET_FACTORY_OPERATOR")
  for:
  - what
- id: members-op
  call: '0x693aef0bbbc1060cd55c858485c8bd939fece281'
  fn: getRoleMembers(bytes32,uint256,uint256)(address[])
  args:
  - '0xee133473a313a32d7c26f57df77565582ee3801223b137ef026ae3a9138b9495'
  - 0
  - 20
  is:
  - '0x945639cd3ca6b237d7269ee209580d3ad9bc1f1a'
  says: the WALLET_FACTORY_OPERATOR role has one member, the key recovered in the real transactions
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: members-admin
  call: '0x693aef0bbbc1060cd55c858485c8bd939fece281'
  fn: getRoleMembers(bytes32,uint256,uint256)(address[])
  args:
  - '0x56908b85b56869d7c69cd020749874f238259af9646ca930287866cdd660b7d9'
  - 0
  - 20
  is:
  - '0x9c6ecffe9f126108b19ce7a26cbcede4916c6cd6'
  says: the role store's ROLE_ADMIN role has one member
  for:
  - action
  - evidence-2
  - what
- id: grant-ok
  call: '0x693aef0bbbc1060cd55c858485c8bd939fece281'
  data: '0xab2742dc000000000000000000000000000000000000000000000000000000000000deadee133473a313a32d7c26f57df77565582ee3801223b137ef026ae3a9138b9495'
  from: '0x9c6ecffe9f126108b19ce7a26cbcede4916c6cd6'
  is: 0x
  says: the role admin can grant WALLET_FACTORY_OPERATOR to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-denied
  call: '0x693aef0bbbc1060cd55c858485c8bd939fece281'
  data: '0xab2742dc000000000000000000000000000000000000000000000000000000000000deadee133473a313a32d7c26f57df77565582ee3801223b137ef026ae3a9138b9495'
  from: '0x98a8c50e449d40501a839e951960d33fe65178c3'
  reverts_with: '0xa35b150b00000000000000000000000098a8c50e449d40501a839e951960d33fe65178c3'
  says: anyone without ROLE_ADMIN is refused
  for:
  - what
- id: admin-nonce
  nonce: '0x9c6ecffe9f126108b19ce7a26cbcede4916c6cd6'
  min: 53
  says: the role admin is an account that has sent transactions
  for:
  - evidence-2
- id: op-nonce
  nonce: '0x945639cd3ca6b237d7269ee209580d3ad9bc1f1a'
  is: 0
  says: the operator key has never sent a transaction itself
  for:
  - notes
- id: op-code
  code: '0x945639cd3ca6b237d7269ee209580d3ad9bc1f1a'
  is: empty
  says: the operator key has no code at the block
  for:
  - notes
- id: relayer-norole
  call: '0x693aef0bbbc1060cd55c858485c8bd939fece281'
  fn: hasRole(address,bytes32)(bool)
  args:
  - '0x98a8c50e449d40501a839e951960d33fe65178c3'
  - '0xee133473a313a32d7c26f57df77565582ee3801223b137ef026ae3a9138b9495'
  is: false
  says: the sender of the signed transactions does not hold the operator role
  for:
  - notes
- id: store
  call: '0x245578a375b1eac852538ed289a709098354bd18'
  fn: roleStore()(address)
  is: '0x693aef0bbbc1060cd55c858485c8bd939fece281'
  says: the factory reads roles from this role store
  for:
  - notes
- id: notpaused
  call: '0x245578a375b1eac852538ed289a709098354bd18'
  fn: paused()(bool)
  is: false
  says: the factory is not paused at the block
  for:
  - notes
- id: no1271
  absent: true
  says: the factory's code never asks ERC-1271 isValidSignature(bytes32,bytes)
  selector: '0x245578a375b1eac852538ed289a709098354bd18'
  fn: isValidSignature(bytes32,bytes)
  for:
  - notes
- id: gaslimit
  replay: '0x2ed61067516436bde0bcc5537b2466b4fbbf4766d47514cb380f3f890b163c04'
  run: eip8151
  ok: false
  says: 'this sweep fails under EIP-8151 at its sender''s gas limit: a separate sender-gas-limit issue'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-245578a3-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WalletFactory (unverified): wallet creation and sweeps need the operator-role key''s ECDSA signature;
    the live role admin can grant the role to a new key, so the row moves to rotate-signer-before-migrating, INFORMATIONAL
    PQ-17, candidate on bytecode. Refuter agreed; check accepted. The gas failure is the separate sender-gas-limits
    card of this address.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signatures recovering another key revert Unauthorized (deny-create, deny-sweep); the operator role has one member with no code; the live role admin can grant the role (grant-ok); no ERC-1271 selector"
  claims: "040f10428dc9557e0d0e04a74ea5a45ec8a5ac0f73ff9d0e190b28b788658952"
related: []
---

## What happens

This factory creates deposit wallets and sweeps ETH out of them on a signature from the key holding its operator role. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The role store's admin can grant the role to another key.

## Evidence

- [A real wallet creation](https://etherscan.io/tx/0x5c3337cf33e80e7ef0e0bcd52b5622c948347d129b67f6c3bc77d19602af1254) recovers the operator key; a signature by another key reverts as unauthorized.
- [The role store](https://etherscan.io/address/0x693aef0bbbc1060cd55c858485c8bd939fece281) lists one operator key and one role admin, an account in use that can grant the role.

## Reviewer notes

### Mechanism

Unverified code (judged from bytecode and a decompiler's reading). createWallet(string salt, uint256 deadline, bytes sig) (0x0dc4c794) and transferNative(address wallet, uint256 amount, uint256 deadline, bytes sig) (0x766ef503) build an EIP-712 digest, recover the signer with ecrecover (the call forwards all gas), and call roleStore().hasRole(recovered, keccak256(abi.encode("WALLET_FACTORY_OPERATOR"))) on the external role store 0x693aef0b...; a miss reverts Unauthorized(recovered, "WALLET_FACTORY_OPERATOR"), as eth_calls with a foreign signature show for both functions. The token variant transfer(...) (0x127217d6) jumps to the same role routine. At the block the role has one member, 0x945639cd..., the address the dossier's 105 window recoveries return; it has nonce 0 (a signing key, never a sender). The role store's ROLE_ADMIN has one member, 0x9c6ecffe..., an EIP-7702-delegated account with nonce 53; an eth_call of grantRole(newKey, WALLET_FACTORY_OPERATOR) from it succeeds, from anyone else it reverts Unauthorized(..., "ROLE_ADMIN"). The factory itself is not upgradeable and holds no ETH; it is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Direct path: the operator role is checked only against the recovered signer, never msg.sender; the relayer that sends the transactions (0x98a8c50e...) does not hold the role. Admin functions (pause, fees, rescueFunds) need WALLET_FACTORY_ADMIN and do not create wallets or sweep them, so the shortcut is not a signed alternative to a direct call (not PQ-19).
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: Fixed gas: the ecrecover staticcall forwards GAS; the scanner found no gas constant.
- Ruled out: Breaks by itself: the replay of sweep tx 0x2ed61067... fails under EIP-8151 alone with out-of-gas at the sender's own limit (107,039 gas, today 98,647 used). That is a separate sender-gas-limit issue for this address and should get its own card; no more-gas run is in the dossier, so it is not folded in here.
- Ruled out: Key state: the operator key is an EOA with no code and nonce 0 at the block; presumed live since it signed 105 recoveries in the two weeks before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
