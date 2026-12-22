---
id: contract-dd6942bd-signed-shortcut-lost
format: 2
title: Polish token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the gasless permit is lost for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  code: bytecode
  code_url: https://etherscan.io/address/0xdd6942bda15c793a61d2c1efea56410881a94583#code
  copies: 2
  family: c6b1cd5a2ec6217ea5ec00c8f4b32a9c
  upgradeable: 'no'
  admin: '0x6669fd5545a6c0e0f3841d02facc437c762a5f7a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly with approve, not permit, once your account takes real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  data: '0xd505accf000000000000000000000000b049e6cdd4882202ab1db7fd07c83459304ddc7f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b3bfaaa7ec33c04a8f07fe83e18b35d4c422151409509840cf9bf17780d3622ca3ab84ce0c870230335f340efdd24a0f0c31579eada7584908365e6158e976e94'
  is: ''
  says: a correct permit signed by a fresh key (spender 0xdead, value 1) is accepted at the block
  for:
  - what
- id: permit-bad
  call: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  data: '0xd505accf000000000000000000000000b049e6cdd4882202ab1db7fd07c83459304ddc7f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b3bfaaa7ec33c04a8f07fe83e18b35d4c422151409509840cf9bf17780d3622ca3ab84ce0c870230335f340efdd24a0f0c31579eada7584908365e6158e976e94'
  reverts_with: '0x4b800e46'
  says: the same signature for another value recovers a different address and permit reverts with ERC2612InvalidSigner(recovered,
    owner)
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: approve
  call: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xb049e6cdd4882202ab1db7fd07c83459304ddc7f'
  is: true
  says: a holder can approve a spender by calling approve itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  fn: totalSupply()(uint256)
  is: '8000000000000000000000000000'
  says: the total supply is 8e27 units
  for:
  - whose
- id: owner-bal
  call: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6669fd5545a6c0e0f3841d02facc437c762a5f7a'
  is: '7999999999999999999999999998'
  says: the owner Safe holds all but 2 wei of the supply
  for:
  - whose
- id: owner
  call: '0xdd6942bda15c793a61d2c1efea56410881a94583'
  fn: owner()(address)
  is: '0x6669fd5545a6c0e0f3841d02facc437c762a5f7a'
  says: the token's owner is the Safe 0x6669…5f7a
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd6942bd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the owner Safe holds all but 2 wei of the supply, so the tokens at stake are the operator''s:
    whose should be operator, not users (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token: permit ECDSA-only and live; approve works. Refuter objected on whose: the owner
    Safe holds all but 2 wei of supply; corrected to operator with owner, supply and balance checks. PQ-19 INFORMATIONAL
    candidate.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified token: permit ECDSA-only, live; approve works; owner Safe holds all but 2 wei, so operator. Calls back each part; stays candidate. PQ-19 INFORMATIONAL."
  claims: "a1cd6caba3cba582a8bf45ba516a6b93167047069a127a4594084d5c56437f0a"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executed calls settle it: a valid permit succeeds (permit-ok) and a wrong one reverts ERC2612InvalidSigner (permit-bad); no ERC-1271 selector (no1271) and a direct approve works (approve)"
  claims: "a1cd6caba3cba582a8bf45ba516a6b93167047069a127a4594084d5c56437f0a"
related: []
---

## What happens

This token lets a holder approve a spender by ECDSA permit; the path is live and the token unpaused. Permit matches the recovered address to the holder and never asks its account, so holders whose accounts take real code lose it; EIP-7702 delegations keep it. A holder can still call approve.

## Evidence

- The [token's permit](https://etherscan.io/address/0xdd6942bda15c793a61d2c1efea56410881a94583#code) rejects a signature that recovers another address than the holder, and the code has no ERC-1271 check.
- A holder can approve a spender by a [direct call](https://etherscan.io/address/0xdd6942bda15c793a61d2c1efea56410881a94583#code) to approve, without a signature.

## Reviewer notes

### Mechanism

Unverified ERC-20 with OpenZeppelin-style ERC20Permit (selector 0xd505accf, nonces, eip712Domain), Pausable, Ownable and owner-only freeze, unfreeze and withdrawTokens. permit recovers the signer of the EIP-712 Permit digest and reverts with ERC2612InvalidSigner(recovered, owner) when it differs from the owner argument; a correct signature by a fresh key is accepted at the block. No ERC-1271 selector is in the code, so an owner whose account has real code cannot permit under EIP-8151. approve from the holder itself succeeds, so no right is lost. The contract owner is a Safe (0x6669fd5545a6c0e0f3841d02facc437c762a5f7a) that can pause and freeze accounts; that does not replace any key in the permit path. The owner Safe holds all but 2 wei of the 8e27 supply at the block, so the tokens at stake are the operator's.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the code.
- Ruled out: a closed path: paused() is false and a valid permit signed by a fresh key succeeds in an eth_call at the block.
- Ruled out: a rated issue: nobody else holds a signature that the contract checks later; a permit is used once at submission, and no fixed gas amount was found (the scanner records no constant gas for the recovery).
- Ruled out: activity: the dossier's traced use shows no calls in the 90 days to the block, while the old row counted 49; the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
