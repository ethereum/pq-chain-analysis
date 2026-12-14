---
id: contract-347df5a4-signed-shortcut-lost
format: 2
title: Token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit; a direct approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x347df5a496e2af2d2636bebd700cdbbb377fe85a'
  code: bytecode
  code_url: https://etherscan.io/address/0x347df5a496e2af2d2636bebd700cdbbb377fe85a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a0be6d282e5e1f5351dfaf8ceb3e08812d571ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts take real code to call approve directly, as permit will refuse their signatures.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x347df5a496e2af2d2636bebd700cdbbb377fe85a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x347df5a496e2af2d2636bebd700cdbbb377fe85a'
  fn: approve(address,uint256)(bool)
  says: the code has the ERC-20 approve function
  for:
  - action
  - evidence-2
  - what
- id: recover
  bytecode: '0x347df5a496e2af2d2636bebd700cdbbb377fe85a'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit recovers the signer with a call to precompile 1 that forwards all gas
  for:
  - evidence-1
  - what
- id: signer-eq
  bytecode: '0x347df5a496e2af2d2636bebd700cdbbb377fe85a'
  has: 896001600160a01b0316816001600160a01b031614610c31576040516325c00723
  says: the recovered address must equal the owner argument, else ERC2612InvalidSigner reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x347df5a496e2af2d2636bebd700cdbbb377fe85a'
  has: 3361052b818585610c82
  says: approve passes the caller as owner to the same allowance setter permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x347df5a496e2af2d2636bebd700cdbbb377fe85a'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-347df5a4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit requires the recovered signer to equal the owner,
    with no ERC-1271 path, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the recovered signer to equal the owner (recover, signer-eq); approve direct (approve-direct); no ERC-1271 (no1271)"
  claims: "25bc0554adb32080a5e9472906eb7d80ff5d60f8a2eee44e03b1a90d6916b183"
related: []
---

## What happens

This token lets a holder approve a spender by a direct call or by an ECDSA-signed permit. A holder whose account takes real code can no longer use permit, and approve still works. An EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x347df5a496e2af2d2636bebd700cdbbb377fe85a#code) recovers the signer with ecrecover, reverts unless it is the owner, and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x347df5a496e2af2d2636bebd700cdbbb377fe85a#code) sets the allowance of the caller itself and takes no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode (an OpenZeppelin v5 style ERC20 with permit, burn, pause, Ownable and owner-only mint and rescue functions). permit (0xd505accf) jumps to 0x0b12: it reverts with ERC2612ExpiredSignature past the deadline, hashes the standard Permit type hash with the owner's nonce (mapping at slot 8, incremented), builds the EIP-712 digest and recovers it at 0x12f7 with a STATICCALL to the precompile at address 1 that forwards all remaining gas (GAS before STATICCALL). At 0x0bed-0x0c0e the recovered address is compared with the owner argument; a mismatch reverts with ERC2612InvalidSigner (0x4b800e46). On a match it calls the shared _approve at 0x0c82. approve (0x095ea7b3) reaches 0x051e, which passes CALLER to the same _approve at 0x0c82. Neither path reads the pause flag: _approve (0x10bd) checks only that owner and spender are non-zero, then stores the allowance and emits Approval.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the bytes 1626ba7e and 20c13b0b do not appear in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 at 0x12f7 forwards GAS, so EIP-8151's higher cost breaks nothing by itself.
- Ruled out: a pause guard on permit or approve: neither 0x0b12 nor _approve at 0x10bd reads the pause state; pausing affects transfers only.
- Ruled out: a not-in-use address: the dossier records 2 calls in the 90 days to the block, the last on 2026-11-08; no proxy or copy runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
