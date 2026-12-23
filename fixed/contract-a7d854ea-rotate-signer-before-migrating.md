---
id: contract-a7d854ea-rotate-signer-before-migrating
format: 2
title: Token launchpad stops trading if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the owner can authorize a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  code: bytecode
  code_url: https://etherscan.io/address/0xa7d854eaf481846f7da8cc863a46ac1f67b548d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b67a1c77d04d48f7a5237a5a8c3c3634bfb0968'
value:
  usd: 5788
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorize a new signer key with setAuthorizedSigner, and revoke the old one, before the signer's account
  moves to real code.
evidence_level: bytecode
checks:
- id: revert-buy
  call: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  fn: buy(address,uint256,uint256,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000021b'
  reverts_with: 'ApeStore: INVALID_SIGNER'
  says: a buy signed by an unauthorized key is rejected by the signer check
  for:
  - evidence-1
  - justification
  - what
- id: revert-sell
  call: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  fn: sell(address,uint256,uint256,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000021b'
  reverts_with: 'ApeStore: INVALID_SIGNER'
  says: a sell signed by an unauthorized key is rejected by the signer check
  for:
  - evidence-1
  - what
- id: revert-create
  call: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  fn: create(uint256,string,string,bytes)()
  args:
  - 1
  - a
  - b
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000021b'
  reverts_with: 'ApeStore: INVALID_SIGNER'
  says: a token creation signed by an unauthorized key is rejected
  for:
  - evidence-1
  - what
- id: revert-createbuy
  call: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  fn: createAndBuy(uint256,string,string,bytes,uint256)()
  args:
  - 1
  - a
  - b
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000021b'
  - 0
  reverts_with: 'ApeStore: INVALID_SIGNER'
  says: a creation with a first buy signed by an unauthorized key is rejected
  for:
  - evidence-1
  - what
- id: invalid-signer-text
  bytecode: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  has: 41706553746f72653a20494e56414c49445f5349474e4552
  says: 'the runtime code holds the revert text ApeStore: INVALID_SIGNER'
  for:
  - evidence-1
- id: check-bytes
  bytecode: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  has: 6001600160a01b0381165f908152600d6020526040902054909150
  says: after the recovery the code reads the authorized flag of the recovered address in the mapping at slot 13
  for:
  - what
- id: signer-set
  storage: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  slot: '0x4299cc50ce7640903fe55c3050ab67f889ba3bebc8c46143cdcf3ff5df8e9870'
  is: 1
  says: the mapping at slot 13 marks 0x09b93de27c54c29152f27eddbe763479383a1a93 as an authorized signer
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x09b93de27c54c29152f27eddbe763479383a1a93'
  is: empty
  says: the authorized signer holds no code at the block
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter-bytes
  bytecode: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  has: 6001600160a01b03919091165f908152600d60205260409020805460ff19
  says: setAuthorizedSigner writes the authorized flag in the mapping at slot 13
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  data: '0x3ae718f000000000000000000000000009b93de27c54c29152f27eddbe763479383a1a930000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5b67a1c77d04d48f7a5237a5a8c3c3634bfb0968'
  is: ''
  says: the owner can call setAuthorizedSigner to revoke the current key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  data: '0x3ae718f000000000000000000000000009b93de27c54c29152f27eddbe763479383a1a930000000000000000000000000000000000000000000000000000000000000000'
  from: '0x09b93de27c54c29152f27eddbe763479383a1a93'
  reverts_with: '0x118cdaa7'
  says: anyone other than the owner, the signer included, is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  fn: owner()(address)
  is: '0x5b67a1c77d04d48f7a5237a5a8c3c3634bfb0968'
  says: the owner that sets the authorized signers
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x5b67a1c77d04d48f7a5237a5a8c3c3634bfb0968'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x5b67a1c77d04d48f7a5237a5a8c3c3634bfb0968'
  is: 1
  says: the owner has sent one transaction, so its key has been used
  for:
  - action
- id: launch-tx
  tx: '0xe7de64c79354fbf46c65680f9ce7a693d80e950ff3dab788a4008975a1664d5b'
  to: '0xa7d854eaf481846f7da8cc863a46ac1f67b548d8'
  ok: true
  says: a createAndBuy call carrying a signature succeeded on this contract
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7d854ea, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The launchpad (ApeStore
    in its revert strings) accepts buy, sell, create and createAndBuy only with an ECDSA signature from a key in
    its authorized-signer list, with no ERC-1271 path; the owner can swap it with setAuthorizedSigner. The refuter
    independently recovered the real launch transaction''s signer, 0x09b9...1a93, which is authorized at the block.
    Whose the 3.2 ETH is stays open. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy, sell, create and createAndBuy revert INVALID_SIGNER for an unauthorized key; slot-13 mapping marks 0x09b9\u20261a93; setAuthorizedSigner is owner-only per the from-owner and from-signer calls."
  claims: "3d9b200744268234adea88e70c2d3a64a231cedc5dba8590842a0f53fc83ee1a"
related: []
---

## What happens

This launchpad accepts buy, sell and token creation calls only with an ECDSA signature from a key its owner has authorized. If that key's account moves to real code, these calls fail until the owner authorizes another key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract](https://etherscan.io/address/0xa7d854eaf481846f7da8cc863a46ac1f67b548d8#code) rejects buy, sell and create with "INVALID_SIGNER" unless the recovered key is authorized.
- [Key 0x09b9…1a93](https://etherscan.io/address/0x09b93de27c54c29152f27eddbe763479383a1a93) is authorized and holds no code; only the owner can change the set with setAuthorizedSigner.
- A [signed launch](https://etherscan.io/tx/0xe7de64c79354fbf46c65680f9ce7a693d80e950ff3dab788a4008975a1664d5b) succeeded on this contract.

## Reviewer notes

### Mechanism

From the runtime bytecode (unverified). buy, sell, create and createAndBuy each build a packed message (for createAndBuy: its first argument, chain id, this address, the caller, name and symbol), hash it, apply the Ethereum signed-message prefix, recover the signer with the precompile at address 1 (all gas forwarded, offset 0x2287), and read the mapping at storage slot 13 for the recovered address; if the flag is unset they revert with "ApeStore: INVALID_SIGNER". setAuthorizedSigner(address,bool) (selector 0x3ae718f0) is owner-only (slot 0 compared with the caller, else OwnableUnauthorizedAccount) and writes that mapping. Recovering the signature of the launch transaction with that message gives 0x09b93de27c54c29152f27eddbe763479383a1a93, whose flag is set at the block. The owner 0x5b67a1c77d04d48f7a5237a5a8c3c3634bfb0968 holds no code and has sent one transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code, and no code-size check sits in the recovery routine.
- Ruled out: a direct path for users: every buy, sell and create call reverts with INVALID_SIGNER on a signature from an unauthorized key; the owner-only functions (deleteToken, removeNative, transferTokens) do not trade for users.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at 0x2287), so nothing breaks under the change with nobody migrating.
- Ruled out: an unset key: 0x09b93de27c54c29152f27eddbe763479383a1a93 is authorized at the block and has no code (nonce 0, an off-chain signing key).
- Ruled out: dormancy as a disproof: the dossier counts no calls in the 90 days to the block, but the signer stays authorized and the contract holds 3.2 ETH, so the signed paths are open.

### Questions

- Whose is the 3.2 ETH the contract holds: bonding-curve reserves of buyers of tokens not yet launched, the operator's fees, or both? Showing it needs the tokens still on the curve, which only the contract's logs list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
