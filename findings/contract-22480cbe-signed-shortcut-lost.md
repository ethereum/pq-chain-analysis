---
id: contract-22480cbe-signed-shortcut-lost
format: 2
title: Burn token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Permit checks only ECDSA; a holder with real code loses it but can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22480cbe713d4ff245af0ab7d25ea120dc167845'
  code: bytecode
  code_url: https://etherscan.io/address/0x22480cbe713d4ff245af0ab7d25ea120dc167845#code
  proxy_of: '0xa758699af2d7d2ea620e17f61ae03146081aa287'
  copies: 6
  family: 72ccdb0ca8473a97f0cd163ae8f3d2bc
  upgradeable: 'yes'
  admin: '0x019817ad02a31b990433542097be29d97613e8cb'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; permit stops working for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x22480cbe713d4ff245af0ab7d25ea120dc167845'
  fn: name()(string)
  is: Burn
  says: the token's name read on chain is Burn
  for:
  - what
- id: permit
  selector: '0xa758699af2d7d2ea620e17f61ae03146081aa287'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - action
  - what
- id: approve
  selector: '0xa758699af2d7d2ea620e17f61ae03146081aa287'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: ecrecover
  bytecode: '0xa758699af2d7d2ea620e17f61ae03146081aa287'
  has: 60208060805f60015afa
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xa758699af2d7d2ea620e17f61ae03146081aa287'
  has: 93853d510361066957
  says: the recovered address is compared with the owner, and a mismatch jumps to the InvalidPermit revert
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xa758699af2d7d2ea620e17f61ae03146081aa287'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22480cbe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1967 proxy of the Burn (BURNSTR) token; its implementation 0xa758699a is unverified, so the
    card is read from bytecode and stays a candidate. permit calls the ecrecover precompile with all gas and reverts
    with InvalidPermit unless the result is the owner; no ERC-1271 selector; approve is present for the direct path.
    A signed shortcut only: PQ-19, re-rated LOW to INFORMATIONAL as a migration notice. Fix: holders moving to real
    code call approve directly. Author and refuter agree (the refuter ran approve and a bad-signature permit at
    the block); no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit calls ecrecover at 0x622, subtracts owner from mload(returndatasize) and jumps to 0x669, which reverts InvalidPermit (0xddafbaef); approve selector present, no 1626ba7e/20c13b0b"
  claims: "aeaf0b9cc5039df6b4d348ee61b4a97527f91171052fe4008972c85f9a908dc2"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit calls the ecrecover precompile with all gas and reverts InvalidPermit unless the result equals the owner (ecrecover, compare) with no ERC-1271 selector; approve present"
  claims: "aeaf0b9cc5039df6b4d348ee61b4a97527f91171052fe4008972c85f9a908dc2"
related: []
---

## What happens

The Burn token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Permit accepts only the holder's recovered key, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The [token's code](https://etherscan.io/address/0xa758699af2d7d2ea620e17f61ae03146081aa287#code) recovers the permit signer with ECDSA and reverts unless it is the holder.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation (Solady-style ERC20). permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (bytes 60208060805f60015afa), then compares the returned word with the owner argument and reverts with InvalidPermit (0xddafbaef) if they differ. Under EIP-8151 the precompile returns nothing for a signer with real code, so the compared word is not the owner and permit reverts. approve (0x095ea7b3) sets the caller's allowance without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the call passes GAS, all remaining gas.
- Ruled out: a replay failing under EIP-8151 alone: the dossier lists no replays and no recoveries for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
