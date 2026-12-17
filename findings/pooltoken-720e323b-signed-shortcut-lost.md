---
id: pooltoken-720e323b-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: the same approval stays open by a direct approve call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  name: PoolToken
  code: verified
  code_url: https://etherscan.io/address/0x720e323b5e84945f70a8196bda3dc1465b457551#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call before or after moving their accounts to real
  code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  file: lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  file: lib/solady/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 364
  - 366
  has: sstore(keccak256(0x2c, 0x34), value)
  says: a valid permit stores the allowance of the owner for the spender
  for:
  - what
- id: approve
  source: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 172
  - 179
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  fn: totalSupply()(uint256)
  is: '98732561306880784'
  says: tokens are in circulation at the block, so the address is in use
  for:
  - notes
- id: owner-zero
  call: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced
  for:
  - notes
- id: no-upgrade
  selector: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: token-name
  call: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  fn: name()(string)
  is: lucidly.finance PufEth MasterVault Pool Token
  says: the token's name at the block
  for:
  - notes
- id: pool-slot
  storage: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  slot: '0x2'
  is: '0x00000000000000000000008dbe744f6558f36d34574a0a6eca5a8daa82723512'
  says: slot 2 packs the pool address 0x8dbe…7235 with decimals 18
  for:
  - notes
- id: pool-only
  source: '0x720e323b5e84945f70a8196bda3dc1465b457551'
  file: src/PoolToken.sol
  line: 19
  has: if (msg.sender != poolAddress) {
  says: mint and burn are open only to the pool
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-720e323b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: lucidly PufEth MasterVault PoolToken permit ecrecover-only, approve open; ownership
    renounced, no upgrade path. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pooltoken-720e323b-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "b686358bc63274276ce3d3fc649a4d677a7554a4bcf441d4c59fb10fc22e519b"
related: []
---

## What happens

This pool token lets a holder set a spender's allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x720e323b5e84945f70a8196bda3dc1465b457551#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x720e323b5e84945f70a8196bda3dc1465b457551#code) sets the allowance of the caller itself and takes no signature.

## Reviewer notes

### Mechanism

PoolToken inherits Solady's ERC20. permit (ERC20.sol lines 303-371) reverts past the deadline (line 318), builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all remaining gas (line 351), reverts with InvalidPermit unless the returned address equals the owner argument (line 357), then bumps the nonce and stores the allowance (lines 362-366). approve (lines 172-185) stores the allowance for caller() directly. There is no pause flag or role check on either path. At the block, name() is 'lucidly.finance PufEth MasterVault Pool Token', totalSupply is 98,732,561,306,880,784 base units, owner() is zero (setPool renounces ownership), and slot 2 holds the pool 0x8dbe744f6558f36d34574a0a6eca5a8daa827235, which alone can mint and burn. The token has no proxy slot and no upgrade function, so permit stays as it is.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 303-371), so this is not covered another way.
- Ruled out: a fixed gas amount: the recovery forwards gas() (line 351), so nothing breaks with nobody migrating.
- Ruled out: a closed path: there is no pause, and permit only needs an unexpired deadline and the current nonce.
- Ruled out: a signature held by another party and checked later: a permit sets an allowance at once; the holder can change it again with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
