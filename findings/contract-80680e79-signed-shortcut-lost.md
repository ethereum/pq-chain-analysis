---
id: contract-80680e79-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  code: bytecode
  code_url: https://etherscan.io/address/0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51ab510ccc5fc55e6b41772ee3fd4dd4005f6ba8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  is: contract
  bytes: 8116
  says: the address holds real contract code of 8,116 bytes
  for:
  - notes
- id: permit-sel
  selector: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the selector of an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: approve-sel
  selector: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  fn: approve(address,uint256)(bool)
  says: the code has the selector of a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 magic value, so it asks no signer contract
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: signer-compare
  bytecode: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461080957808a6040517f4b800e46
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the holder
  for:
  - evidence-1
  - justification
  - what
- id: same-approve
  bytecode: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  has: 5f5f61044b610926565b905061045881858561092d56
  says: approve sets the caller's allowance through the routine permit ends in
  for:
  - action
  - justification
  - what
- id: permit-approve
  bytecode: '0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed'
  has: 6108148a8a8a61092d56
  says: after a matching signature permit sets the holder's allowance through that routine
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80680e79, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token, read from its bytes: permit recovers with ECDSA and must match the holder,
    beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate at
    bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes show permit comparing the recovered address with the holder (signer-compare), no ERC-1271 (no-1271); approve shares the same routine (same-approve)"
  claims: "74ff84d9aafc9c9efa3589c83bec145c33f38f428ac13d857d65703e7a117816"
related: []
---

## What happens

This token lets a holder approve a spender with a signed permit or with a direct approve call. Permit accepts only an ECDSA signature of the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x80680e79eddc3c66ebc4eb4e0c9c3e8de47aaeed#code) has permit and approve; permit compares the recovered address with the holder and asks no account by ERC-1271.

## Reviewer notes

### Mechanism

The address runs unverified code of 8,116 bytes, read from its runtime bytecode. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) reverts past its deadline, hashes the EIP-2612 permit struct with the holder's nonce under an EIP-712 domain named GMTXToken, version 1, and recovers the signer through the ecrecover precompile with all remaining gas. It reverts with ERC2612InvalidSigner unless the recovered address equals the holder named in the call, then sets the allowance through the same internal approve routine that approve(address,uint256) calls for the caller. The precompile call is the only external call in the code, and permit reads no owner, pause or other flag, so the path is live at the block. The owner role only mints and moves ownership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the code, and its only external call is the ecrecover precompile.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas.
- Ruled out: an owner or pause gate on permit: the permit path reads only the holder's nonce and the deadline.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
