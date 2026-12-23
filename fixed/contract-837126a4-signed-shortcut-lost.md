---
id: contract-837126a4-signed-shortcut-lost
format: 2
title: Pool token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  code: decompiled
  code_url: code/0x7d35e6f44eabb852f6676f96d13a3cdea68bc9f58b278cebeecf8da994564467.sol
  copies: 16
  family: bc87483e612f47984029ca4b99d0fbab
  admin: '0x34629cd488b03ce42854c19d8cfafed2ba9723fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 348
impact: liveness
action: Before moving an account to real code, approve spenders of this pool token with approve instead of permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  fn: name()(string)
  args: []
  is: Gyroscope ECLP USDC/USDT
  says: the token's on-chain name is Gyroscope ECLP USDC/USDT
  for:
  - what
- id: permit-sel
  selector: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: ecrecover
  bytecode: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  has: '600060018288888860405160008152602001604052604051808581526020'
  says: the permit path calls precompile 1 (ecrecover) with the digest, v, r and s
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  has: 6001600160a01b03821615801590611b2057508b6001600160a01b0316826001600160a01b031614
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6d6c5c0dd52cff7aa5f58ca9a855ac89abd7e627ba45ba8e70d72a80c5f9a3740f7e3536813cc748f36625c6b40c563aae538006491561f087abe2ddef614b8d'
  is: 0x
  says: a permit signed with ECDSA by the owner's key is accepted at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-bad
  call: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6d6c5c0dd52cff7aa5f58ca9a855ac89abd7e627ba45ba8e70d72a80c5f9a3740f7e3536813cc748f36625c6b40c563aae538006491561f087abe2ddef614b8d'
  reverts_with: BAL#504
  says: a signature that does not recover to the owner is refused with BAL#504
  for:
  - evidence-1
- id: approve-ok
  call: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000
  from: '0x2222222222222222222222222222222222222222'
  is: true
  says: a holder can set an allowance by calling approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  fn: totalSupply()(uint256)
  args: []
  is: 1000000
  says: the total supply is 1,000,000 wei
  for:
  - what
- id: zero-bal
  call: '0x837126a46682f08002513ca77788c926e0b6cbd6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000000
  says: the zero address holds the whole supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-837126a4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x837126a4 is a Gyroscope ECLP USDC/USDT Balancer V2 pool token (unverified; judged from bytecode
    and eth_call): permit recovers the owner with ecrecover only, with no ERC-1271 path, so a holder whose account
    takes real code loses permit; approve stays open and the pool is not paused. Only the zero address holds its
    1,000,000-wei minimum supply. PQ-19, INFORMATIONAL (re-rated from LOW), candidate. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ecrecover, requires the owner, no ERC-1271 (1626ba7e absent); valid permit ok, bad reverts BAL#504, approve ok: PQ-19 fits"
  claims: "5f69286a6a5840ef91d517fb2445af802c3aa12a4dd5140da0b84647d6939996"
related: []
---

## What happens

This Gyroscope ECLP USDC/USDT pool token accepts permit approvals signed with ECDSA by the holder, and offers approve as a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No one but the zero address holds the token at this block.

## Evidence

- The [code](https://etherscan.io/address/0x837126a46682f08002513ca77788c926e0b6cbd6#code) recovers the permit signer with ecrecover and requires it to equal the owner, else it reverts BAL#504.
- The [code](https://etherscan.io/address/0x837126a46682f08002513ca77788c926e0b6cbd6#code) has no ERC-1271 call; a valid ECDSA permit succeeds and a direct approve returns true at this block.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) builds the EIP-712 digest with the standard Permit typehash and the pool's domain separator, then STATICCALLs the ecrecover precompile (address 1) with all remaining gas (GAS opcode at 0x1ad4). At 0x1af8-0x1b1f it requires the recovered address to be non-zero and equal to the owner argument, and otherwise reverts with BAL#504 (Balancer's invalid-signature error). There is no ERC-1271 path. A permit signed by private key 1 (owner 0x7e5f...5bdf, nonce 0, spender 0x1111...1111, value 1000, deadline 99999999999) succeeds in an eth_call at the block; changing the value to 1001 reverts BAL#504. approve (0x095ea7b3) sets the caller's allowance directly. Total supply is 1,000,000 wei, all held by the zero address (Balancer's minimum BPT), so no holder has anything to approve at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, not a constant.
- Ruled out: a rechecked signature: a permit is used at once by its submitter, and the holder can always approve directly.
- Ruled out: the other STATICCALLs in the code go to the Balancer Vault and the rate provider after EXTCODESIZE checks, not to the precompile.
- Ruled out: the 15 other addresses with this code are not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
