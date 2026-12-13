---
id: contract-38bb37bc-signed-shortcut-lost
format: 2
title: Token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit fails only for a holder whose account takes real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  code: bytecode
  code_url: https://etherscan.io/address/0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call, not permit, before moving their accounts to real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  fn: name()(string)
  is: SY-testUSDD-3CRV
  says: the token's name on chain
  for:
  - what
- id: supply
  call: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  fn: totalSupply()(uint256)
  is: '69386091811514778327'
  says: the token has holders at the block
  for:
  - notes
- id: permitsel
  selector: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has EIP-2612 permit
  for:
  - evidence-1
- id: typehash
  bytecode: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - justification
  - what
- id: cmp
  bytecode: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  has: 896001600160a01b0316816001600160a01b03161461173d5760405162461bcd60e51b815260206004820152601e60248201527f45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'permit compares the recovered address with the owner and reverts with ERC20Permit: invalid signature otherwise'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 0x01 with all remaining gas
  for:
  - notes
- id: approve
  selector: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38bb37bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SY-testUSDD-3CRV, an unverified test token at its own address (no proxy) whose OpenZeppelin-style
    permit accepts only an ECDSA signature equal to the owner, with no ERC-1271 selector; approve still works. Kept
    as an INFORMATIONAL PQ-19 migration notice on bytecode evidence, a candidate; whose stays empty. The refuter
    agreed and re-ran permit with a bad signature; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Permit-requires-owner claim settled: cmp check shows revert 'ERC20Permit: invalid signature' unless recovered equals owner, approve present and no 1626ba7e, fitting PQ-19."
  claims: "643e5538dfb4587cc1fdb8f1bc1cec77fec1afc9852376f4b946c05f75c703e0"
related: []
---

## What happens

The SY-testUSDD-3CRV token lets a holder approve a spender with a signed permit, which it accepts only when the recovered address is the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- The [contract code](https://etherscan.io/address/0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694#code) holds permit, which reverts with "ERC20Permit: invalid signature" unless the recovered signer is the owner.
- The same [contract code](https://etherscan.io/address/0x38bb37bc4f871b1485ab5fdfa75c42ba09fb2694#code) has approve and no ERC-1271 call for owners with code.

## Reviewer notes

### Mechanism

Unverified bytecode. permit (0xd505accf) checks the deadline ("ERC20Permit: expired deadline"), hashes the EIP-2612 Permit typehash (PUSH32 at 0x1643) with the owner's nonce, builds the EIP-712 digest, and calls ECDSA recover (jump 0x27af), which staticcalls precompile 0x01 with all remaining gas (GAS STATICCALL at 0x346a). At 0x16dd-0x16f5 it compares the recovered address with the owner argument (EQ) and otherwise reverts with "ERC20Permit: invalid signature". This is the OpenZeppelin ERC20Permit layout. No ERC-1271 selector (0x1626ba7e or 0x20c13b0b) appears in the code. approve (0x095ea7b3) is present for the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at 0x346a), so nothing breaks with nobody migrating.
- Ruled out: An ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: A proxy or implementation-only address: the tool reads no proxy, and the token has a non-zero total supply at the block.
- Ruled out: Copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
