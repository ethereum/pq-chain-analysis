---
id: contract-7f0266a4-entry-by-own-signature-only
format: 2
title: A token subscription stops for subscribers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a subscriber moves its own account to real code; a subscriber can already cancel
  at any time.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  code: bytecode
  code_url: https://etherscan.io/address/0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678#code
  copies: 10
  family: a2f517f89317432f77a483e503525edc
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell subscribers that charges stop once their account takes real code; an EIP-7702 delegation keeps working.
evidence_level: bytecode
checks:
- id: payee
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: requiredToAddress()(address)
  is: '0x93d0def1d76b510e2a7a6d01cf18c54ec23f4253'
  says: the payee is fixed to one address
  for:
  - what
- id: payee-enforced
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: isSubscriptionReady(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0x93d0def1d76b510e2a7a6d01cf18c54ec23f4253'
  - '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0
  - 0
  - 0
  - 0
  - '0xafc5dfc0c8c279e0fb00dea048e6b17f4fc59882cb82c504d0c11519f273541365e443d847f95c4838b1070a102ee8394e89ca5e123d287935b87c14bc9229fd1c'
  reverts_with: requiredToAddress Failure
  says: a subscription to any other payee is refused
  for:
  - what
- id: signer
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: getSubscriptionSigner(bytes32,bytes)(address)
  args:
  - '0xb912944d47eab16e930868502d2f51628a82a6fd9118732c1f4ee368cb45b4f0'
  - '0xafc5dfc0c8c279e0fb00dea048e6b17f4fc59882cb82c504d0c11519f273541365e443d847f95c4838b1070a102ee8394e89ca5e123d287935b87c14bc9229fd1c'
  is: '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  says: the contract recovers the ECDSA signer of a subscription hash (a test key's signature of it)
  for:
  - what
