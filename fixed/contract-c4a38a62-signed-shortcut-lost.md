---
id: contract-c4a38a62-signed-shortcut-lost
format: 2
title: YT SY-testETH token's permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit works until a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  code: bytecode
  code_url: https://etherscan.io/address/0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195#code
  copies: 4
  family: 947100bdbca8539276de293cd7188d7c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; their permit signatures stop counting
  then.
evidence_level: bytecode
checks:
- id: name
  call: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  fn: name()(string)
  is: YT SY-testETH 30MAR2023
  says: the token's name on chain
  for:
  - what
- id: expired
  call: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  fn: isExpired()(bool)
  is: true
  says: the token is past its expiry
  for:
  - what
- id: expiry
  call: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  fn: expiry()(uint256)
  is: 1680134400
  says: expiry is 2023-03-30 00:00 UTC
  for:
  - notes
- id: supply
  call: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  fn: totalSupply()(uint256)
  is: 142937184264602157
  says: about 0.143 tokens are outstanding
  for:
  - notes
- id: permit-ok
  call: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c5ec1f295de5852e2d858d2938d972f1084bdf3b596a99ebab9864cfa8cdd402a7924070babe254f1f22e6d1f47a5a87f2e7565b2acfb246af2d8f7e274671d68'
  is: 0x
  says: a permit signed with ECDSA by the owner named in the call is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c5ec1f295de5852e2d858d2938d972f1084bdf3b596a99ebab9864cfa8cdd402a7924070babe254f1f22e6d1f47a5a87f2e7565b2acfb246af2d8f7e274671d68'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the recovered signer must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: str-permit
  bytecode: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code holds the OpenZeppelin permit revert string
  for:
  - evidence-1
- id: no-1271
  selector: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder sets an allowance by calling approve directly, with no signature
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
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c4a38a62, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0xc4a38a62 is the unverified, expired Pendle yield token ''YT SY-testETH
    30MAR2023'' (about 0.143 outstanding, holds nothing) whose permit recovers the owner with ECDSA and has no ERC-1271
    path; simulated permits show a valid owner signature passes and the same signature naming another owner fails.
    A holder whose account takes real code loses permit but can still call approve: PQ-19, INFORMATIONAL, liveness.
    Bytecode evidence only, so it stays a candidate; project and whose are left empty. The refuter agreed with no
    objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and must equal owner (permit-ok passes, wrong owner reverts 'ERC20Permit: invalid signature'), no isValidSignature, and approve works directly"
  claims: "7839c446d781378a57a1e493ce858cbc7ec92ae189aa7b59d7d121ccbfd5471d"
related: []
---

## What happens

This yield token (YT SY-testETH, expired on 30 March 2023) accepts an ECDSA permit signed by the holder, beside a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working.

## Evidence

- A permit call with a valid signature passes, and the same signature for another owner reverts with "ERC20Permit: invalid signature" ([bytecode](https://etherscan.io/address/0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195#code)).
- The [code](https://etherscan.io/address/0xc4a38a6236b2bcf4f4b25690b4b5f770ad8b1195#code) has no ERC-1271 check, so a signer with real code is never asked.

## Reviewer notes

### Mechanism

Unverified bytecode with OpenZeppelin ERC20Permit strings. permit (0xd505accf) builds the EIP-712 digest with the contract's DOMAIN_SEPARATOR, recovers the signer with ecrecover and requires it to equal owner, else reverts "ERC20Permit: invalid signature". Simulated at the block: a permit signed by the well-known test key 1 for its own address passes; the same calldata with owner 0x..03 reverts with that reason. approve (0x095ea7b3) sets the caller's allowance with no signature, so a holder with real code keeps the direct path. The token expired at 1680134400 (isExpired true); totalSupply is 142937184264602157 (about 0.143 YT), so some holders remain.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: proxy or upgrade: the tool found no proxy slot and no DELEGATECALL; the token cannot change.
- Ruled out: a rated issue: every STATICCALL in the code is preceded by GAS, so the recovery gets all remaining gas and no fixed amount; no replay is listed for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
