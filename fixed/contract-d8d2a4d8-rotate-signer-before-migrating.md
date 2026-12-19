---
id: contract-d8d2a4d8-rotate-signer-before-migrating
format: 2
title: NFT sale signer must hand its role to a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the admin can grant the signer role to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  code: bytecode
  code_url: https://etherscan.io/address/0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb#code
  proxy_of: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  copies: 1
  upgradeable: 'no'
value:
  usd: 1592
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key with grantRole before the signing account moves to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  has: 363d3d373d3d3d363d737ea904ecdc4b761f289175590f253a3bc43d7dda5af4
  says: the address is an EIP-1167 clone that runs the code at 0x7ea904ec
  for:
  - evidence-1
- id: rolecheck
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 611e667f9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c9282611050565b611ea65760405162461bcd60e51b8152602060048201526011602482015270696e76616c6964207369676e6174757265
  says: the recovered signer must hold role 0x9c0216d6 (hasRole at 0x1050), else the call reverts with 'invalid
    signature'
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b60009182526065602090815260408084206001600160a01b0393909316845291905290205460ff169056
  says: the function at 0x1050 reads roles[role].members[account] at slot 0x65 (hasRole)
  for:
  - notes
- id: ecrecover
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: ethsign
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b600084815260c960205260409020805460ff1916600117905561259c61256085604051
  says: the voucher hash is marked used at slot 0xc9 before recovery
  for:
  - notes
- id: signedsale
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b6108da8186602001358360a0015187611f1156
  says: the signed mint runs the sale checks at 0x1f11 on the current sale
  for:
  - what
- id: ended
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b83604001514210611fe45760405162461bcd60e51b815260206004820152600e60248201526d1cd85b19481a185cc8195b991959
  says: the sale checks revert with 'sale has ended' once the timestamp reaches the sale's end (word 2)
  for:
  - what
- id: sigonly
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b80610120015115610c305760405162461bcd60e51b815260206004820152601b60248201527f6f6e6c79207369676e6174757265206d696e7420616c6c6f776564
  says: the public mint reverts with 'only signature mint allowed' when the sale's word 9 is set
  for:
  - what
- id: addsale
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b60006110e58161224c565b600060cb8054
  says: addSale checks role 0 (DEFAULT_ADMIN_ROLE) for the caller, then builds a new sale from the length of the
    array at slot 0xcb
  for:
  - what
- id: guard
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b61225681336125bc56
  says: the guard at 0x224c checks the role for msg.sender
  for:
  - notes
- id: grant
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b600082815260656020526040902060010154610d4e8161224c56
  says: grantRole requires the caller to hold the role's admin role, read from slot 0x65
  for:
  - action
  - justification
- id: withdraw
  bytecode: '0x7ea904ecdc4b761f289175590f253a3bc43d7dda'
  has: 5b60006119f78161224c565b6119ff611d39565b47821115
  says: withdraw is guarded by DEFAULT_ADMIN_ROLE and pays out the contract's balance
  for:
  - whose
- id: signerrole
  call: '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  data: '0xb8661a4e'
  is: '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  says: the signer role id is 0x9c0216d6
  for:
  - notes
- id: roleadmin
  call: '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-has-admin
  call: '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: true
  says: 0xb147382e holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-has-signer
  call: '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9c0216d63c69b849e4429e7dcadc07b867718eefd5e162f0472528af97c68c92'
  - '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: true
  says: 0xb147382e holds the signer role
  for:
  - action
  - evidence-2
- id: admin-eoa
  code: '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0xb147382ea31bec025f1ae7bcc4bb78626a8f2143'
  is: 304
  says: the admin account has sent 304 transactions
  for:
  - notes
- id: currentsale
  call: '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  data: '0xa05d03fd'
  is: 000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064750b510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000067a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e100
  says: 'the current sale is sale 0: active, ended at 1685392209 (2023-05-29), no merkle root, signature-only flag
    set'
  for:
  - what
