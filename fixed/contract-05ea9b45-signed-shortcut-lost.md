---
id: contract-05ea9b45-signed-shortcut-lost
format: 2
title: Tender MATIC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit stops accepting holders whose accounts take real code; they can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05ea9b454677a383fc41c911298389cf188aabad'
  code: bytecode
  code_url: https://etherscan.io/address/0x05ea9b454677a383fc41c911298389cf188aabad#code
  copies: 35
  family: 3581f897af67b7ed73e376b3de794f82
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve from their own account before moving it to real code; their permit signatures
  stop counting.
evidence_level: source
checks:
- id: clone
  bytecode: '0x05ea9b454677a383fc41c911298389cf188aabad'
  has: 8acd955cb1073f018d0737708e258ccf3f6ba824
  says: the clone's code delegates to the Tenderizer implementation 0x8acd955c
  for:
  - what
- id: name
  call: '0x05ea9b454677a383fc41c911298389cf188aabad'
  fn: name()(string)
  is: tender MATIC-0x3f4ce357b9d61d3b904492b8b5abc69c6c693720
  says: the clone is the tender MATIC token for validator 0x3f4ce357
  for:
  - what
- id: supply
  call: '0x05ea9b454677a383fc41c911298389cf188aabad'
  fn: totalSupply()(uint256)
  is: '15790722990502417471262'
  says: holders hold about 15,790 tMATIC at the block
  for:
  - whose
- id: permit-rec
  source: '0x8acd955cb1073f018d0737708e258ccf3f6ba824'
  file: src/tendertoken/TToken.sol
  line: 208
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x8acd955cb1073f018d0737708e258ccf3f6ba824'
  file: src/tendertoken/TToken.sol
  line: 221
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) revert InvalidSignature();
  says: permit requires the recovered address to be the owner, with no other path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x8acd955cb1073f018d0737708e258ccf3f6ba824'
  file: src/tendertoken/TToken.sol
  lines:
  - 114
  - 116
  has: $.allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-mint
  source: '0x8acd955cb1073f018d0737708e258ccf3f6ba824'
  file: src/tenderizer/Tenderizer.sol
  lines:
  - 76
  - 87
  has: if ((shares = _mint(receiver, staked)) == 0) revert InsufficientAssets();
  says: tTokens are minted to depositors for the MATIC they stake
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-05ea9b45, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; tender MATIC clone permit (TToken.sol 202-227) is ECDSA only, approve
    direct; live, about 15,790 tMATIC. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TToken permit (lines 202-227) ECDSA vs owner, approve direct; clone delegates to verified Tenderizer; live supply"
  claims: "cc15d6c1d8ddf3c4d4d0705bb60b0fbec1a78032ce3034a93278914176ca7a0c"
related: []
---

## What happens

This tender MATIC token lets a holder approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x8acd955cb1073f018d0737708e258ccf3f6ba824#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x8acd955cb1073f018d0737708e258ccf3f6ba824#code) lets a holder set an allowance by calling the token directly.

## Reviewer notes

### Mechanism

The address is a 98-byte clone with immutable args that delegates every call to the Tenderizer implementation 0x8acd955c (constant in its code), with MATIC as asset and validator 0x3f4ce357. permit (TToken.sol lines 190-227) reverts if the deadline passed, recovers the signer of the EIP-712 Permit digest with ecrecover (line 208), reverts unless it equals owner (line 221) and sets the allowance. The only guards are the deadline and the nonce; there is no pause. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; approve (lines 114-121) sets the same allowance for msg.sender without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 190-227).
- Ruled out: a closed or unused address: the clone reports a total supply of about 15,790 tMATIC at the block, so holders exist.
- Ruled out: selfPermit and selfPermitIfNecessary call permit on other tokens; they recover nothing here.
- Ruled out: unused implementation: this address is a clone with its own state, not the implementation; the 34 other clones are cards of their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
