---
id: contract-276e81e3-rotate-signer-before-migrating
format: 2
title: Signed paid sales stop if the minter key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Paid orders need a minter-role signature; a minter key with real code stops counting until the role
  moves to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  code: bytecode
  code_url: https://etherscan.io/address/0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new key and revoke the old one before the minter key's account takes real code.
evidence_level: bytecode
checks:
- id: signedfn
  says: the code has the payable signed-order function 0x6affe91c
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  has: 636affe91c
  for:
  - what
- id: prefix
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  says: the order hash is prefixed with the Ethereum Signed Message header
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  for:
  - what
- id: recover
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  says: the signature is recovered by a staticcall to precompile 1 with all remaining gas
  has: 60019060a0016020604051602081039080840390855afa
  for:
  - evidence-1
  - justification
  - what
- id: roleconst
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  says: the code holds the MINTER_ROLE constant
  has: 9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6
  for:
  - justification
  - what
- id: rolecheck
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  says: the signed path loads MINTER_ROLE from the code and checks hasRole on the recovered address
  has: 600080516020612152833981519152610296878787876117b056
  for:
  - evidence-1
  - justification
  - what
- id: notauth
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  says: a failed role check reverts with 'Not authorized'
  has: 6d139bdd08185d5d1a1bdc9a5e9959
  for:
  - evidence-1
  - justification
  - what
- id: signerrole
  call: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x132687f5ef3d55e76e6bef8f538f7c71ea19ce39'
  is: 'true'
  says: the key seen signing orders holds the minter role at the block
  for:
  - what
- id: signercode
  code: '0x132687f5ef3d55e76e6bef8f538f7c71ea19ce39'
  is: empty
  says: the minter key has no code at the block
  for:
  - what
- id: roleadmin
  call: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role is administered by the default admin role
  for:
  - what
- id: grant
  selector: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - justification
  - what
- id: revoke
  selector: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole
  for:
  - action
  - justification
  - what
- id: withdrawrole
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  says: withdrawing the contract's ETH requires the caller to hold the balance-operator role
  has: 7fd53c8bd3836fdb90df5e7f12b7d29e34dd9865b6ea01f13932cd7cb73ffaba2861106d81336110b6565b47821115
  for:
  - whose
- id: saletx
  tx: '0x08fd129736328d7a1c50a8766d6cd434cda1f0f94232e976ab9a553bfe806a21'
  to: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  ok: true
  says: a paid signed order to this contract succeeded
  for:
  - evidence-2
- id: no1271
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: nolegacy1271
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: adminrole
  call: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf77a7c6cb716e0c35608468c8afa58537d698e91'
  is: 'true'
  says: 0xf77a… holds DEFAULT_ADMIN_ROLE, the admin of MINTER_ROLE
  for:
  - action
  - what
- id: admincode
  code: '0xf77a7c6cb716e0c35608468c8afa58537d698e91'
  is: empty
  says: the admin is an EOA
  for:
  - what
- id: adminnonce
  nonce: '0xf77a7c6cb716e0c35608468c8afa58537d698e91'
  min: 13
  says: the admin key has sent transactions
  for:
  - action
  - what
- id: listgate
  bytecode: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  has: 5b60008051602061213283398151915261044a81336110b6565b
  says: the listing creator 0x117ef074 checks role 0x9883… on the caller
  for:
  - notes