- id: salecount
  storage: '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  slot: '0xcb'
  is: 1
  says: one sale is stored
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd8d2a4d8d10dcbe5eae65aefdd58e9da9a0fa0fb'
  is: 882233466060544373
  says: the sale holds 0.882 ETH of proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d8d2a4d8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1167 clone of the unverified NFT sale 0x7ea904ec, initialized, holding 0.882 ETH: vouchers
    are recovered with ecrecover and must come from a holder of the signer role; the admin 0xb147382e (no code,
    304 txs) holds DEFAULT_ADMIN_ROLE and can grant the role to another key. Re-rated LOW -> INFORMATIONAL (PQ-17
    notice). The one sale ended 2023-05-29 and the admin can add another, so the path is dormant, not closed. The
    refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: All checks pass: ecrecover signer must hold role 0x9c0216d6 (rolecheck), admin 0xb147382e holds admin and signer roles (admin-has-*), and addSale can reopen the ended sale. No ERC-1271 selector in the code."
  claims: "b4cb37362f3322f3f246724695f2de70ca3d616a7feab2645d072cf27ead1125"
related: []
---

## What happens

This NFT sale mints against vouchers whose ECDSA signer must hold its signer role. Its one sale takes signed mints only and ended on 29 May 2023; the admin can open a new one. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The sale code](https://etherscan.io/address/0x7ea904ecdc4b761f289175590f253a3bc43d7dda#code) recovers each voucher's signer with ECDSA and refuses it unless that address holds the signer role.
- [The admin account](https://etherscan.io/address/0xb147382ea31bec025f1ae7bcc4bb78626a8f2143) holds both the signer role and the admin role that grants it.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0x7ea904ec (unverified; read from bytecode). Two payable functions (selectors 0x07673572 and 0xaf393de8) first call the voucher check at 0x1d92: it checks the voucher's time window, hashes it with the contract's address, marks the hash used (slot 0xc9), prefixes it with the Ethereum signed message header and recovers the signer through the ecrecover precompile with all remaining gas (0x2a75). It then requires hasRole(0x9c0216d6..., signer) (roles mapping at slot 0x65; the role id is what 0xb8661a4e returns) and msg.sender == request.to. The function then takes the current sale (the last entry of the array at slot 0xcb), requires no merkle root, and runs the sale checks at 0x1f11: active flag, start, end, and payment. The public mint (0x2baf2acb) refuses a sale whose signature-only flag (word 9) is set. The one sale stored has that flag set and an end time of 1685392209 (2023-05-29), so the signed path is dormant today. addSale (0x955056a2) is guarded by DEFAULT_ADMIN_ROLE and appends a new sale. grantRole is guarded by the role's admin role, which for the signer role is DEFAULT_ADMIN_ROLE. 0xb147382e, an account with no code and nonce 304, holds DEFAULT_ADMIN_ROLE, the signer role and MINTER_ROLE at the block; it was granted the admin role at initialization in transaction 0xdddfd68a (block 17,341,129). withdraw (0xc1075329) is guarded by DEFAULT_ADMIN_ROLE and sends the sale proceeds to an address the admin names.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the voucher check calls only the ecrecover precompile and the role lookup (0x1e3d-0x1e98, 0x2a75), no other external call.
- Ruled out: a fixed gas amount: the precompile call passes GAS, so it breaks nothing by itself under EIP-8151.
- Ruled out: an unused address: this clone is initialized (RoleGranted logs at block 17,341,129, a sale stored at slot 0xcb) and holds 0.882 ETH.
- Ruled out: a path closed for good: the sale ended in 2023, but the admin key is an account with no code that has sent 304 transactions and can add a sale with addSale.
- Ruled out: other holders of the signer role: the contract has no role enumeration, so holders beyond the admin are not listed; the card names only the admin.
- Ruled out: the other clone of this code, 0xad0c064d00cb41f7b95c08aaec7075832c8c0208, has its own state and is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
