---
id: pendleagethsy-b1b9150f-signed-shortcut-lost
format: 2
title: SY-agETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1b9150f2085f6a553b547099977181ca802752a'
  name: PendleAgETHSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xb1b9150f2085f6a553b547099977181ca802752a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 223
impact: liveness
action: Tell SY-agETH holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: code-own
  code: '0xb1b9150f2085f6a553b547099977181ca802752a'
  is: contract
  bytes: 14734
  says: this address runs its own 14,734-byte code, not a proxy
  for:
  - notes
- id: permit-recover
  source: '0xb1b9150f2085f6a553b547099977181ca802752a'
  file: PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-compare
  source: '0xb1b9150f2085f6a553b547099977181ca802752a'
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
  source: '0xb1b9150f2085f6a553b547099977181ca802752a'
  file: PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance of the holder named in the call
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0xb1b9150f2085f6a553b547099977181ca802752a'
  file: PendleERC20.sol
  line: 129
  has: function approve(address spender, uint256 amount)
  says: approve takes a spender and an amount, and no signature
  for:
  - evidence-2
- id: approve-direct
  source: '0xb1b9150f2085f6a553b547099977181ca802752a'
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
  call: '0xb1b9150f2085f6a553b547099977181ca802752a'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c271700e1e5f07abf93913d304567dda122d98491fe9167282e3ef48ae94edd7c6c43e73080e84435392f791fa3a7a48acdb39da1602a2e4e68f54b637de7370a'
  is: 0x
  says: a permit signed by a 7702-delegated key is accepted in a call at the block
  for:
  - evidence-1
  - what
- id: permit-other
  call: '0xb1b9150f2085f6a553b547099977181ca802752a'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b98597e59a4cb749d684837c5b751bb3797908968e8734083870c1e4f37a9c70428d4cbf436d2c241619a8219e96d7a24b129d9a79e1ee44683e4f662e0e5bc8a'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit signed by another key is refused
  for:
  - evidence-1
  - what
- id: approve-from-code
  call: '0xb1b9150f2085f6a553b547099977181ca802752a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2B5AD5c4795c026514f8317c7a215E218DcCD6cF'
  - 1
  from: '0x000026b7c7cf73d01b42bf21d99b14d09abe0000'
  is: true
  says: an account with code sets its own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xb1b9150f2085f6a553b547099977181ca802752a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xb1b9150f2085f6a553b547099977181ca802752a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0xb1b9150f2085f6a553b547099977181ca802752a'
  fn: totalSupply()(uint256)
  is: '54150132793472250547'
  says: 54.15 SY-agETH exist at the block
  for:
  - whose
- id: holder
  call: '0xb1b9150f2085f6a553b547099977181ca802752a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b022b3dff934b9ff5a82ed949970b129ec555fc'
  is: '354286125850866'
  says: an account without code holds shares at the block
  for:
  - whose
- id: owner-balance
  call: '0xb1b9150f2085f6a553b547099977181ca802752a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  is: '0'
  says: the owner holds none of the supply
  for:
  - whose
- id: backing
  call: '0xe1b4d34e8754600962cd944b535180bd758e6c2e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb1b9150f2085f6a553b547099977181ca802752a'
  is: '54150132793472250547'
  says: the contract holds the agETH that backs the shares
  for:
  - whose
- id: tx-permit
  tx: '0x0d2c3c0829a2b8c1463dc9484b24b8624f6b6b90e5002f2ea1be18b37f922699'
  to: '0x000026b7c7cf73d01b42bf21d99b14d09abe0000'
  ok: true
  says: the transaction that carried the permit succeeded
  for:
  - evidence-3
- id: approval-log
  logs: '0xb1b9150f2085f6a553b547099977181ca802752a'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 21000240
  to: 21000240
  topics:
  - '0x000000000000000000000000aaa95945283c91e465a955783769273d30bd464a'
  count: 1
  has: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  says: the permit set a maximum allowance from its signer
  for:
  - evidence-3
- id: ecrecover-gas
  source: '0xb1b9150f2085f6a553b547099977181ca802752a'
  file: ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin, which forwards all remaining gas
  for:
  - notes
- id: team
  source: '0xb1b9150f2085f6a553b547099977181ca802752a'
  file: PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
- id: impl-slot
  storage: '0xb1b9150f2085f6a553b547099977181ca802752a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: admin-slot
  storage: '0xb1b9150f2085f6a553b547099977181ca802752a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty too
  for:
  - notes
