---
id: fox24coin-d2ccdfe6-signed-shortcut-lost
format: 2
title: Holders moving to real code lose this token's permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; a direct approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  name: Fox24coin
  code: verified
  code_url: https://etherscan.io/address/0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43#code
  copies: 4
  family: d6f6641c06d94bd1a0226e8d244be3e8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: before moving an account to real code, use approve and delegate directly instead of permit and
  delegateBySig.'
evidence_level: bytecode
checks:
- id: code
  code: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  is: contract
  bytes: 14455
  says: the address holds the 14,455-byte runtime read here
  for:
  - notes
- id: ecrec
  bytecode: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  has: 60018888888860405160008152602001604052604051611f099493929190613709565b6020604051602081039080840390855afa
  says: the code calls precompile 0x01 by STATICCALL with all remaining gas (GAS before STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: smax
  bytecode: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery checks the low-s bound of an ECDSA signature
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - evidence-1
  - what
- id: no-1271-shift
  bytecode: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector shifted by one bit is not in the code either
  for:
  - evidence-1
  - what
- id: sel-permit
  selector: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - what
- id: sel-dbs
  selector: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: approve(address,uint256)
  says: the token has a direct approve function
  for:
  - what
- id: sel-delegate
  selector: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: delegate(address)
  says: the token has a direct delegate function
  for:
  - action
  - what
- id: no-owner
  selector: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - action
  - what
- id: no-pause
  selector: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: paused()
  absent: true
  says: the code has no pause flag getter
  for:
  - what
- id: no-upgrade
  selector: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: permit-ok
  call: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  data: '0xd505accf000000000000000000000000037ae1a3d8f941fb76725f28618e03e3613a3cf3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b0ec60c121123d1957d8aa4f8cfaf471a0050754d9b9e76aa7a9861e4632e7a2b24e112d577217d1e21bb7e16e142c8952bf0571b674833977336341899da458c'
  is: 0x
  says: 'a permit signed with ECDSA by the key of 0x037ae1a3…3cf3 (owner) for spender 0x…dead succeeds at the block:
    the signed path is open'
  for:
  - evidence-2
  - justification
  - what
- id: approve-ok
  call: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x037aE1a3d8f941Fb76725F28618E03E3613A3CF3'
  is: 'true'
  says: the same account can approve by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: totalSupply()(uint256)
  args: []
  is: '100000000000000000000000'
  says: the token has a supply of 1e23 base units at the block
  for:
  - notes
- id: name
  call: '0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43'
  fn: name()(string)
  args: []
  is: Fox24coin
  says: the token's on-chain name is Fox24coin
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d2ccdfe6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Holders moving to real code lose this token''s
    permit and signed delegation. The refuter agreed and the card check accepted. The name Fox24coin was added from
    the now-verified source after the refuter answered.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified OZ permit and delegateBySig use ECDSA.recover with no ERC-1271 (ERC20Permit.sol:61, Votes.sol:154); permit-ok and approve-ok pass; no owner, pause or upgrade path; no other card"
  claims: "ddf952692c341c322430a03276bde1ad98a1b89956c72e93865a54de151be5a8"
related: []
---

## What happens

This token lets a holder approve or delegate votes by ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code can no longer sign these; direct calls and EIP-7702 delegations keep working. Permit works at the block; there is no pause or owner.

## Evidence

- The [deployed code](https://etherscan.io/address/0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43#code) recovers signers with the ecrecover precompile and never asks a signer contract through ERC-1271.
- At the block, a [permit](https://etherscan.io/address/0xd2ccdfe6eda36a0734d43d23f5b9c44b43cccd43#code) signed by a fresh key and a direct approve from that key both succeed in a read-only call.

## Reviewer notes

### Mechanism

Runtime (14,455 bytes). Its 25-function dispatcher is an ERC-20 with burn, permit and votes (permit, delegateBySig, nonces, DOMAIN_SEPARATOR, approve, delegate). The one STATICCALL goes to precompile 0x01 with all remaining gas, after a low-s check. permit compares the recovered address with the owner argument and checks the deadline and the owner's nonce; delegateBySig checks expiry and the signer's nonce. No pause, owner, mint or upgrade function exists, so no global guard sits on either path and nobody can change the code. A read-only permit signed by a fresh key succeeds at the block, and a direct approve from that key returns true. Supply at the block: 1e23 base units.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor its one-bit-shifted form 0x0b135d3f is in the runtime; the only external call is the 0x01 STATICCALL.
- Ruled out: A fixed gas budget: the STATICCALL forwards GAS, not a constant.
- Ruled out: An owner, pause, mint or upgrade path: owner(), paused(), pause(), mint(address,uint256), upgradeToAndCall and grantRole selectors are absent.
- Ruled out: A proxy or delegating shell: the runtime has no DELEGATECALL opcode and carries the token logic itself (permit, votes).
- Ruled out: delegateBySig was not called at the block; its state rests on the absence of any pause, owner or role function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
