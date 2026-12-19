---
id: contract-23758628-signed-shortcut-lost
format: 2
title: SQUID holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  code: bytecode
  code_url: https://etherscan.io/address/0x2375862829b71bb7be6ac414f040f5e70d172261#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts run real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - what
- id: recover
  bytecode: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  has: 6020604051602081039080840390855afa158015
  says: the permit path makes a STATICCALL for the recovery with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  call: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x8e0083d8c1d6b2ed30df5efbff48ceb8047da10b7419e519f6cb08400b134056'
  - '0x635ef8b9dc50dac7a34c5579ad16bb5241e996b440c83343571726ab67f65f73'
  reverts_with: '0x4b800e46000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: a valid permit signature by another key than the holder's reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b40aba29c479c54c924f94e7894dd0ba283fef5fe513297ae004f2c36db87ead63fe3f08f5a2d0c6a7ed2fe2a0442e2db0f93b913de737594d5c030ac508bf99c'
  is: ''
  says: a permit signed by the holder's own key succeeds at the block
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  has: 1626ba7e
  absent: true
  says: the token never asks a holder's code through ERC-1271
  for:
  - what
- id: approve
  call: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bridge
  call: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  fn: bridge()(address)
  is: '0x34C0bD5877A5Ee7099D0f5688D65F4bB9158BDE2'
  says: the token names a bridge as its minter
  for:
  - what
- id: supply
  call: '0x2375862829b71bb7be6ac414f040f5e70d172261'
  fn: totalSupply()(uint256)
  is: '1394756196502350217186120'
  says: about 1.39 million SQUID are in circulation at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-23758628, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; bridged SQUID token permit is ECDSA only (OZ v5 errors), approve
    direct; live (test permit succeeds). Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit: mismatch reverts, valid test permit succeeds (live), no 1271; approve direct; supply 1.39M SQUID"
  claims: "336706f213074b75a7a386bf485e08cf36253e96f5742c7cf50c6dc9b83a9fb8"
related: []
---

## What happens

This bridged token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. About 1.39 million SQUID are in circulation at the block.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2375862829b71bb7be6ac414f040f5e70d172261#code) runs a permit that rejects a signature not recovering the holder, and has a direct approve.

## Reviewer notes

### Mechanism

Unverified code (9,235 bytes) of an Optimism-style mintable ERC-20 with permit: name 'Leviathan Points', symbol SQUID, version 1.3.0, bridge 0x34c0bd5877a5ee7099d0f5688d65f4bb9158bde2, remote token 0x6e58089d8e8f664823d26454f49a5a0f2ff697fe; only the bridge mints and burns. permit (0xd505accf) hashes the EIP-712 Permit message, calls the ecrecover precompile by STATICCALL with all remaining gas (GAS), reverts ECDSAInvalidSignature (0xf645eedf) when it returns zero and ERC2612InvalidSigner(signer, owner) (0x4b800e46) when the recovered address is not the owner, then sets the allowance. A permit signed by a test key for its own address succeeds in an eth_call at the block; the same key signing for another owner reverts ERC2612InvalidSigner. approve(address,uint256) sets the allowance for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile takes GAS, all remaining gas.
- Ruled out: a closed path: a correctly signed permit succeeds at the block, so permit is not paused or disabled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
