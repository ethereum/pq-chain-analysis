---
id: contract-64f0131a-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed approvals and delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves to real code, who can still approve and delegate by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64f0131a028293d160a172b29f10d8a457406a84'
  code: bytecode
  code_url: https://etherscan.io/address/0x64f0131a028293d160a172b29f10d8a457406a84#code
  copies: 3
  family: b6b1d0d60b28bfc462b206cfbb309033
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve and delegate by direct call, not signed permits, once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x64f0131a028293d160a172b29f10d8a457406a84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: dbs-sel
  selector: '0x64f0131a028293d160a172b29f10d8a457406a84'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed vote delegation function
  for:
  - evidence-1
  - what
- id: permit-sig
  bytecode: '0x64f0131a028293d160a172b29f10d8a457406a84'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code reverts with ''ERC20Permit: invalid signature'' when the recovered signer is not the owner'
  for:
  - evidence-1
  - justification
  - what
- id: votes-sig
  bytecode: '0x64f0131a028293d160a172b29f10d8a457406a84'
  has: 4552433230566f7465733a20696e76616c6964206e6f6e6365
  says: 'the code checks the nonce of the recovered signer in delegateBySig (''ERC20Votes: invalid nonce'')'
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x64f0131a028293d160a172b29f10d8a457406a84'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x64f0131a028293d160a172b29f10d8a457406a84'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a wallet through ERC-1271
  for:
  - what
- id: approve
  selector: '0x64f0131a028293d160a172b29f10d8a457406a84'
  fn: approve(address,uint256)
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: delegate
  selector: '0x64f0131a028293d160a172b29f10d8a457406a84'
  fn: delegate(address)
  says: a holder can delegate votes by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x64f0131a028293d160a172b29f10d8a457406a84'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: 10 million tokens are in circulation, held by their holders
  for:
  - whose
- id: balance-of
  call: '0x64f0131a028293d160a172b29f10d8a457406a84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x64f0131a028293d160a172b29f10d8a457406a84'
  is: '0'
  says: 'the contract holds none of its own tokens: the balances are the holders'''
  for:
  - whose
- id: approve-call
  call: '0x64f0131a028293d160a172b29f10d8a457406a84'
  from: '0x0000000000000000000000000000000000001234'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any account approves by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: delegate-call
  call: '0x64f0131a028293d160a172b29f10d8a457406a84'
  from: '0x0000000000000000000000000000000000001234'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: any account delegates its votes by a direct call, with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64f0131a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: XXXToken (unverified OZ 4.x-style ERC20Permit/Votes): permit and delegateBySig accept only the holder''s
    ECDSA signature; direct approve and delegate stay open; INFORMATIONAL PQ-19, candidate on bytecode. Refuter
    agreed. Reader added call checks showing approve and delegate succeed by direct call (selectors alone did not
    show it). Check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit and delegateBySig recover via the ecrecover precompile with OZ revert strings, no ERC-1271 selector; approve and delegate succeed by direct call (approve-call, delegate-call)"
  claims: "e65db243479877feb9366bfe1b01a316fa8084bcd46fa228d7d6c98b674c817d"
related: []
---

## What happens

This token accepts ECDSA signatures for permit approvals and for delegating votes, and asks no ERC-1271 wallet. A holder whose account takes real code can no longer sign them; an EIP-7702 delegation keeps working. Approve and delegate by direct call still work.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x64f0131a028293d160a172b29f10d8a457406a84#code) has permit and delegateBySig, checked with ecrecover and the errors 'ERC20Permit: invalid signature' and 'ERC20Votes: invalid nonce'.

## Reviewer notes

### Mechanism

Unverified bytecode of an OpenZeppelin 4.x style ERC20 with ERC20Permit and ERC20Votes (revert strings in the code). permit (0xd505accf) and delegateBySig (0xc3cda520) hash an EIP-712 message and recover the signer through the ecrecover precompile (one STATICCALL to address 1, forwarding all gas). permit requires the recovered address to equal owner ('ERC20Permit: invalid signature'); delegateBySig delegates the recovered address's votes after a nonce check ('ERC20Votes: invalid nonce'). Under EIP-8151 an account with real code recovers nothing, so both signed paths stop for it; approve (0x095ea7b3) and delegate (0x5c19a95c) by the holder's own call stay open.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: the selector 0x1626ba7e is absent from the code, so no wallet path exists.
- Ruled out: fixed gas: the only STATICCALL to the precompile forwards GAS, so EIP-8151's price breaks nothing by itself.
- Ruled out: upgrade or owner: no upgrade or owner function is in the dispatcher; the tool reads no proxy and no admin.
- Ruled out: activity: the dossier counts no call in the 90 days to the block, while the row's old note says 138; not stated on the card.
- Ruled out: copies: two other addresses run this code family; they are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
