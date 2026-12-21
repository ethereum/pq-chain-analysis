---
id: clearinghousev2-4f02a6a0-rotate-signer-before-migrating
format: 2
title: Token purchases stop if the owner's signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop only if the owner moves its account to real code unprepared; it can hand ownership
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f02a6a008db880e650fec4511843886b91119ae'
  name: ClearingHouseV2
  project: earthfund
  code: verified
  code_url: https://etherscan.io/address/0x4f02a6a008db880e650fec4511843886b91119ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a147a969a1c742cfaf947b23ebbb6b33508efb6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new ECDSA key with transferOwnership before the owner's account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x4f02a6a008db880e650fec4511843886b91119ae'
  file: contracts/library/SigRecovery.sol
  line: 20
  has: recoveredAddress = ecrecover(messageHash, v, r, s);
  says: the approval's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x4f02a6a008db880e650fec4511843886b91119ae'
  file: contracts/implementations/ClearingHouseV2.sol
  lines:
  - 98
  - 100
  has: if (messageSigner != owner()) {
  says: the purchase reverts unless the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: inv
  source: '0x4f02a6a008db880e650fec4511843886b91119ae'
  file: contracts/implementations/ClearingHouseV2.sol
  line: 253
  has: _verifySignature(_KYCId, msg.sender, causeId, _expiry, _signature);
  says: every purchase check verifies the owner's approval
  for:
  - evidence-1
  - what
- id: buy1
  source: '0x4f02a6a008db880e650fec4511843886b91119ae'
  file: contracts/implementations/ClearingHouseV2.sol
  line: 336
  has: _checkInvariants(_childDaoToken, _amount, _KYCId, _expiry, _signature);
  says: purchaseToken runs the signed check
  for:
  - what
- id: buy2
  source: '0x4f02a6a008db880e650fec4511843886b91119ae'
  file: contracts/implementations/ClearingHouseV2.sol
  line: 362
  has: _checkInvariants(_childDaoToken, _amount, _KYCId, _expiry, _signature);
  says: swapAndPurchaseToken runs the signed check
  for:
  - what
- id: buy3
  source: '0x4f02a6a008db880e650fec4511843886b91119ae'
  file: contracts/implementations/ClearingHouseV2.sol
  line: 394
  has: _checkInvariants(_childDaoToken, _amount, _KYCId, _expiry, _signature);
  says: swapETHAndPurchaseToken runs the signed check
  for:
  - what
- id: xfer
  source: '0x4f02a6a008db880e650fec4511843886b91119ae'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 62
  - 65
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing role, to a new address by a direct call
  for:
  - action
  - justification
- id: owner
  call: '0x4f02a6a008db880e650fec4511843886b91119ae'
  fn: owner()(address)
  is: '0x9a147a969a1c742cfaf947b23ebbb6b33508efb6'
  says: the owner is 0x9a14...efb6
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x9a147a969a1c742cfaf947b23ebbb6b33508efb6'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x9a147a969a1c742cfaf947b23ebbb6b33508efb6'
  is: 113
  says: the owner has sent 113 transactions, so its key is live
  for:
  - action
  - evidence-2
- id: paused
  call: '0x4f02a6a008db880e650fec4511843886b91119ae'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: c15
  call: '0x4f02a6a008db880e650fec4511843886b91119ae'
  fn: causeInformation(address)(uint256,uint256,uint256,uint256,bool,bool,bool,bool)
  args:
  - '0x214d14156f38b9ffbeef2d326a20763701e9698f'
  is:
  - '1671703916'
  - '10000000000000000000'
  - '2000000000000000000'
  - '100000000000000000'
  - 'true'
  - 'false'
  - 'false'
  - 'false'
  says: cause token 0x214d...698f is registered, unpaused, released since December 2022
  for:
  - what
- id: c16
  call: '0x4f02a6a008db880e650fec4511843886b91119ae'
  fn: causeInformation(address)(uint256,uint256,uint256,uint256,bool,bool,bool,bool)
  args:
  - '0xc1b6f587e77d025941787728774ed4a4f0ed7369'
  is:
  - '1671722338'
  - '10000000000000000000000'
  - '500000000000000000000'
  - '1000000000000000000'
  - 'true'
  - 'false'
  - 'false'
  - 'false'
  says: cause token 0xc1b6...7369 is registered, unpaused, released since December 2022
  for:
  - what
- id: t15
  call: '0x214d14156f38b9ffbeef2d326a20763701e9698f'
  fn: owner()(address)
  is: '0x4f02a6a008db880e650fec4511843886b91119ae'
  says: this contract owns cause token 0x214d...698f and can mint it
  for:
  - what
- id: t16
  call: '0xc1b6f587e77d025941787728774ed4a4f0ed7369'
  fn: owner()(address)
  is: '0x4f02a6a008db880e650fec4511843886b91119ae'
  says: this contract owns cause token 0xc1b6...7369 and can mint it
  for:
  - what
- id: team
  source: '0x4f02a6a008db880e650fec4511843886b91119ae'
  file: contracts/library/SigRecovery.sol
  lines:
  - 4
  - 5
  has: earthfund ecosystem
  says: the verified source names the earthfund ecosystem as whose KYC approvals these are
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4f02a6a0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 migration notice, INFORMATIONAL (was LOW); ClearingHouseV2 KYC approval recovered against
    owner(), live EOA owner can transferOwnership; purchase path live for causes 15 and 16; refuter agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: All three purchase paths call _checkInvariants, which calls _verifySignature (ClearingHouseV2.sol:253). It requires ecrecover == owner() (line 98), with no ERC-1271 or code branch. The path is live on the node."
  claims: "9a120fc11f01ba50d4094ddc2bab403438966007f2c82f1f4aa7f853ab19e480"
related: []
---

## What happens

This clearing house sells cause tokens to buyers who bring an approval signed with ECDSA by the contract's owner. If the owner's account moves to real code, no approval passes and purchases stop; an EIP-7702 delegation keeps working. It is not paused, and two causes are open for sale.

## Evidence

- [The purchase check](https://etherscan.io/address/0x4f02a6a008db880e650fec4511843886b91119ae#code) recovers the approval's signer with ecrecover and reverts unless it is the owner.
- [The owner](https://etherscan.io/address/0x9a147a969a1c742cfaf947b23ebbb6b33508efb6) is an account with no code that has sent 113 transactions.

## Reviewer notes

### Mechanism

purchaseToken, swapAndPurchaseToken and swapETHAndPurchaseToken (ClearingHouseV2.sol) all call _checkInvariants, which looks up the cause id of the token in the donations router, reverts if the cause is paused, then calls _verifySignature (line 253). _verifySignature reverts past the expiry, recovers the signer of the hash of (KYC id, buyer, cause id, expiry) with ecrecover (SigRecovery.sol line 20), reverts unless it equals owner() (line 98), and marks the hash used. The release time must have passed, and maxPerUser caps each purchase unless the buyer is the owner. The contract then mints the cause token to the buyer and moves the buy-in token (USDT) from the buyer to the cause's wallet. The owner is an EOA (no code, nonce 113). The contract is not paused; causes 15 and 16 of the router are registered here, unpaused, with release times in December 2022, and their tokens are owned by this contract, so minting works. The owner can call transferOwnership directly, which needs no signature, so it can rotate even after migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path or a code-size branch for an owner with code: _verifySignature compares the ecrecover result with owner() only (lines 91-100).
- Ruled out: A purchase without the owner's signature: all three purchase functions call _checkInvariants, which always calls _verifySignature (lines 253, 336, 362, 394); the owner's own purchases also need a signature.
- Ruled out: A closed path: the contract is not paused, causes 15 and 16 are registered and unpaused, their release times have passed, and their tokens are owned by this contract.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: Not a proxy and no upgrade: the scaffold found no DELEGATECALL and no upgrade selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
