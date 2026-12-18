---
id: ethereum-spokepool-4d9079bb-own-signature-only-exit
format: 2
title: Depositors with real code can no longer raise their fee in Across's old pool
status: confirmed
severity: INFORMATIONAL
justification: Only the depositor's own signature raises its fee; once it has real code that right is lost, but
  nothing is locked.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  name: Ethereum_SpokePool
  project: across-protocol
  label: 'Across Protocol: Old Ethereum Spoke Pool V2'
  code: verified
  code_url: https://etherscan.io/address/0x4d9079bb4165aeb4084c526a32695dcfd2f77381#code
  copies: 2
  family: 51de8102eac1f311da6630f11f247dbd
  admin: '0xc186fa914353c44b2e33ebe05f21846f1048beda'
value:
  usd: 424
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Tell depositors to sign any fee speed-up before moving their account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  file: contracts/SpokePool.sol
  line: 691
  has: require(depositor == ECDSA.recover(ethSignedMessageHash, depositorSignature), "invalid signature");
  says: the fee update is accepted only when the ECDSA-recovered address is the depositor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  source: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  file: contracts/SpokePool.sol
  line: 688
  has: We purposefully do not support EIP-1271 signatures
  says: the code deliberately has no ERC-1271 path for depositors with code
  for:
  - evidence-1
  - what
- id: speedup
  source: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  file: contracts/SpokePool.sol
  lines:
  - 315
  - 327
  has: _verifyUpdateRelayerFeeMessage(depositor, chainId(), newRelayerFeePct, depositId, depositorSignature);
  says: speedUpDeposit checks the depositor's signature over the new fee and emits it for relayers
  for:
  - action
  - justification
  - what
- id: fillupdated
  source: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  file: contracts/SpokePool.sol
  lines:
  - 413
  - 442
  has: _fillRelay(relayHash, relayData, maxTokensToSend, newRelayerFeePct, false);
  says: fillRelayWithUpdatedFee fills a deposit at the depositor-signed new fee
  for:
  - what
- id: fillrelay
  source: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  file: contracts/SpokePool.sol
  lines:
  - 359
  - 387
  has: uint256 fillAmountPreFees = _fillRelay(relayHash, relayData, maxTokensToSend, relayerFeePct, false);
  says: fillRelay fills at the deposit's original relayer fee with no signature
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: owner()(address)
  is: '0xc186fa914353c44b2e33ebe05f21846f1048beda'
  says: the pool's owner is the Across HubPool
  for:
  - evidence-3
  - what
- id: hub
  call: '0xc186fa914353c44b2e33ebe05f21846f1048beda'
  fn: crossChainContracts(uint256)(address,address)
  args:
  - 1
  is:
  - '0x527e872a5c3f0c7c24fe33f2593cfb890a285084'
  - '0x5c7bcd6e7de5423a257d81b442095a1a6ced35c5'
  says: the HubPool names another address as Ethereum's spoke pool
  for:
  - evidence-3
  - what
- id: team
  ref: https://github.com/across-protocol/contracts/blob/3bf9338912454776a57bb338c8e572e278768435/deployments/mainnet/Ethereum_SpokePool.json#L2
  says: Across's own deployment record names this address its Ethereum_SpokePool
  for:
  - project
- id: route-guard
  source: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  file: contracts/SpokePool.sol
  line: 255
  has: require(enabledDepositRoutes[originToken][destinationChainId], "Disabled route");
  says: deposits need an enabled route
  for:
  - what
- id: route-weth-10
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: enabledDepositRoutes(address,uint256)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - 10
  is: false
  says: WETH to Optimism is disabled
  for:
  - what
- id: route-weth-42161
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: enabledDepositRoutes(address,uint256)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - 42161
  is: false
  says: WETH to Arbitrum is disabled
  for:
  - what
- id: route-usdc-10
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: enabledDepositRoutes(address,uint256)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 10
  is: false
  says: USDC to Optimism is disabled
  for:
  - what
- id: route-usdc-42161
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: enabledDepositRoutes(address,uint256)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 42161
  is: false
  says: USDC to Arbitrum is disabled
  for:
  - what
