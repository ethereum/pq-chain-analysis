---
id: mintedtokencappedcrowdsaleext-8caeab04-rotate-signer-before-migrating
format: 2
title: Crowdsale buyer-approval signer must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: 'Notice: a signer the owner sets stops counting once its account takes real code; the owner can replace
  it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8caeab04c108078d479da6966e515981d26036d1'
  name: MintedTokenCappedCrowdsaleExt
  code: verified
  code_url: https://etherscan.io/address/0x8caeab04c108078d479da6966e515981d26036d1#code
  copies: 2
  family: 6bdda58903e726d40c2fd026d0fdb663
  admin: '0x120da28553a05454f2390a6ce94a0060663cff6c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account takes real code, replace that signer with setRequireSignedAddress.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8caeab04c108078d479da6966e515981d26036d1'
  file: MintedTokenCappedCrowdsaleExt.sol
  line: 1408
  has: if (ecrecover(hash, v, r, s) != signerAddress) throw;
  says: the approval is recovered with ecrecover and must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8caeab04c108078d479da6966e515981d26036d1'
  file: MintedTokenCappedCrowdsaleExt.sol
  lines:
  - 1505
  - 1507
  has: function setRequireSignedAddress(bool value, address _signerAddress) onlyOwner {
  says: setRequireSignedAddress, owner only, writes the flag and the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invest-src
  source: '0x8caeab04c108078d479da6966e515981d26036d1'
  file: MintedTokenCappedCrowdsaleExt.sol
  lines:
  - 1425
  - 1428
  has: if(requiredSignedAddress) throw;
  says: plain invest is refused only while the flag or the customer-id rule is on
  for:
  - what
- id: halt-guard
  source: '0x8caeab04c108078d479da6966e515981d26036d1'
  file: MintedTokenCappedCrowdsaleExt.sol
  line: 1276
  has: stopInEmergency private
  says: every investment path runs investInternal, which stops while halted
  for:
  - notes
- id: owner
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: owner()(address)
  is: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-code
  code: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  min: 143
  says: the owner has sent at least 143 transactions
  for:
  - notes
- id: signer-zero
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the signer is unset (zero) at the block
  for:
  - evidence-2
  - what
- id: flag-off
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: requiredSignedAddress()(bool)
  is: false
  says: signed approval is not required at the block
  for:
  - what
- id: custid-off
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: requireCustomerId()(bool)
  is: false
  says: a customer id is not required at the block
  for:
  - what
- id: halted
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: halted()(bool)
  is: true
  says: the sale is halted at the block
  for:
  - evidence-2
  - what
- id: state
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: getState()(uint8)
  is: 1
  says: the sale state is 1 (Preparing), not Funding
  for:
  - evidence-2
  - what
- id: fin-agent
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: finalizeAgent()(address)
  is: '0x1b26d52deba45287ae2fadc284bd4630421bc77c'
  says: a finalize agent is set, so getState goes on to ask whether it is sane
  for:
  - what
- id: fin-sane
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: isFinalizerSane()(bool)
  is: false
  says: the finalize agent is not sane, which keeps the state at Preparing
  for:
  - what
- id: ends
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: endsAt()(uint256)
  is: 1517634000
  says: the sale end time is 1517634000, in February 2018
  for:
  - what
- id: last-cs
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: lastCrowdsale()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: lastCrowdsale is unset, which setEndsAt reads
  for:
  - what
- id: mint-agent
  call: '0x3ef1d9870c18e24547aeb02461497fb052eff111'
  fn: mintAgents(address)(bool)
  args:
  - '0x8caeab04c108078d479da6966e515981d26036d1'
  is: false
  says: the sale token does not list this sale as a mint agent
  for:
  - what
- id: token-owner
  call: '0x3ef1d9870c18e24547aeb02461497fb052eff111'
  fn: owner()(address)
  is: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  says: the sale token has the same owner
  for:
  - what
- id: signed-reverts
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x1a49803b00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a call of investWithSignedAddress reverts at the block
  for:
  - what
- id: set-owner
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  data: '0xed68ff2c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: the owner can set a new signer with setRequireSignedAddress
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xed68ff2c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  reverts: true
  says: setRequireSignedAddress from another account reverts
  for:
  - action
  - what
- id: unhalt-owner
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  data: '0xcb3e64fd'
  is: 0x
  says: the owner can unhalt the sale
  for:
  - what
- id: unhalt-other
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xcb3e64fd'
  reverts: true
  says: unhalt from another account reverts
  for:
  - what
- id: ends-owner
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  data: '0x6e50eb3f00000000000000000000000000000000000000000000000000000000713fb300'
  reverts: true
  says: setEndsAt from the owner reverts while lastCrowdsale is unset
  for:
  - what
- id: lastcs-owner
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  data: '0x57dc26580000000000000000000000008caeab04c108078d479da6966e515981d26036d1'
  is: 0x
  says: the owner can set lastCrowdsale
  for:
  - notes
- id: mint-owner
  call: '0x3ef1d9870c18e24547aeb02461497fb052eff111'
  from: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  data: '0x432146750000000000000000000000008caeab04c108078d479da6966e515981d26036d10000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the token owner can make this sale a mint agent
  for:
  - what
- id: gas
  bytecode: '0x8caeab04c108078d479da6966e515981d26036d1'
  has: 61646e5a03f1
  says: the precompile call passes the gas left minus 25,710, not a constant
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8caeab04c108078d479da6966e515981d26036d1'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: mjt
  call: '0x3ef1d9870c18e24547aeb02461497fb052eff111'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8caeab04c108078d479da6966e515981d26036d1'
  is: 0
  says: the contract holds none of its sale token
  for:
  - notes
- id: no-1271
  bytecode: '0x8caeab04c108078d479da6966e515981d26036d1'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: updatable
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  fn: isUpdatable()(bool)
  is: true
  says: the dates and cap can still be changed
  for:
  - notes
- id: buy-reverts
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xa6f2ae3a'
  reverts: true
  says: plain buy() reverts today
  for:
  - notes
- id: ends-reopens
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  data: '0x6e50eb3f00000000000000000000000000000000000000000000000000000000713fb300'
  override:
    '0x8caeab04c108078d479da6966e515981d26036d1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000008caeab04c108078d479da6966e515981d26036d1'
  is: 0x
  says: with lastCrowdsale set (slot 18), the owner's setEndsAt to 2030 succeeds
  for:
  - what
- id: price-zero
  call: '0xe4794ce9a320e5af673c7900af6a497a3bd800b9'
  fn: getCurrentPrice()(uint256)
  is: 0
  says: the pricing strategy's current price is 0
  for:
  - what
- id: calc-reverts
  call: '0xe4794ce9a320e5af673c7900af6a497a3bd800b9'
  fn: calculatePrice(uint256,uint256,uint256,address,uint256)(uint256)
  args:
  - 1000000000000000000
  - 0
  - 0
  - '0x2222222222222222222222222222222222222222'
  - 18
  reverts: true
  says: the current pricing cannot price a purchase
  for:
  - what
- id: pricing-owner
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  data: '0x50c67734000000000000000000000000e4794ce9a320e5af673c7900af6a497a3bd800b9'
  is: 0x
  says: the owner can set a pricing strategy
  for:
  - what
- id: fa-owner
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x120da28553a05454f2390a6ce94a0060663cff6c'
  data: '0x19b667da0000000000000000000000001b26d52deba45287ae2fadc284bd4630421bc77c'
  is: 0x
  says: the owner can set a finalize agent with setFinalizeAgent
  for:
  - what
- id: fa-other
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x19b667da0000000000000000000000001b26d52deba45287ae2fadc284bd4630421bc77c'
  reverts: true
  says: setFinalizeAgent from another account reverts
  for:
  - what
- id: pricing-other
  call: '0x8caeab04c108078d479da6966e515981d26036d1'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x50c67734000000000000000000000000e4794ce9a320e5af673c7900af6a497a3bd800b9'
  reverts: true
  says: setPricingStrategy from another account reverts
  for:
  - what
- id: mint-other
  call: '0x3ef1d9870c18e24547aeb02461497fb052eff111'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x432146750000000000000000000000008caeab04c108078d479da6966e515981d26036d10000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: setMintAgent on the token from another account reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8caeab04, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: drop ''only a signature recovering nothing passes''; the card must not say any signature
    passes, and no check isolates the comparison (every call reverts on halted first; solc ^0.4.11 predates the
    ecrecover malformed-input fix).; what-2: ''the owner can unhalt it'' understates reopening; say the sale ended
    in February 2018 and the owner would have to set lastCrowdsale and a new end time, a new pricing strategy (the
    current price is 0), a sane finalize agent, mint rights on the token and unha (the card was edited after this
    answer)'
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objections applied: no claim about what a signature would do, and the card names every
    owner step reopening takes, each backed. Dormant, ECDSA-only, owner can replace the signer; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-replaceable signer settled by lines 1408 and 1505 and set-owner/set-other calls; dormant state settled by halted, getState 1, signer zero and the owner reopening calls"
  claims: "89944c7b3741197b5177331332819f3e5968cabc46274e9b2f6c892a40d5f5c0"
related: []
---

## What happens

Buyers can invest with an ECDSA approval from a signer the owner sets and can replace. Dormant: the signer is unset and the sale halted, its window ended in 2018; reopening needs the owner to set an end time, pricing, finalize agent and mint right, then unhalt. Today plain invest needs no approval.

## Evidence

- [investWithSignedAddress](https://etherscan.io/address/0x8caeab04c108078d479da6966e515981d26036d1#code) compares the ecrecover result with signerAddress, which the owner sets with setRequireSignedAddress.
- [Read Contract](https://etherscan.io/address/0x8caeab04c108078d479da6966e515981d26036d1#readContract): signerAddress is zero, halted is true and getState is 1 (Preparing).

## Reviewer notes

### Mechanism

investWithSignedAddress hashes the buyer address with sha256, recovers it with ecrecover and throws unless the result equals signerAddress (line 1408), then runs investInternal, which carries stopInEmergency (line 1276) and needs state Funding. setRequireSignedAddress (onlyOwner, line 1505) writes the flag and the signer together. At the block signerAddress is zero, requiredSignedAddress and requireCustomerId are false, halted is true, getState is 1 (Preparing): a finalize agent is set but isFinalizerSane is false. A call of investWithSignedAddress reverts, and so does buy(). Reopening, all by the owner, beginning with setLastCrowdsale before a new end time (an account without code that has sent transactions; each call below reverts from another account where tested): endsAt is 1517634000 (February 2018) and isUpdatable is true; setEndsAt reverts while lastCrowdsale is unset and succeeds with it set, and setLastCrowdsale succeeds from the owner. The pricing strategy's current price is 0 and its calculatePrice reverts; setPricingStrategy succeeds from the owner. setFinalizeAgent succeeds from the owner; a sane agent is needed. The token does not list this sale as a mint agent; the token's owner is the same address and its setMintAgent succeeds from it. unhalt succeeds from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery call passes the gas left minus 25,710 (bytecode 61646e5a03f1), not a constant.
- Ruled out: held value: the contract holds no ETH and none of its sale token at the block.
- Ruled out: an ERC-1271 path for a signer with real code: the signed function has none (line 1408).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
