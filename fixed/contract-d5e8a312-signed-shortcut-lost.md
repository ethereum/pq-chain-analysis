---
id: contract-d5e8a312-signed-shortcut-lost
format: 2
title: NOVEM token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xd5e8a31251d9e67b757b02aed6698d58b36c6e04"
  name: "SimpleERC20"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd5e8a31251d9e67b757b02aed6698d58b36c6e04#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call.
evidence_level: source
checks:
- id: code
  code: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  is: contract
  bytes: 4338
  says: the address runs a contract of 4,338 bytes
  for:
  - notes
- id: token-name
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: name()(string)
  is: 'NOVΞMBER'
  says: the token's name on chain is NOVΞMBER
  for:
  - what
  - notes
- id: token-symbol
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: symbol()(string)
  is: 'NOVEM'
  says: the token's symbol on chain is NOVEM
  for:
  - notes
- id: supply
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has a supply of 100 million NOVEM (18 decimals), whose approvals belong to its holders
  for:
  - whose
  - notes
- id: decimals
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - notes
- id: no-mint
  selector: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-owner
  selector: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: permit-sel
  selector: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: permit-hash
  bytecode: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash
  for:
  - what
- id: ec-target
  bytecode: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls the ecrecover precompile (address 1) with STATICCALL and the remaining gas
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: "the code holds the revert reason 'ERC20Permit: invalid signature'"
  for:
  - evidence-1
  - what
- id: src-name
  source: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  file: contracts/SimpleTokenFactory.sol
  line: 29
  has: contract SimpleERC20 is ERC20, ERC20Permit
  says: the verified source names the contract and makes it an ERC20Permit token
  for:
  - name
  - what
  - notes
- id: src-permit
  source: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  file: ERC20Permit.sol
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  file: ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  data: '0xd505accf000000000000000000000000b14f09146aa063273493460038dc21c83d9f18de00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bad65acf607772056365a4a998c03e41fede56517de4eef7ca8e54ee012fac5662b4a263392f6e67716b1375da041bf0fff2e694e9328a50181f52621d12bf5d5'
  is: 0x
  says: a permit signed by the owner's own key (a throwaway key, owner 0xb14f09146aa063273493460038dc21c83d9f18de) is accepted
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '27'
  - '0xad65acf607772056365a4a998c03e41fede56517de4eef7ca8e54ee012fac566'
  - '0x2b4a263392f6e67716b1375da041bf0fff2e694e9328a50181f52621d12bf5d5'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: permit compares the recovered address with the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: 'true'
  says: a holder can approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-pause
  selector: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: paused()
  absent: true
  says: the code has no pause function
  for:
  - what
  - notes
- id: permit-stub-1271
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '27'
  - '0xad65acf607772056365a4a998c03e41fede56517de4eef7ca8e54ee012fac566'
  - '0x2b4a263392f6e67716b1375da041bf0fff2e694e9328a50181f52621d12bf5d5'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'an owner whose code answers every call with the ERC-1271 magic value is still refused by permit: the token never asks the account'
  for:
  - evidence-1
  - what
- id: approve-stub
  call: '0xd5e8a31251d9e67b757b02aed6698d58b36c6e04'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: an account with code can approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol 64-65), no ERC-1271 (stub still reverts); direct approve works from code accounts; no pause/owner/mint, so live."
  claims: "0121f8bf18cd6a829eb68a9b522a5164feee929ad8e367c39a949a0a5284af41"
related:
- simpleerc20-28b43365-signed-shortcut-lost
---

## What happens

The NOVΞMBER token lets a holder approve a spender by a signed permit or a direct approve call. Permit accepts only an ECDSA signature recovering the named owner; it never asks an account with code. A holder whose account takes real code loses permit but keeps approve.

## Evidence

- In the [verified source](https://etherscan.io/address/0xd5e8a31251d9e67b757b02aed6698d58b36c6e04#code), permit recovers the signer with ECDSA, requires it equal the owner, and rejects another owner's signature.
- The same [source](https://etherscan.io/address/0xd5e8a31251d9e67b757b02aed6698d58b36c6e04#code) has approve, which sets the caller's own allowance with no signature, also for an account with code.

## Reviewer notes

### Mechanism

Verified OpenZeppelin-style ERC20 with ERC20Permit (src-name, src-permit, src-approve). permit (permit-sel) hashes the EIP-2612 Permit typehash (permit-hash), calls the ecrecover precompile with STATICCALL and the remaining gas (ec-target) and reverts 'ERC20Permit: invalid signature' unless the recovered address equals owner (permit-ok accepts the owner's own signature, permit-wrong-owner refuses it for another owner). The code never asks an account for ERC-1271 (no-1271, no-1271-oz): permit-stub-1271 gives the owner code that answers the ERC-1271 magic value to any call and permit still reverts. approve (approve-sel) sets the caller's allowance with no signature (approve-call), also from an account with that code (approve-stub). Under EIP-8151 the recovery fails for an owner with real code, so permit reverts for it while approve still works.

### Checks

- code, token-name, token-symbol, decimals, supply: the token is NOVΞMBER / NOVEM, 18 decimals, supply 100 million NOVEM.
- no-owner, no-mint, no-pause: no owner, mint or pause function in the code, so the supply is fixed and nothing stops permit or approve. This is the live reading (rule 6).
- Ruled out: an ERC-1271 path: no-1271, no-1271-oz and permit-stub-1271.
- Ruled out: a fixed gas amount: ec-target shows the precompile called with the remaining gas.
- Ruled out: a signature another party holds and the contract rechecks later: a permit is used at once and only sets an allowance the holder can also set directly (approve-call).
- Not read: holdings and activity are left empty.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written from the parent card's code family, every fact re-read at this address.
- 2026-12-12: #2043: read again; added stub-code differential checks for ERC-1271 and approve and a no-pause check; removed claims no check backs (holdings, copies) and the cast comparison with the family's reference token (code hashes, differing-byte count, name constant) and the "differs from the parent by data only" statement. Stays a candidate for a reviewer pass.
- 2026-12-12: #2043: confirmed after an independent reviewer pass; the card stands on this address's own checks.
