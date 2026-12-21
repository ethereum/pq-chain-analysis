---
id: pendleswellrswethstakingsy-4f3a7a07-signed-shortcut-lost
format: 2
title: SY-sw2Rsweth holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  name: PendleSwellRswETHStakingSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x4f3a7a07a968b67f1f9692b70242f10e665d38ad#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 75
impact: liveness
action: Tell SY-sw2Rsweth holders whose accounts will take real code to set allowances with approve; permit stops
  working for them.
evidence_level: source
checks:
- id: code-own
  code: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  is: contract
  bytes: 14102
  says: this address runs its own 14,102-byte code
  for:
  - notes
- id: impl-slot
  storage: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: permit-recover
  source: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  file: PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-compare
  source: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  file: PendleERC20Permit.sol
  lines:
  - 45
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  file: PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance of the holder named in the call
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  file: PendleERC20.sol
  line: 129
  has: function approve(address spender, uint256 amount)
  says: approve takes a spender and an amount, and no signature
  for:
  - evidence-2
- id: approve-direct
  source: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  file: PendleERC20.sol
  lines:
  - 129
  - 133
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001be56082e8b1ad989f0652eaa33c9aebd46ede6cd5de1bb6b1de4d34cee8a4f5804ceb87ffb4a3968f57bb70f273ec18666139905e5681d515a171924cb842b760'
  is: 0x
  says: a permit signed by the 7702-delegated key 0x7E5F...5Bdf is accepted in a call at the block
  for:
  - evidence-1
  - what
- id: signer-delegated
  code: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: delegation
  says: the key whose permit is accepted holds an EIP-7702 delegation at the block
  for:
  - what
- id: permit-other
  call: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c672ca67789f194ef4f0c3f27126dbdf09c06862ed13113eb216f1918e4767200310a690e954175a4558d11e192871fe045233fef7034cca961db82c42232c250'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit signed by another key is refused
  for:
  - evidence-1
  - what
- id: approve-from-code
  call: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2B5AD5c4795c026514f8317c7a215E218DcCD6cF'
  - 1
  from: '0x000035ed69b335f67e95566dde258ea12c6f0000'
  is: true
  says: an account with real code sets its own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: caller-code
  code: '0x000035ed69b335f67e95566dde258ea12c6f0000'
  is: contract
  says: the caller of that approve has real code
  for:
  - notes
- id: no-1271
  selector: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  fn: totalSupply()(uint256)
  is: '1929614061239553687'
  says: 1.9296 SY-sw2Rsweth exist at the block
  for:
  - whose
- id: holder
  call: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeea6f790f18563e91b18df00b89d9f79b2e6761f'
  is: '6249781543615704'
  says: an account without code holds shares at the block
  for:
  - whose
- id: holder-code
  code: '0xeea6f790f18563e91b18df00b89d9f79b2e6761f'
  is: empty
  says: that holder has no code
  for:
  - whose
- id: owner-balance
  call: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  is: '0'
  says: the owner holds none of the supply
  for:
  - whose
- id: backing
  call: '0x38d43a6cb8da0e855a42fb6b0733a0498531d774'
  fn: stakedBalances(address,address)(uint256)
  args:
  - '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  - '0xFAe103DC9cf190eD75350761e95403b7b8aFa6c0'
  is: '1929614061239553687'
  says: Swell's staking contract credits the SY with the rswETH that backs the shares
  for:
  - whose
- id: paused
  call: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: pause-scope
  source: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  file: SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates token transfers only
  for:
  - notes
- id: tx-permit
  tx: '0x9b08143c7e9dcd139e2dc8961a092637d5d41f0e8a4a28b76efb2c0e1c36cb2a'
  to: '0x000035ed69b335f67e95566dde258ea12c6f0000'
  ok: true
  says: the transaction that carried the permit succeeded
  for:
  - evidence-3
- id: approval-log
  logs: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 20384279
  to: 20384279
  topics:
  - '0x0000000000000000000000005cec7797e752bf1ab6939cab6cc21f76b179da1a'
  count: 1
  has: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  says: the permit set a maximum allowance from its signer
  for:
  - evidence-3