- id: listrole
  call: '0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a'
  - '0xf77a7c6cb716e0c35608468c8afa58537d698e91'
  is: 'true'
  says: the live admin EOA holds the listing role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-276e81e3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, though a live admin EOA (0xf77a…) holds DEFAULT_ADMIN_ROLE; it should read ''Grant
    the minter role to a new key, and revoke the old one, before the minter key''s account takes code''.; what:
    the card does not state the dormancy: no signed order since 2022 (5 recoveries, blocks 14,655,084 to 14,891,905),
    while a live listing admin can reopen sales. (the card was edited after this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-17 migration notice, INFORMATIONAL, with the reader''s corrections. The unverified sale
    contract 0x276e81e3 takes paid orders (0x6affe91c) only with a signature that recovers to a MINTER_ROLE holder,
    with no ERC-1271 and all gas forwarded; a minter key with real code would stop counting. The refuter objected
    that the action was empty although the default admin 0xf77a.. (no code, at least 13 transactions) can grant
    and revoke the minter role and also holds the listing role; the reader added those checks, filled the action
    and rewrote the third sentence. The refuter''s point that the sale is dormant since 2022 has no re-runnable
    check, so it stays among the card''s open questions (whether any sale is open, the full minter set), and the
    card stays a candidate.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA recovery then hasRole(MINTER_ROLE) with 'Not authorized', no 1271; node shows minter 0x1326 EOA holds the role and live admin EOA 0xf77a can grant/revoke it."
  claims: "8231a154a2e39e30af375ffc30bd56c2653ed768b8e196b62e7c9f3ad229c310"
related: []
---

## What happens

This sale takes paid orders only with a signature from a holder of its minter role. If that key's account takes real code, paid orders fail; an EIP-7702 delegation keeps working. Its admin, a live key that also holds the listing role, can grant the minter role to a new key.

## Evidence

- The [contract code](https://etherscan.io/address/0x276e81e3f4fa563ac1840d6dd8ab5559dfff90fa#code) recovers the order signer and rejects it with "Not authorized" unless it holds the minter role.
- A [paid order](https://etherscan.io/tx/0x08fd129736328d7a1c50a8766d6cd434cda1f0f94232e976ab9a553bfe806a21) succeeded through this signed path in 2022.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x6affe91c (payable) builds a hash of the order fields and the chain id, prefixes it with the Ethereum Signed Message header, derives v from an EIP-155 style value, and at 0x129c loads the MINTER_ROLE constant (keccak 'MINTER_ROLE', stored in the code at 0x2152), recovers the signer with OpenZeppelin ECDSA (staticcall to precompile 1 with all remaining gas), and calls hasRole(MINTER_ROLE, signer); a false result reverts with 'Not authorized'. On success it records the order (reverts 'Order already exists') and updates the listing's stock. Roles are OpenZeppelin AccessControl: getRoleAdmin(MINTER_ROLE) is the default admin role, so its holder can grantRole and revokeRole. At the block 0x132687f5ef3d55e76e6bef8f538f7c71ea19ce39, the only address the dossier saw recovered (5 times in 2022), holds MINTER_ROLE and has no code. The contract is not paused. withdraw (0xf3fef3a3) sends the contract's ETH and is gated by BALANCE_OPERATOR_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a minter with code: the code has no isValidSignature call; the signed path goes straight from the ECDSA recovery to hasRole.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 1 passes GAS (all remaining gas).
- Ruled out: a direct path that replaces the signed paid order: selectors 0xc6e539a9 and 0x9c468837 require the caller itself to hold MINTER_ROLE and are not payable, so a minter whose account has code can still act by calling them, but a buyer's paid order still needs the signature.
- Ruled out: a key that is already a contract: 0x132687f5ef3d55e76e6bef8f538f7c71ea19ce39 has no code and has sent 9 transactions.

### Questions

- Who holds DEFAULT_ADMIN_ROLE (the admin of MINTER_ROLE) at block 26,438,999, and is it live? Only RoleGranted/RoleRevoked logs of this address show it; without it the action (who rotates the minter key) cannot be addressed.
- Do other addresses hold MINTER_ROLE at the block? Only the role logs show the full set.
- Is any listing still open for sale? Listing 16 (token 0xb861bf676a8616e68a06a1c074bcfbb39de979ab) is still stored, but the dossier lists no call in the 90 days to the block and the last recovery seen is at block 14,891,905.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