- id: ready-ok
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: isSubscriptionReady(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  - '0x93d0def1d76b510e2a7a6d01cf18c54ec23f4253'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0
  - 0
  - 0
  - 0
  - '0xafc5dfc0c8c279e0fb00dea048e6b17f4fc59882cb82c504d0c11519f273541365e443d847f95c4838b1070a102ee8394e89ca5e123d287935b87c14bc9229fd1c'
  is: true
  says: a subscription signed by the subscriber named in it is ready to charge
  for:
  - what
- id: ready-wrongsig
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: isSubscriptionReady(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  - '0x93d0def1d76b510e2a7a6d01cf18c54ec23f4253'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0
  - 0
  - 0
  - 0
  - '0xfb8181ab62ea2f5ac1fc30e97f18c3c930136a5421ee157a3c66e2c030113c53647c37f0ea1051d13cb604afb2f719746a91a46f6c3b3b3b1bc7ed48122e003f1c'
  is: false
  says: 'the same subscription signed by another key is not ready: the recovered address must be the subscriber'
  for:
  - what
- id: ready-allowance
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: isSubscriptionReady(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  - '0x93d0def1d76b510e2a7a6d01cf18c54ec23f4253'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 1
  - 0
  - 0
  - 0
  - '0x392c09247e840f3137ad29aa450ed16073d25b045af891da4af8a7ebef7a999c24c665c87fc017770544118d3840775cce5568d5348163993d0f7971a71208ed1c'
  is: false
  says: a signed charge of 1 unit is not ready without the subscriber's own balance and allowance
  for:
  - what
  - whose
- id: exec-wrongsig
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  - '0x93d0def1d76b510e2a7a6d01cf18c54ec23f4253'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0
  - 0
  - 0
  - 0
  - '0xfb8181ab62ea2f5ac1fc30e97f18c3c930136a5421ee157a3c66e2c030113c53647c37f0ea1051d13cb604afb2f719746a91a46f6c3b3b3b1bc7ed48122e003f1c'
  reverts_with: Subscription is not ready or conditions of transction are not met
  says: a charge whose signature does not recover to the subscriber reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel-own
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  - '0x93d0def1d76b510e2a7a6d01cf18c54ec23f4253'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0
  - 0
  - 0
  - 0
  - '0xafc5dfc0c8c279e0fb00dea048e6b17f4fc59882cb82c504d0c11519f273541365e443d847f95c4838b1070a102ee8394e89ca5e123d287935b87c14bc9229fd1c'
  from: '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  is: true
  says: the subscriber cancels by its own call with its signature
  for:
  - justification
- id: cancel-other
  call: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xde4cdd7d74d57fd5d5f647bbbf59fc2e14adf777'
  - '0x93d0def1d76b510e2a7a6d01cf18c54ec23f4253'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0
  - 0
  - 0
  - 0
  - '0xafc5dfc0c8c279e0fb00dea048e6b17f4fc59882cb82c504d0c11519f273541365e443d847f95c4838b1070a102ee8394e89ca5e123d287935b87c14bc9229fd1c'
  from: '0x131a37f5bb76e4a4d5b6a358c90335cc441d1af3'
  reverts_with: msg.sender is not the subscriber
  says: only the subscriber itself can cancel
  for:
  - notes
- id: no-1271
  bytecode: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  has: 20c13b0b
  absent: true
  says: the code never asks the legacy isValidSignature(bytes,bytes)
  for:
  - action
  - evidence-1
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-7f0266a4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified token-subscription contract: every charge recovers the subscriber''s ECDSA signature
    and requires it to equal the subscriber named in the call, with no ERC-1271 path. Moved from signature-rechecked
    (PQ-15, MEDIUM) to entry-by-own-signature-only (PQ-21, INFORMATIONAL): the subscriber can already cancel by
    its own call, so migrating takes nothing more from the payee. Open question kept (whether any subscription ever
    ran here; only its logs show it), so it stays a candidate. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Claims settled by node checks: charge with wrong signer reverts (exec-wrongsig), no ERC-1271 selector in bytecode (no-1271), only the subscriber cancels (cancel-own/other)."
  claims: "ba23e5a5b013475590f498ec7e2c6c8b376b20321530ab42ecee618d02fd97a5"
related: []
---

## What happens

This contract charges a subscriber's ERC-20 tokens to one fixed payee each period, on a subscription the subscriber signed once with ECDSA. Every charge recovers that signature again, so once the subscriber's account has real code it can no longer subscribe or be charged.

## Evidence

- The [contract](https://etherscan.io/address/0x7f0266a413b7974d4dcab693bb5d8e5afa4e8678#code) refuses a charge whose signature does not recover to the subscriber, and never asks ERC-1271.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and read-only calls. getSubscriptionHash hashes (from, to, token, amount, period, gasPrice, nonce); getSubscriptionSigner recovers it with the Ethereum signed-message prefix, forwarding all gas to the precompile. isSubscriptionReady requires the recovered address to equal from, from != to, the period elapsed, and from's allowance and balance to cover amount plus gasPrice. executeSubscription requires the payee to be requiredToAddress (0x93d0...4253, set at deployment; token, amount, period and gas price are left open at 0) and isSubscriptionReady, then pulls the tokens from the subscriber with transferFrom. cancelSubscription needs both the subscriber's signature and msg.sender == from. The contract holds no ETH. A subscriber whose account takes real code no longer recovers, so it can neither start a subscription nor be charged on an old one; an EIP-7702 delegation still recovers. The subscriber can also stop charges by revoking its token allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: a rated finding for the payee (signature checked again after others relied on it): the subscriber can already cancel by its own call and signature, or revoke its allowance, without migrating (cancel-own, ready-allowance), so migrating takes nothing more from the payee than the subscriber can already take.
- Ruled out: a fixed gas amount on the recovery: the call to the precompile at byte 0x2005 takes GAS, all remaining gas.
- Ruled out: an ERC-1271 path for subscribers with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: a direct-call way to subscribe: the only functions that start or charge a subscription take the subscriber's signature (selectors read from the dispatcher).
- Ruled out: the old template match (a Connext ledger channel): the code at this address is an EIP-1337-style token subscription, as its revert strings and function selectors show.

### Questions

- Has any subscription ever been executed or cancelled at this address? Its ExecuteSubscription and CancelSubscription logs would show whether any subscriber or payee relies on it; the scaffold counts no call in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