- id: transfer-log
  logs: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 20384279
  to: 20384279
  topics:
  - '0x0000000000000000000000005cec7797e752bf1ab6939cab6cc21f76b179da1a'
  count: 3
  says: shares then left the signer's account in three transfers in that block
  for:
  - evidence-3
- id: ecrecover-gas
  source: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  file: ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin, which forwards all remaining gas
  for:
  - notes
- id: team
  source: '0x4f3a7a07a968b67f1f9692b70242f10e665d38ad'
  file: PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f3a7a07, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY for Swell rswETH staking: permit checks the signer with ECDSA only (PendleERC20Permit lines
    49-50), with no ERC-1271 path, guarded by deadline and nonce; the pause stops transfers, not approvals; approve
    still works directly. Confirmed INFORMATIONAL PQ-19, live. whose users: supply equals Swell''s stakedBalances
    for the SY; the owner holds no shares. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and requires signer == owner (PendleERC20Permit.sol:49-52), approve sets the caller's allowance (PendleERC20.sol:129-133); live at the block, pause gates transfers only"
  claims: "c58e849bcb57dbc83a7e150084405815632f3186721b61c4e870232a5cf575b7"
related: []
---

## What happens

A holder sets an allowance with approve, or with a permit anyone can submit; permit is live. A permit recovers the signer with ECDSA and requires it to equal the owner named in the call. A holder whose account takes real code loses permit but can still approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4f3a7a07a968b67f1f9692b70242f10e665d38ad#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x4f3a7a07a968b67f1f9692b70242f10e665d38ad#code) sets the caller's own allowance directly, with no signature.
- [A real transaction](https://etherscan.io/tx/0x9b08143c7e9dcd139e2dc8961a092637d5d41f0e8a4a28b76efb2c0e1c36cb2a) used permit for this token and then moved the signer's shares by transferFrom.

## Reviewer notes

### Mechanism

PendleSwellRswETHStakingSY is Pendle's SY wrapper for Swell's rswETH (SY-sw2Rsweth); deposits are staked in Swell's simple staking contract 0x38D4...d774 in the SY's name. permit (PendleERC20Permit.sol 34-53) checks the deadline, hashes the EIP-712 permit with the owner's next nonce (line 45), recovers the signer with ECDSA.recover (line 49; ecrecover builtin, ECDSA.sol 139), reverts unless it equals the owner argument (line 50) and sets that owner's allowance (line 52). No ERC-1271 branch exists. approve (PendleERC20.sol 129-133) sets the caller's own allowance with no signature. Guards on permit: the deadline and the per-owner nonce, both per call; the owner's pause (SYBase.sol 162-170) gates only token transfers through _beforeTokenTransfer, and _approve (PendleERC20.sol 257-263) does not call it, so permit stays open whatever the pause; paused() is false at the block anyway. The recovered address is each call's owner argument, not a stored key. Owner 0x2aD6...f31e can pause, unpause and transfer ownership only. At block 26,438,999 the address runs its own code (EIP-1967 slots zero), 1.9296 SY-sw2Rsweth exist and Swell's staking contract credits the SY with the same rswETH amount; a permit signed by the 7702-delegated key 0x7E5F...5Bdf succeeds in a call, and the same message signed by another key reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none, and the runtime code holds neither isValidSignature selector.
- Ruled out: a fixed gas amount on the recovery: ECDSA.sol line 139 calls the ecrecover builtin, which forwards all remaining gas, so nothing fails with nobody migrating.
- Ruled out: implementation code unused on its own: the address is not a proxy (EIP-1967 slots zero), 1.93 shares exist at the block and real transactions used its permit.
- Ruled out: a closed or dormant signed path: permit is accepted in a call at the block; pause gates transfers only, not _approve.
- Ruled out: a second signed path or a stored key to rotate: permit is the only recovery, and it compares with the owner argument of each call.
- Ruled out: the direct twin missing: approve succeeds from an account with real code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
