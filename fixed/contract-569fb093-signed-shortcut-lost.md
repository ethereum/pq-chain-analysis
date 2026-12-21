---
id: contract-569fb093-signed-shortcut-lost
format: 2
title: CCT token holders whose accounts take real code can no longer use permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x569fb093b5a3cd276ab748935ed31c709a8af8a8'
  code: bytecode
  code_url: https://etherscan.io/address/0x569fb093b5a3cd276ab748935ed31c709a8af8a8#code
  proxy_of: '0xcebead0f1c3e0ba6de1169fbfd65828b3570b107'
  copies: 4
  family: 54242e27377e0bcfdf9dff658aa5e320
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, or use permit before moving their accounts to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x569fb093b5a3cd276ab748935ed31c709a8af8a8'
  has: 363d3d373d3d3d363d73cebead0f1c3e0ba6de1169fbfd65828b3570b1075af4
  says: the address is a minimal clone that delegates every call to 0xcebead0f…b107
  for:
  - evidence-1
- id: name
  call: '0x569fb093b5a3cd276ab748935ed31c709a8af8a8'
  fn: name()(string)
  is: Campaign Champion Token
  says: the token's on-chain name
  for:
  - what
- id: permit-sel
  selector: '0xcebead0f1c3e0ba6de1169fbfd65828b3570b107'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0xcebead0f1c3e0ba6de1169fbfd65828b3570b107'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xcebead0f1c3e0ba6de1169fbfd65828b3570b107'
  has: 73ffffffffffffffffffffffffffffffffffffffff8116158015906114f557508973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must be nonzero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xcebead0f1c3e0ba6de1169fbfd65828b3570b107'
  has: 494e56414c49445f5349474e4154555245
  says: otherwise permit reverts with INVALID_SIGNATURE
  for:
  - what
- id: approve-sel
  selector: '0xcebead0f1c3e0ba6de1169fbfd65828b3570b107'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0x569fb093b5a3cd276ab748935ed31c709a8af8a8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can call approve directly, with no signature
  for:
  - action
  - justification
- id: supply
  call: '0x569fb093b5a3cd276ab748935ed31c709a8af8a8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27 units
  for:
  - what
- id: held
  call: '0x569fb093b5a3cd276ab748935ed31c709a8af8a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x569fb093b5a3cd276ab748935ed31c709a8af8a8'
  is: '1000000000000000000000000000'
  says: the contract itself holds the whole supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-569fb093, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Minimal clone of unverified Campaign Champion Token (CCT) code. Its permit recovers the owner
    with ecrecover, forwarding all gas, with no ERC-1271 path; approve by a direct call stays open. A migration
    notice (PQ-19, INFORMATIONAL, was LOW). Judged from bytecode, so the card stays a candidate. Refuter agreed;
    no corrections.'
- who: "reader-52"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit needs ecrecover==owner with no ERC-1271 branch (recover, match, invalid) while approve-call shows the direct path; all checks ok at block 26438999, fitting PQ-19"
  claims: "9c2f44245aa815a8da0d7d815cc21a6f11ea13fd4e07152cd909d97c90a52cb5"
related: []
---

## What happens

Campaign Champion Token (CCT) grants an allowance by an ECDSA-signed permit or by a direct approve call. Permit reverts unless the recovered signer is the owner, so a holder whose account takes real code loses it; EIP-7702 delegation still works. The contract holds its whole supply.

## Evidence

- The [clone](https://etherscan.io/address/0x569fb093b5a3cd276ab748935ed31c709a8af8a8) runs [unverified code](https://etherscan.io/address/0xcebead0f1c3e0ba6de1169fbfd65828b3570b107#code) whose permit calls ecrecover and requires the owner.

## Reviewer notes

### Mechanism

The address is a minimal clone (45 bytes) of 0xcebead0f…b107. In that code, permit (selector 0xd505accf, body at 0x11c7) reverts EXPIRED past the deadline, builds the EIP-712 digest, then STATICCALLs address 0x01 with all remaining gas (0x1453-0x1469). It requires the returned address to be nonzero and equal to the owner argument (0x14a6-0x14f4), else it reverts INVALID_SIGNATURE, then writes the allowance. There is no ERC-1271 branch. approve (0x095ea7b3) is a direct-call path; an eth_call of approve from a random account returns true. Under EIP-8151 ecrecover returns nothing for an owner with real code, so its permit reverts; nothing breaks with nobody migrating, and the call forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to 0x01 passes GAS (all remaining gas), so the new price breaks nothing by itself.
- Ruled out: an ERC-1271 path for owners with code: the permit body between 0x11c7 and 0x155b has only the ecrecover comparison.
- Ruled out: the code's second STATICCALL (0x1e00) calls selector 0xdf65845a on the referrer storage contract, not a recovery.
- Ruled out: other addresses: the study counts 4 addresses with this code; each copy in use is its own row. This card is about 0x569fb093 alone.
- Ruled out: a replay: the dossier lists no replays and no recoveries for this code, and the address had no calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
