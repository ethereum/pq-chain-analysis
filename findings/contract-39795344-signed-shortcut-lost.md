---
id: contract-39795344-signed-shortcut-lost
format: 2
title: Seigniorage Shares holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only signed delegation stops for holders whose accounts take real code; a direct delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39795344cbcc76cc3fb94b9d1b15c23c2070c66d'
  code: bytecode
  code_url: https://etherscan.io/address/0x39795344cbcc76cc3fb94b9d1b15c23c2070c66d#code
  proxy_of: '0x83ab32be0620b65901a9be1a32d1fc43c616ea42'
  copies: 2
  family: af4fd1883c82abe668cf5380a9a16df7
  upgradeable: 'yes'
  admin: '0xc4aacc0a6b3b072255c4a0b1e6ab5756397ddf2c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Tell holders that once their accounts take real code they set their delegate by calling delegate directly,
  not by signature.
evidence_level: bytecode
checks:
- id: token
  call: '0x39795344cbcc76cc3fb94b9d1b15c23c2070c66d'
  fn: name()(string)
  is: Seigniorage Shares
  says: the token is named Seigniorage Shares on chain
  for:
  - what
- id: sel-delegatebysig
  selector: '0x83ab32be0620b65901a9be1a32d1fc43c616ea42'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the signed delegation function
  for:
  - evidence-1
  - justification
  - what
- id: sig
  call: '0x39795344cbcc76cc3fb94b9d1b15c23c2070c66d'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SeigniorageShares::delegateBySig: invalid signature'
  says: delegateBySig refuses a signature that recovers no address, the result EIP-8151 gives for a signer with
    real code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-delegate
  selector: '0x83ab32be0620b65901a9be1a32d1fc43c616ea42'
  fn: delegate(address)
  says: the implementation has the direct delegate function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: call-delegate
  call: '0x39795344cbcc76cc3fb94b9d1b15c23c2070c66d'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  is: ''
  says: a direct delegate call from any account succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-gas
  bytecode: '0x83ab32be0620b65901a9be1a32d1fc43c616ea42'
  has: 6001965060a080840196509194601f19820194509281900390910191865af115
  says: the recovery is a CALL to address 1 that forwards all remaining gas
  for:
  - notes
- id: no-1271
  bytecode: '0x83ab32be0620b65901a9be1a32d1fc43c616ea42'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 magic value
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x83ab32be0620b65901a9be1a32d1fc43c616ea42'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 magic value
  for:
  - notes
- id: no-permit
  selector: '0x83ab32be0620b65901a9be1a32d1fc43c616ea42'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39795344, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Seigniorage Shares (SHARE, unverified implementation): delegate and delegateBySig run the same delegate
    routine; delegateBySig recovers with ecrecover (all gas forwarded, no ERC-1271), so a holder whose account takes
    real code loses it but can still call delegate directly. PQ-19, INFORMATIONAL, a candidate on bytecode evidence.
    Kept; the refuter agreed. One other address runs this code; not covered here.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig reverts 'invalid signature' on a zero recovery and recovers with all gas; a direct delegate(address) call from any account succeeds at the block."
  claims: "ed548c2f00e3feda5d40600c7154f4956d50002ea0d5b46828cdcf0887dbc1de"
related: []
---

## What happens

The Seigniorage Shares (SHARE) token lets a holder choose a vote delegate with an ECDSA signature (delegateBySig) or by calling delegate itself. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working, and the direct call stays open.

## Evidence

- The [token](https://etherscan.io/address/0x39795344cbcc76cc3fb94b9d1b15c23c2070c66d) rejects a delegateBySig whose signature recovers no signer: "invalid signature".
- The same [token](https://etherscan.io/address/0x39795344cbcc76cc3fb94b9d1b15c23c2070c66d) accepts delegate(address) from any holder, with no signature.

## Reviewer notes

### Mechanism

Unverified implementation 0x83ab32be behind an EIP-1967 proxy, judged from bytecode and chain reads. delegateBySig (0xc3cda520) recovers the signatory through the ecrecover precompile: a CALL to address 1 that forwards all remaining gas (GAS before CALL at offset 0x2429), so no fixed gas amount. A signature that recovers no address reverts with 'SeigniorageShares::delegateBySig: invalid signature', which is what EIP-8151 gives for a signatory with real code. delegate(address) (0x5c19a95c) sets the caller's delegate with no signature; an eth_call from an arbitrary account succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor its shifted form 0b135d3f appears in the implementation's code.
- Ruled out: permit: selector 0xd505accf is absent, so there is no signed approval.
- Ruled out: fixed gas: the recovery CALL to address 1 takes GAS as its gas argument, so the higher price breaks nothing by itself.
- Ruled out: copies: one other address runs this code; this card covers this address only. No replays exist for this code family, and no recoveries were traced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