- id: paused
  call: '0xb1b9150f2085f6a553b547099977181ca802752a'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: holder-code
  code: '0x2b022b3dff934b9ff5a82ed949970b129ec555fc'
  is: empty
  says: the account that holds shares has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b1b9150f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: permit-live (check): the signer 0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf holds 23 bytes of
    code, an EIP-7702 delegation (0xef01008a67b5020ee254ef48e3b6a04927f39baf7e408a), at block 26,438,999, so ''a
    key with no code'' is false; the check shows a delegated key, and its says should say so (or the author should
    sign with a code-free key).; what-3: ''an EIP-7702 delegation keeps working'' is backed by none of its four
    checks; the permit-live call, relabelled, is that check and should be listed under  (the card was edited after
    this answer)'
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: PendleAgETHSY''s permit (PendleERC20Permit.sol 49-52) recovers the signer with
    ECDSA and requires it to equal the owner named in the call, beside approve (PendleERC20.sol 129-133), which
    sets the same allowance directly. The permit is live at the block: a permit signed by 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf,
    an EIP-7702-delegated key (23 bytes of delegation code), is accepted in a call; the same message signed by another
    key reverts. A real transaction 0x0d2c...2699 carried a permit that set a maximum allowance (Approval log at
    block 21,000,240) and moved the signer''s shares. Neither ERC-1271 selector is in the code, approve called from
    a contract returns true, and no function replaces the recovered key: it is the owner argument of each call,
    not a stored key. The address is not a proxy and is not upgradeable, and it is in use. The refuter disagreed
    on two points and I resolved both: permit-live''s says now names the signer as 7702-delegated (it had said a
    key with no code, which was false), and that check is now listed under the sentence that says an EIP-7702 delegation
    keeps working. The project is named from the verified source line naming Pendle''s ERC20 implementation.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit recovers the signer with ECDSA.recover and reverts unless it equals the owner argument (PendleERC20Permit.sol 49-50), approve sets the caller's own allowance (PendleERC20.sol 129-133), a permit signed by the 7702-delegated key 0x7E5F4552 is accepted at the block while another key's reverts, and a real transaction carried a permit and moved the signer's shares."
  claims: "e4b6b7d66fa7571d49aa6c4f0f46db5e4b4761f2734f354fe632492ca0b4fce8"
related: []
---

## What happens

The holder sets an allowance by calling approve, or by signing a permit anyone can submit. A permit recovers the signer with ECDSA and requires it to equal the owner named in the call. A holder whose account takes real code loses permit but can still approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb1b9150f2085f6a553b547099977181ca802752a#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xb1b9150f2085f6a553b547099977181ca802752a#code) sets the caller's own allowance directly, with no signature.
- [A real transaction](https://etherscan.io/tx/0x0d2c3c0829a2b8c1463dc9484b24b8624f6b6b90e5002f2ea1be18b37f922699) used permit for this token and then moved the signer's shares by transferFrom.

## Reviewer notes

### Mechanism

PendleAgETHSY is Pendle's ERC-20 for Kelp's agETH (SY Kelp Gain, SY-agETH); its permit comes from PendleERC20Permit. permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 permit with the owner's next nonce (line 45), recovers the signer with ECDSA.recover (line 49), reverts unless the signer equals the owner argument (line 50), and sets that owner's allowance (line 52). ECDSA.recover calls the ecrecover builtin (ECDSA.sol line 139) and reverts on a zero result (line 140); no ERC-1271 branch exists. approve (PendleERC20.sol, lines 129-133) sets the caller's own allowance with no signature. The recovered address is the owner argument of each call, not a stored key, so no function replaces it; the owner-only functions are setExchangeRateOracle (PendleAgETHSY.sol line 64), pause and unpause (SYBase.sol lines 162-168) and transferOwnership (BoringOwnableUpgradeable.sol line 23). At block 26,438,999 the address runs its own 14,734-byte code (EIP-1967 slots zero: not a proxy), is not paused, has 54.15 SY-agETH in supply and the same agETH balance, and its owner is 0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e. A permit signed by the well-known key 0x0000...0001 (0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf) succeeds in a call at the block; the same message signed by another key reverts with ERC20Permit: invalid signature. A real transaction at block 21,000,240 carried a permit for this token and moved the signer's shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none, and the runtime code holds neither isValidSignature selector.
- Ruled out: a fixed gas amount on the recovery: ECDSA.sol line 139 calls the ecrecover builtin, which forwards all remaining gas, so nothing fails with nobody migrating.
- Ruled out: implementation code unused on its own: the address is not a proxy, its EIP-1967 slots are zero, 54.15 shares exist at the block and a real transaction used its permit.
- Ruled out: a second signed path: permit (PendleERC20Permit.sol line 49) is the only recovery the contract inherits; deposit, redeem and the metadata functions take no signature.
- Ruled out: a function that replaces the recovered key: none exists, because permit compares the signature with the owner argument of each call rather than a stored key, and the owner-only functions change the oracle, pause, unpause and ownership only.
- Ruled out: the direct twin missing: approve sets the caller's own allowance with no signature and succeeds from an account with code at the block.
- Ruled out: a real transaction that fails under the change: the dossier records no replay for this code, and no gas amount is fixed in it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
