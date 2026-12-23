---
id: contract-0fdf9b98-signed-shortcut-lost
format: 2
title: Tradex LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  code: bytecode
  code_url: https://etherscan.io/address/0x0fdf9b989220a1f5c23a99882b57ee997e5656e7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig-msg
  bytecode: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  has: 54726145786368616e67653a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''TraExchange: INVALID_SIGNATURE'' that permit uses when the recovered address
    is not the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  has: 604051602081039080840390855afa
  says: the code makes the recovery's static call, forwarding all gas
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  fn: name()(string)
  is: Tradex LPs
  says: the token's name is Tradex LPs
  for:
  - what
- id: supply
  call: '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  fn: totalSupply()(uint256)
  is: '931618344684130830'
  says: 'the LP token has a supply at this address: it is in use here'
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0fdf9b989220a1f5c23a99882b57ee997e5656e7'
  is: '6964089993530745'
  says: the pair holds WETH as its reserve
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0fdf9b98, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style pair (Tradex LPs); read from bytecode, so the card stays a candidate.
    permit requires the recovered signer to be the owner (TraExchange: INVALID_SIGNATURE), forwards all gas to the
    recovery and has no ERC-1271 path; approve stays open. A signed shortcut only: PQ-19, re-rated LOW to INFORMATIONAL.
    Fix: holders moving to real code approve directly. Author and refuter agree; whose left empty (holders need
    logs); no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit with a non-matching signature reverts 'TraExchange: INVALID_SIGNATURE' on the node, no 1626ba7e/20c13b0b in code, and approve returns true for a plain caller"
  claims: "6295dfa168ca554a38e86bf90d204f4bac37a6403d37eb049a3928f8381318c4"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs recovered==owner with all gas to the recovery and no ERC-1271 selector (bytecode reads), approve and the 2022-style usage re-read ok; in use at the block"
  claims: "6295dfa168ca554a38e86bf90d204f4bac37a6403d37eb049a3928f8381318c4"
related: []
---

## What happens

This Tradex LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0fdf9b989220a1f5c23a99882b57ee997e5656e7#code) recovers the signer with ECDSA and reverts with an invalid-signature error unless it is the holder; the code never asks the account.
- [approve](https://etherscan.io/address/0x0fdf9b989220a1f5c23a99882b57ee997e5656e7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified. Its selectors match a Uniswap V2 pair (factory, token0, token1, getReserves, mint, burn, swap, skim, sync, permit). A decompilation of permit (0xd505accf) shows: deadline check, nonce increment, EIP-712 digest, a static call to the ecrecover precompile that forwards all gas, then two requires with the message 'TraExchange: INVALID_SIGNATURE': the recovered address is non-zero and equals the owner argument; then the allowance is set and Approval emitted. approve (0x095ea7b3) sets msg.sender's allowance directly. Neither isValidSignature selector is in the code, so a holder whose account has real code gets no address from the recovery under EIP-8151 and its permit reverts; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the only static call of the recovery's shape passes GAS (bytecode sequence 604051602081039080840390855afa), and the code has no 3000-gas constant.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an unused address: totalSupply is 931,618,344,684,130,830 base units and the pair holds 6,964,089,993,530,745 wei of WETH, equal to its reserve0.
- Ruled out: another signed function: the decompilation shows one recovery, in permit.
- Ruled out: whose: the WETH is the pool's reserve, owned by LP holders; who holds the LP tokens needs logs, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
