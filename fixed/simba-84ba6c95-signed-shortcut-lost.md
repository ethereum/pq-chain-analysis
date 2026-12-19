---
id: simba-84ba6c95-signed-shortcut-lost
format: 2
title: SIMBA holders moving to real code lose vote delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  name: SIMBA
  code: bytecode
  code_url: https://etherscan.io/address/0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa2cab56d895260c76ebbe9b163fa5b6ff9383fcc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that delegateBySig stops for accounts with real code and that delegate, called from the account,
  still works.
evidence_level: bytecode
checks:
- id: code
  code: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  is: contract
  bytes: 11926
  says: the address runs 11,926 bytes of its own code
  for:
  - notes
- id: name
  call: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  fn: name()(string)
  args: []
  is: SIMBA
  says: the token calls itself SIMBA
  for:
  - name
- id: supply
  call: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  fn: totalSupply()(uint256)
  args: []
  is: '186334333333333333333332'
  says: the token has a supply in holders' hands at the block
  for:
  - notes
- id: typehash
  call: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  fn: DELEGATION_TYPEHASH()(bytes32)
  args: []
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: the signed message is Delegation(address delegatee,uint256 nonce,uint256 expiry)
  for:
  - what
- id: sel-dbs
  selector: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code exposes delegateBySig
  for:
  - action
  - evidence-1
  - what
- id: sel-del
  selector: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  fn: delegate(address)
  says: the code exposes delegate for the caller
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  has: 600060018288888860405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa15
  says: delegateBySig calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: rev-sig
  bytecode: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  has: 53494d42413a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'a zero recovered address reverts with ''SIMBA::delegateBySig: invalid signature'''
  for:
  - what
- id: rev-nonce
  bytecode: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  has: 53494d42413a3a64656c656761746542795369673a20696e76616c6964206e6f6e6365
  says: 'a wrong nonce reverts with ''SIMBA::delegateBySig: invalid nonce'''
  for:
  - what
- id: rev-expiry
  bytecode: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  has: 53494d42413a3a64656c656761746542795369673a207369676e61747572652065787069726564
  says: 'a late signature reverts with ''SIMBA::delegateBySig: signature expired'''
  for:
  - what
- id: direct
  bytecode: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  has: 5b610e04338261272f56
  says: delegate passes CALLER to the delegation step at 0x272f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-same-step
  bytecode: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  has: 5b6119bb818b61272f56
  says: delegateBySig passes the recovered signer to the same delegation step at 0x272f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no-1271-shl
  bytecode: '0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f'
  has: 0b135d3f
  absent: true
  says: no shifted form of the ERC-1271 selector either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-84ba6c95, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): SIMBA holders moving to real code lose
    vote delegation by signature. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show delegateBySig recovers via ecrecover (no 1271) and jumps to the step at 0x272f that delegate reaches with CALLER; nonce/expiry revert strings present"
  claims: "f01c596a9fc43c3611a646a55d2e66f22d321e47ccd5382840b3902438b2f950"
related: []
---

## What happens

SIMBA holders can delegate their votes by a direct call or by an ECDSA signature anyone submits; the signed path is live: it checks the signature, the signer's nonce and an expiry. A holder whose account takes real code loses the signed way, not the direct call; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x84ba6c95e6e6cff776d7959c025cccfff6ac9d7f#code): delegateBySig recovers the signer with ecrecover and runs the delegation step delegate runs for the caller.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode (11,926 bytes). delegateBySig (selector 0xc3cda520, body from offset 0x1663) builds an EIP-712 digest from the domain typehash, the chain id and this address, and the delegation typehash 0xe4832905... over (delegatee, nonce, expiry); it recovers the signer through the ecrecover precompile with all remaining gas (0x17c6-0x1811), reverts on a zero result, requires the nonce to equal nonces[signer] (mapping at slot 9) and increments it, requires block.timestamp <= expiry, then jumps to the internal delegation step at 0x272f with the signer. delegate (selector 0x5c19a95c, wrapper at 0x0dfa) jumps to the same step with CALLER. That step writes delegates[delegator] (slot 6), emits DelegateChanged and moves vote checkpoints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the runtime holds neither 0x1626ba7e nor 0x0b135d3f, and its only external call is the one STATICCALL to the precompile.
- Ruled out: a pause, phase or owner switch on the signed path: the path from 0x1663 to 0x19bb and the step at 0x272f read no flag (only the signer's nonce slot and the delegates slot).
- Ruled out: PQ-17: the recovered address is not compared with a stored key; it becomes the delegator, and the same act stays open by a direct call.
- Ruled out: PQ-14: the recovery forwards all gas (GAS before STATICCALL), no fixed amount.
- Ruled out: not in use: the address is not a proxy, runs its own code as the SIMBA token and has a supply in holders' hands at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
