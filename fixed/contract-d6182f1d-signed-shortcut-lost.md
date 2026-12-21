---
id: contract-d6182f1d-signed-shortcut-lost
format: 2
title: Browser Test Coin holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xd6182f1de65cf170bac24b012969c6378d791d1f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd6182f1de65cf170bac24b012969c6378d791d1f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call; permit
  stops working for them.
evidence_level: bytecode
checks:
- id: code
  code: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  is: contract
  bytes: 2651
  says: the address runs a contract of 2,651 bytes
  for:
  - notes
- id: token-name
  call: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: name()(string)
  args: []
  is: Browser Test Coin
  says: the token's name on chain is Browser Test Coin
  for:
  - what
  - notes
- id: token-symbol
  call: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: symbol()(string)
  args: []
  is: BTEST
  says: the token's symbol on chain is BTEST
  for:
  - notes
- id: supply
  call: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has a supply of 1e27 base units
  for:
  - whose
  - notes
- id: decimals
  call: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: decimals()(uint8)
  args: []
  is: '18'
  says: the token has 18 decimals
  for:
  - notes
- id: pool-balance
  call: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '999999999999999999749981204'
  says: the Uniswap v4 PoolManager holds all but 250,018,796 base units of the supply
  for:
  - whose
  - notes
- id: launcher-balance
  call: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d3cf55e2c35981e45595061e1adef663a273187'
  is: '250018796'
  says: the contract that seeded the pool holds the other 250,018,796 base units
  for:
  - notes
- id: launcher-code
  code: '0x2d3cf55e2c35981e45595061e1adef663a273187'
  is: contract
  says: the account that seeded the pool is a contract
  for:
  - notes
- id: deployer-zero
  call: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x182d7e92381831773091d7ee158715153e395283'
  is: '0'
  says: the contract the deployment transaction called keeps no tokens
  for:
  - notes
- id: deploy-tx
  tx: '0x4236f157f6fea2bd0dd743a6708d4de90160fa4518e30c9ff19c3123cce47d23'
  to: '0x182d7e92381831773091d7ee158715153e395283'
  ok: true
  says: the transaction that created the token succeeded
  for:
  - notes
- id: impl-slot
  storage: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address runs its own code
  for:
  - notes
- id: no-mint
  selector: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-owner
  selector: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: permit-sel
  selector: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-hash
  bytecode: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash
  for:
  - what
- id: ec-target
  bytecode: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  has: 5f6001610547
  says: permit pushes address 1, the ecrecover precompile, as the call target
  for:
  - evidence-1
  - what
- id: recover-cmp
  bytecode: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  has: 5afa15801561064f573d5f5f3e3d5ffd5b5050604051601f1901519150506001600160a01b038116158015906106855750876001600160a01b0316816001600160a01b0316145b
  says: the precompile is called with all remaining gas, and the recovered address must be nonzero and equal to
    the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: a failed comparison reverts with the INVALID_SIGNER reason
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: approve-sel
  selector: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  bytecode: '0xd6182f1de65cf170bac24b012969c6378d791d1f'
  has: 335f8181526004602090815260408083206001600160a01b0387168085529252808320859055
  says: approve stores the allowance under the caller's own address (CALLER), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a262f8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: permit-sel/permit-hash/ec-target/recover-cmp/invalid-signer show ecrecover-only permit, no-1271/no-1271-oz exclude ERC-1271, approve-sel/approve-direct show the surviving direct call."
  claims: "04160a3a769acc072a8b6423f3273c85eadfc764cf68b9ae2e36470cbab8ca1b"
related:
- contract-d0c6c51c-signed-shortcut-lost
---

## What happens

Browser Test Coin lets a holder approve a spender by signed permit or a direct approve call. Permit accepts only an ECDSA signature that recovers the holder; it never asks an account with code. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works.

## Evidence

- The [contract code](https://etherscan.io/address/0xd6182f1de65cf170bac24b012969c6378d791d1f#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNER unless it equals the holder.
- The same [code](https://etherscan.io/address/0xd6182f1de65cf170bac24b012969c6378d791d1f#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode of a Solmate-style ERC-20 (checks token-name, token-symbol, decimals). The runtime code holds the EIP-2612 permit function (permit-sel) and typehash (permit-hash). It calls address 1, the ecrecover precompile (ec-target), with all remaining gas, and requires a nonzero result equal to the owner, else INVALID_SIGNER (recover-cmp, invalid-signer). Neither ERC-1271 selector occurs (no-1271, no-1271-oz). approve writes the allowance of the caller with no signature (approve-sel, approve-direct). Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for it while a direct approve still works.

### Checks

- Code at block 26,438,999 is 2,651 bytes (check code). The sequences permit-hash, ec-target, recover-cmp, invalid-signer and approve-direct are each found in it.
- No upgrade path: impl-slot is empty; no-owner and no-mint show the code has no owner or mint function; supply is fixed at the value read by supply. The state is live: pool-balance and launcher-balance sum to the whole supply, so holders can hold tokens.
- Not verified at Etherscan or Sourcify at the time of the scaffold, so the evidence is bytecode and the card stays a candidate.
- Ruled out: an ERC-1271 path (no-1271, no-1271-oz).
- Ruled out: a fixed gas amount: the STATICCALL to the precompile takes its gas from the GAS opcode (recover-cmp has the GAS opcode before the call).
- Ruled out: a signature another party holds and the contract rechecks later: a permit sets an allowance the holder can also set directly (approve-direct).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written, every fact re-read at this address.
- 2026-12-12: #2043: second reading by another reader: every check re-run at block 26438999; text reduced to what the checks show.