- id: deposits
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: numberOfDeposits()(uint32)
  is: '89187'
  says: the address has its own state and was used directly
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d9079bb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the depositor has no direct call to raise its fee (fillRelay is a relayer''s fill at
    the old fee), so this is PQ-16, not PQ-19; what-3: the card must state the pool is dormant (deposit routes read
    are disabled; the hub names another Ethereum pool), restartable only by the hub''s owner (the card was edited
    after this answer)'
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Across''s old Ethereum spoke pool: a depositor raises its relayer fee only with its own ECDSA signature
    (speedUpDeposit, fillRelayWithUpdatedFee), with no ERC-1271 path; relayers can still fill at the old fee, another
    act. Refuter''s objections resolved: moved from PQ-19 to PQ-16 (own-signature-only), INFORMATIONAL, liveness,
    and the card now says the pool is dormant (routes disabled, the HubPool names another pool), backed by the refuter''s
    route checks. Team from Across''s deployment file.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: speedUpDeposit and fillRelayWithUpdatedFee (SpokePool.sol:315-327, 413-442) need depositor == ECDSA.recover (691), no 1271 (688); fillRelay fills at old fee; routes off, HubPool names 0x5c7b"
  claims: "f9fe02e58edcceeaf3536afc800db15ad987e52e243aa7333bfdaaf41e055959"
related: []
---

## What happens

Across's old Ethereum pool lets a depositor raise its relayer fee only by its own ECDSA signature. A depositor with real code can no longer do so; relayers can still fill at the old fee. The pool is dormant: its deposit routes read off and its owner, the HubPool, names another pool.

## Evidence

- [The fee check](https://etherscan.io/address/0x4d9079bb4165aeb4084c526a32695dcfd2f77381#code) requires the recovered signer to be the depositor and by design has no ERC-1271 path.
- [fillRelay](https://etherscan.io/address/0x4d9079bb4165aeb4084c526a32695dcfd2f77381#code) fills a deposit at its original relayer fee and takes no signature.
- [The HubPool](https://etherscan.io/address/0xc186fa914353c44b2e33ebe05f21846f1048beda#readContract), this pool's owner, names 0x5c7bcd6e…35c5 as its Ethereum spoke pool.

## Reviewer notes

### Mechanism

speedUpDeposit (SpokePool.sol, lines 315-328) and fillRelayWithUpdatedFee (lines 413-445) both call _verifyUpdateRelayerFeeMessage (lines 654-677), which hashes the new fee, deposit id and origin chain id and calls _verifyDepositorUpdateFeeMessage (lines 683-692): require(depositor == ECDSA.recover(...)). The comment at line 688 says EIP-1271 is purposely not supported. Under EIP-8151 the recovery returns nothing for a depositor whose account has real code, so both functions revert for it. fillRelay (lines 359-390) runs the same _fillRelay with the deposit's original relayerFeePct and no signature, so the deposit stays fillable at its original fee. Neither signed function has a pause or route guard: they are callable at the block. State at the block: owner() and hubPool() are the HubPool 0xc186...beda, whose crossChainContracts(1) names adapter 0x527e...5084 and spoke pool 0x5c7b...35c5, not this address; enabledDepositRoutes reads false for WETH and USDC to chains 10, 137, 288, 42161, 324 and 8453; numberOfDeposits is 89,187. No function lets the depositor raise its fee by a direct call: both fee-raising functions need its signature whoever calls them.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a rated finding (signature rechecked later): the relayer acts on the fee signature in the same call that checks it (fillRelayWithUpdatedFee, line 427); a revert costs it only gas.
- Ruled out: an ERC-1271 path: _verifyDepositorUpdateFeeMessage has none (comment at line 688, check at line 691).
- Ruled out: the other copy of this code: this address is used on its own (89,187 deposits, deployed by Across as its Ethereum spoke pool), so the card is about it alone.
- Ruled out: a signed shortcut beside a direct call: no function raises the fee without the depositor's signature; fillRelay (lines 359-387) is a relayer's fill at the old fee, another act.
- Ruled out: a path closed for good: deposit routes read disabled and the HubPool names another Ethereum pool, but speedUpDeposit and fillRelayWithUpdatedFee have no route or pause guard, and the hub's owner could re-point it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
