---
id: contract-3cd06b00-signed-shortcut-lost
format: 2
title: METRA token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only gasless approval by permit stops for a holder with real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cd06b0010feba4216b85b4477125cac1e708de0'
  code: bytecode
  code_url: https://etherscan.io/address/0x3cd06b0010feba4216b85b4477125cac1e708de0#code
  proxy_of: '0x8d8a6dc11aff257cb940a44cc15b129174d07b63'
  copies: 2
  family: b95842a497681d87aae846bcb4ef94f2
  upgradeable: 'yes'
  admin: '0x4464a10f26991bf109599513bd7bdfe061a9b4cd'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call before their accounts take real code; permit stops
  working then.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x3cd06b0010feba4216b85b4477125cac1e708de0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8d8a6dc11aff257cb940a44cc15b129174d07b63'
  says: the proxy runs the implementation at 0x8d8a6dc1
  for:
  - notes
- id: name
  call: '0x3cd06b0010feba4216b85b4477125cac1e708de0'
  fn: name()(string)
  is: METRA
  says: the token at this address is named METRA
  for:
  - what
- id: permit-sel
  selector: '0x8d8a6dc11aff257cb940a44cc15b129174d07b63'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has an EIP-2612 permit function
  for:
  - justification
  - what
- id: permit-cmp
  bytecode: '0x8d8a6dc11aff257cb940a44cc15b129174d07b63'
  has: 0160a01b0316146117a95760405162461bcd60e51b815260206004820152601e60248201527f45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'permit compares the recovered address with the owner and reverts with ''ERC20Permit: invalid signature''
    when they differ'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-call
  bytecode: '0x8d8a6dc11aff257cb940a44cc15b129174d07b63'
  has: 60019060a0016020604051602081039080840390855afa15801561286357
  says: the recover routine calls precompile 0x01 with STATICCALL and all remaining gas
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x8d8a6dc11aff257cb940a44cc15b129174d07b63'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x8d8a6dc11aff257cb940a44cc15b129174d07b63'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cd06b00, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The METRA token, an EIP-1967 proxy to unverified code whose only ECDSA recovery is an EIP-2612 permit
    compared with the owner, with no ERC-1271 path; approve still works. Kept as an INFORMATIONAL PQ-19 migration
    notice on bytecode evidence, a candidate; whose stays empty. evolveWithPermit calls another token''s permit,
    not this contract''s check. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Node checks settle it: permit 0xd505accf reverts 'ERC20Permit: invalid signature' unless recovered==owner, direct approve 0x095ea7b3 present, no 1626ba7e \u2014 PQ-19 fits"
  claims: "f07c8240e47efa5b873c37bf2813381f86309881d888bf4680ed8e0396ed87b7"
related: []
---

## What happens

The METRA token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The same holder can still call approve directly.

## Evidence

- The [token's code](https://etherscan.io/address/0x8d8a6dc11aff257cb940a44cc15b129174d07b63#code) recovers the permit signer and reverts with "ERC20Permit: invalid signature" unless it equals the owner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation 0x8d8a6dc1 is unverified. permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest from the domain separator and the owner's nonce, and calls the ECDSA recover routine at 0x26f0 (call site at 0x1742). That routine checks s and v and calls precompile 0x01 with STATICCALL forwarding all gas (0x2851 GAS, 0x2852 STATICCALL). Back in permit, the recovered address is compared with the owner argument (EQ at 0x175d); on mismatch it reverts with 'ERC20Permit: invalid signature', otherwise it calls the approve routine. The recover routine has no other caller in the code. approve (0x095ea7b3) sets the allowance for msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas (GAS before STATICCALL), so the higher price alone breaks nothing.
- Ruled out: an ERC-1271 path for owners with real code: permit compares the recovered address with the owner and has no other branch; the ERC-1271 selectors 0x1626ba7e and 0x20c13b0b do not appear in the code.
- Ruled out: another signed path: the ECDSA recover routine at 0x26f0 has one call site (0x1742), in permit's body after its deadline check.
- Ruled out: the second address of the code family is not named in the dossier and was not read; this card is about this proxy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
