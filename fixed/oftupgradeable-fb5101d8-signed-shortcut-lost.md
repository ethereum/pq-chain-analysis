---
id: oftupgradeable-fb5101d8-signed-shortcut-lost
format: 2
title: OFTU holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  name: OFTUpgradeable
  code: bytecode
  code_url: https://etherscan.io/address/0xfb5101d8f0dfa0a27db4087bb8549ae373614559#code
  proxy_of: '0xb7cc3fad47fbba2c4624e86260587b80a9f371d8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7b1ec44d7e4735ea3fd38e868257f852ef9e45f8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve and delegate by direct call, not by signature.
evidence_level: bytecode
checks:
- id: name
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  fn: name()(string)
  is: OFTUpgradeable
  says: name() returns OFTUpgradeable
  for:
  - name
- id: permit-sel
  selector: '0xb7cc3fad47fbba2c4624e86260587b80a9f371d8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit selector
  for:
  - what
- id: dbs-sel
  selector: '0xb7cc3fad47fbba2c4624e86260587b80a9f371d8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the delegateBySig selector
  for:
  - what
- id: ecr
  bytecode: '0xb7cc3fad47fbba2c4624e86260587b80a9f371d8'
  has: 6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: no-1271
  selector: '0xb7cc3fad47fbba2c4624e86260587b80a9f371d8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not hold the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xb7cc3fad47fbba2c4624e86260587b80a9f371d8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code does not hold the legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd505accf0000000000000000000000003128e2c1a564ad1270ef2782c3785fe4833323bd00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6816640f6a20d61b097c3fb60d2b3696e38222e732a34b7eba04517a85fb2a33013c8aa34d473b9fb3b3934201539311dc7b4e300f84c8039425c6e04d9a8299'
  is: 0x
  says: a permit signed with ECDSA by owner 0x3128e2c1a564ad1270ef2782c3785fe4833323bd succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000123400000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6816640f6a20d61b097c3fb60d2b3696e38222e732a34b7eba04517a85fb2a33013c8aa34d473b9fb3b3934201539311dc7b4e300f84c8039425c6e04d9a8299'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner reverts: the recovered address must equal the owner'
  for:
  - evidence-1
  - what
- id: dbs-ok
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xc3cda52000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c0c19d14708e288b93219b08dcc33857aec902329eb39d2d50772ab6fb867637a69ba5372187f32a8a018ec0a8bce96d4a25fb9fbd2777a64d782c62230e9f04a'
  is: 0x
  says: a delegateBySig signed with ECDSA succeeds at the block
  for:
  - what
- id: approve-call
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  from: '0x6c5ccf33eedef09cf522a324545aba4c2a18822d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  is: 'true'
  says: approve by direct call from the holder returns true
  for:
  - action
  - justification
  - what
- id: delegate-call
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  from: '0x6c5ccf33eedef09cf522a324545aba4c2a18822d'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  is: 0x
  says: delegate by direct call from the holder succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  fn: totalSupply()(uint256)
  is: '500000000000000000'
  says: totalSupply() is 0.5 tokens of 18 decimals
  for:
  - evidence-2
- id: own-bal
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c5ccf33eedef09cf522a324545aba4c2a18822d'
  is: '500000000000000000'
  says: the owner's account holds the whole supply
  for:
  - evidence-2
- id: own-code
  code: '0x6c5ccf33eedef09cf522a324545aba4c2a18822d'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
- id: owner
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  fn: owner()(address)
  is: '0x6c5ccf33eedef09cf522a324545aba4c2a18822d'
  says: owner() returns 0x6c5ccf33eedef09cf522a324545aba4c2a18822d
  for:
  - evidence-2
- id: padmin-owner
  call: '0x7b1ec44d7e4735ea3fd38e868257f852ef9e45f8'
  fn: owner()(address)
  is: '0x6c5ccf33eedef09cf522a324545aba4c2a18822d'
  says: the proxy admin contract's owner is the same account
  for:
  - evidence-2
- id: paused
  call: '0xfb5101d8f0dfa0a27db4087bb8549ae373614559'
  fn: paused()(bool)
  is: 'false'
  says: paused() returns false at the block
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
- who: r-fb5101d8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (proxy or token in use behind a removed row): ECDSA-only signed path beside a direct
    call, a migration notice, INFORMATIONAL (was LOW). Author and refuter agree.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "36e99e11f2c15ce18704da0ed25a89175a03cb27791dccc0cc75e9de3a3549ef"
related: []
---

## What happens

This OFTUpgradeable token lets a holder approve a spender by permit and delegate votes by signature, and checks both only with ECDSA. A holder whose account takes real code loses both; approve and delegate by direct call still work, and an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xb7cc3fad47fbba2c4624e86260587b80a9f371d8#code) accepts a valid permit and rejects one whose ECDSA-recovered signer is not the owner; it has no ERC-1271 check.
- [The owner's account](https://etherscan.io/address/0x6c5ccf33eedef09cf522a324545aba4c2a18822d), which has no code, holds the whole 0.5 OFTU supply and owns the proxy's admin contract.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation 0xb7cc3fad47fbba2c4624e86260587b80a9f371d8 is unverified. Its code is an ERC-20 with OpenZeppelin v4 permit and votes (the revert strings 'ERC20Permit: invalid signature', 'ERC20Votes: signature expired' are in it). permit (d505accf) checks the deadline, builds the EIP-712 digest (the domain separator matches name OFTUpgradeable, version 1, chain 1, this address) with the owner's nonce, recovers through the ecrecover precompile with all remaining gas (PUSH1 1 ... GAS STATICCALL) and reverts 'ERC20Permit: invalid signature' when the recovered address is not the owner. A permit signed by a fresh key succeeds in a call at the block; the same signature for another owner reverts. delegateBySig (c3cda520) recovers the signer the same way; a valid one succeeds at the block. Nothing asks the owner's code. Under EIP-8151 a holder whose account takes real code recovers nothing, so both signed paths fail for it; approve (095ea7b3) and delegate (5c19a95c) by direct call succeed at the block. The guards on permit are the deadline, the nonce and the signature; paused() returns false at the block and a permit call goes through. owner() and the ProxyAdmin's owner are the same account without code, which holds the whole supply of 0.5 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: neither 1626ba7e nor 20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the one precompile call forwards GAS, no constant.
- Ruled out: a rated finding: the signature is checked in the same call that approves or delegates; no other party relies on it later, and the same acts stay open by direct call.
- Ruled out: a closed path: a valid permit and a valid delegateBySig succeed in calls at the block.
- Ruled out: the implementation address as a card of its own: it was removed as not in use alone; this proxy is the address users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
