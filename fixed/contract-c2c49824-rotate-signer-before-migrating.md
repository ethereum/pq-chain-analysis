---
id: contract-c2c49824-rotate-signer-before-migrating
format: 2
title: Vault withdrawals stop if a signing key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a key's account takes real code; the owner can install another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  code: bytecode
  code_url: https://etherscan.io/address/0xc2c49824724bf2c30b6938932dfcdc5053c12fc9#code
  proxy_of: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1e6779dc8618e1e0e332247f3bbd0f23cba59bc1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signing key through queueChange and applyRuntime before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 82805260015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signers
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 60018060a01b036008541660018060a01b0360095416948115968715613d1057
  says: the withdrawal routine loads the two stored keys from slots 8 and 9 after building the signed digest
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: paused-guard
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 60ff60075460081c166105ad57
  says: the withdrawal routine stops with Paused() when the outflow flag in slot 7 is set
  for:
  - what
- id: key1-unset
  storage: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the first signing key is unset
  for:
  - evidence-2
  - what
- id: key2-unset
  storage: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the second signing key is unset
  for:
  - evidence-2
  - what
- id: outflows-paused
  call: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  fn: outflowsPaused()(bool)
  is: true
  says: withdrawals are paused
  for:
  - what
- id: deposits-paused
  call: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  fn: depositsPaused()(bool)
  is: true
  says: deposits are paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  is: 0
  says: the vault holds no ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  is: 0
  says: the vault holds no USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  is: 0
  says: the vault holds no USDT
  for:
  - what
- id: owner
  call: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  fn: owner()(address)
  is: '0x1e6779dc8618e1e0e332247f3bbd0f23cba59bc1'
  says: the owner who can queue and apply a key change
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x1e6779dc8618e1e0e332247f3bbd0f23cba59bc1'
  is: 61
  says: the owner account has sent transactions and is live
  for:
  - evidence-2
- id: setter-dispatch
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 6349c6248e1461200d57
  says: the code dispatches applyRuntime((address,address,address,address))
  for:
  - action
  - evidence-2
- id: setter8
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 600880546001600160a01b0319166001600160a01b038316179055
  says: applyRuntime writes a new first key into slot 8
  for:
  - action
  - evidence-2
  - justification
- id: setter9
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 600980546001600160a01b0319166001600160a01b038316179055
  says: applyRuntime writes a new second key into slot 9
  for:
  - action
  - evidence-2
- id: queue-lookup
  bytecode: '0x1d0308c96cb36e22c9b9ec261f009a05533690d2'
  has: 5f52601a60205260405f205480158015613889575b61034257
  says: applyRuntime requires its change hash to be queued and its time reached, else NotAuthorized
  for:
  - action
  - evidence-2
- id: queue-owner
  call: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  data: '0x79d28b7082e25677508eebbf288298ee586c9b90c299593536f1c524984df1eef1521754'
  from: '0x1e6779dc8618e1e0e332247f3bbd0f23cba59bc1'
  is: 0x
  says: the owner can queue a key change at this block
  for:
  - action
  - evidence-2
  - justification
- id: queue-other
  call: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  data: '0x79d28b7082e25677508eebbf288298ee586c9b90c299593536f1c524984df1eef1521754'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot queue a change
  for:
  - evidence-2
- id: delay
  call: '0xc2c49824724bf2c30b6938932dfcdc5053c12fc9'
  fn: governanceDelay()(uint256)
  is: 86400
  says: a queued change waits 86,400 seconds, one day
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2c49824, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-1967 proxy running unverified deposit-vault code 0x1d0308c9 (the implementation removed in
    batch 1 as never used alone). withdrawManual and withdrawAuto pay out only when two ECDSA signatures recover
    to the keys in slots 8 and 9 (precompile called with all gas, no ERC-1271). At the block both keys are unset,
    deposits and withdrawals are paused and it holds nothing, but the path is dormant, not closed: the live owner
    0x1e6779dc (61 transactions) can queue a change and install new keys with applyRuntime after one day. Re-rated
    from the study''s MEDIUM to an INFORMATIONAL PQ-17 notice: nothing breaks unless a key holder moves its account
    to code. Refuter agrees; its one gap (applyRuntime needs the vault paused once live) is not on the card because
    no check backs it, and the vault is paused now. No corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle every claim: withdrawals need both stored keys (slots 8/9) via ecrecover, no ERC-1271, and the live owner can rotate keys via queueChange+applyRuntime (queue-owner ok)"
  claims: "d2d3d7de711c886de1bd9e22f82929dfdcccbb8da8722f1f8c205a61a9de0060"
related: []
---

## What happens

This deposit vault pays out a withdrawal only when its two stored ECDSA signing keys both sign it. At this block both keys are unset, withdrawals and deposits are paused, and it holds nothing. A key whose account later takes real code can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x1d0308c96cb36e22c9b9ec261f009a05533690d2#code) recovers both withdrawal signatures with ECDSA and compares them with the two stored keys.
- The [owner](https://etherscan.io/address/0x1e6779dc8618e1e0e332247f3bbd0f23cba59bc1) can install new keys with applyRuntime after queueing the change for one day; both keys are unset now.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x1d0308c9. withdrawManual (0xff63d6af) and withdrawAuto (0x728fd230) both take two signatures and enter one routine (offset 0x390e). It first reverts with Paused() when the outflow flag (bit 8 of slot 7) is set, builds an EIP-712 digest, loads the two keys from slots 8 and 9, rejects the call when either is zero or both are equal, and requires the first signature to recover (OpenZeppelin tryRecover, precompile called with all remaining gas) to slot 8 and the second to slot 9. applyRuntime((address,address,address,address)) (0x49c6248e) is onlyOwner; while the governor 0xe0a61b35 reports bootstrap() true it needs the change hash queued with queueChange (onlyOwner) and the queue time passed (mapping at slot 0x1a, NotAuthorized otherwise), then writes slots 8 to 11. governanceDelay() is 86,400 seconds. On a local fork of this block, the owner queued a change, waited one day and applyRuntime set four new keys; the card cites only the reads at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a key with code: neither isValidSignature selector is in the code, and the signer routine compares only recovered addresses.
- Ruled out: a fixed gas amount: the precompile call passes GAS (bytes 60015afa at offset 0x4692), so the change adds cost but breaks nothing by itself.
- Ruled out: a signature held and rechecked later: both signatures are checked in the same withdrawal call that pays out.
- Ruled out: a path closed for good: the keys are unset and outflows are paused, but the owner 0x1e6779dc is a live account (nonce 61, an EIP-7702 delegation, not real code) and can queue a key change now.
- Ruled out: resume() was not shown to succeed after keys are set: on the fork it still reverted NotAuthorized, so the card does not claim when withdrawals reopen.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
