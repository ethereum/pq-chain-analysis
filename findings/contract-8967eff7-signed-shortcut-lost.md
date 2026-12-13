---
id: contract-8967eff7-signed-shortcut-lost
format: 2
title: Expired Pendle market LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an LP holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  code: bytecode
  code_url: https://etherscan.io/address/0x8967eff7fd95491573576534ed24bd9f5e89feb2#code
  copies: 4
  family: 3897001dce3b45f721612ca75be3b69f
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call, not by a signed
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: name()(string)
  args: []
  is: Pendle Market
  says: the token's name is Pendle Market
  for:
  - what
- id: symbol
  call: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: symbol()(string)
  args: []
  is: PENDLE-LPT
  says: the token's symbol is PENDLE-LPT
  for:
  - what
- id: sy
  call: '0xaa7495dcbe99a8dbd0cfa8b27b95f77565a077c8'
  fn: symbol()(string)
  args: []
  is: SY-testETH
  says: the market's SY token (first of readTokens) is SY-testETH
  for:
  - what
- id: expiry
  call: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: expiry()(uint256)
  args: []
  is: '1680134400'
  says: the market's expiry is 1680134400, 2023-03-30
  for:
  - evidence-2
  - what
- id: expired
  call: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: isExpired()(bool)
  args: []
  is: 'true'
  says: the market is expired at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: totalSupply()(uint256)
  args: []
  is: '95757439408998951'
  says: the LP supply is 95,757,439,408,998,951 wei, about 0.096 tokens
  for:
  - what
- id: permit-sel
  selector: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - justification
  - what
- id: permit-err
  bytecode: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ERC20Permit: invalid signature of permit''s recovered-owner check'
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas (PUSH1 0x01 ... GAS STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271-legacy
  selector: '0x8967eff7fd95491573576534ed24bd9f5e89feb2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an owner through legacy ERC-1271
  for:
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
- who: r-8967eff7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x8967eff7 is an unverified Pendle Market LP token (PENDLE-LPT, a testETH
    pool that expired on 2023-03-30, LP supply about 0.096) whose permit recovers the owner with ECDSA (OpenZeppelin
    tryRecover, all gas forwarded) and has no ERC-1271 path: a holder whose account takes real code loses permit
    but approve still works, so PQ-19, INFORMATIONAL, liveness. Bytecode evidence only, so it stays a candidate;
    project and whose are left empty because only name() says Pendle. The refuter agreed with no objections. No
    corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover with no ERC-1271 selector and approve remains (permit-sel, ecr, permit-err, no1271, approve-sel pass); name, expiry, supply match the node"
  claims: "1c4a7de5514848933f274412b04de9ca030dcf9ca5b1ee914f0cd7aededf8d13"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers to the named owner with no ERC-1271 selector beside it (permit-sel, permit-err, ecr, no1271, no1271-legacy), and the direct approve exists (approve-sel)"
  claims: "1c4a7de5514848933f274412b04de9ca030dcf9ca5b1ee914f0cd7aededf8d13"
related: []
---

## What happens

This unverified Pendle Market LP token for a testETH pool, expired since March 2023, lets a holder approve by signed permit. A holder whose account takes real code loses that path; approve still works, and an EIP-7702 delegation keeps permit working. Its LP supply is about 0.096 tokens.

## Evidence

- [Bytecode](https://etherscan.io/address/0x8967eff7fd95491573576534ed24bd9f5e89feb2#code) has permit, an ecrecover call and the ERC20Permit: invalid signature check on the recovered owner.
- [The market](https://etherscan.io/address/0x8967eff7fd95491573576534ed24bd9f5e89feb2) reports expiry 1680134400 (2023-03-30) and isExpired true.

## Reviewer notes

### Mechanism

The code is an OpenZeppelin-style ERC20Permit LP token of a Pendle market (name Pendle Market, symbol PENDLE-LPT; readTokens gives SY-testETH and PT-SY-testETH-30MAR2023). permit (d505accf) builds the EIP-712 digest and recovers the signer through ECDSA: the code calls the ecrecover precompile (PUSH1 0x01, all remaining gas via GAS, STATICCALL, at offset 0x2ffd-0x3013), then requires the signer to equal the owner argument, else it reverts with ERC20Permit: invalid signature. No ERC-1271 selector is in the code, so an owner with real code is never asked. approve (095ea7b3) sets the allowance directly from the holder. Under EIP-8151 a holder whose account takes real code recovers nothing, so permit fails for it while approve remains. The market expired on 2023-03-30; at the block its LP supply is 95,757,439,408,998,951 wei and it holds about 0.062 SY-testETH and 0.134 PT.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: fixed gas for ecrecover: the call forwards GAS, no constant amount.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a replay or real recoveries: the dossier has none, and no transaction called the address in the 90 days to the block.
- Ruled out: project slug: name() says Pendle Market, but nothing read here ties the factory 0x4d717868f4bd14ac8b29bb6361901e30ae05e340 to the Pendle team, so contract.project is left empty.
- Ruled out: copies: the row names 3 more addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
