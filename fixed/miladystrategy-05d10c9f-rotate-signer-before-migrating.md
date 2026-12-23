---
id: miladystrategy-05d10c9f-rotate-signer-before-migrating
format: 2
title: Signed buy and sale steps stop if the backend signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer with setTrustedSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  name: MiladyStrategy
  code: verified
  code_url: https://etherscan.io/address/0x05d10c9fe92aa506c79b48dc3bb30265a8792044#code
  copies: 2
  family: 7c6931fca7ef0cef5d72217018e8245a
  upgradeable: 'no'
  admin: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
value:
  usd: 7
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the trusted signer with setTrustedSigner before the account that holds that key moves to real code.
evidence_level: source
checks:
- id: ecdsa-permit
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  lines:
  - 1264
  - 1265
  has: if (recovered == address(0) || recovered != trustedSigner) revert InvalidSignature();
  says: _verifyPermit recovers the signature with ecrecover and accepts only the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-buy
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  lines:
  - 1306
  - 1307
  has: if (recovered == address(0) || recovered != trustedSigner) revert InvalidSignature();
  says: _verifyBuyPermit recovers the signature with ecrecover and accepts only the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: use-buy
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  line: 583
  has: _verifyBuyPermit(ACTION_BUY, tokenId, offerAmount, deadline, backendSignature);
  says: createBuyOffer first checks a signed buy permit
  for:
  - what
- id: use-sale
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  line: 811
  has: _verifyPermit(ACTION_PROCESS_SALE, deadline, backendSignature);
  says: processSale first checks a signed permit
  for:
  - what
- id: use-twap
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  line: 906
  has: _verifyPermit(ACTION_TWAP, deadline, backendSignature);
  says: processTokenTwap, the staking drip, first checks a signed permit
  for:
  - what
- id: rotate
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  lines:
  - 504
  - 505
  has: function setTrustedSigner(address _trustedSigner) external onlyOwner {
  says: the owner overwrites the stored signer with setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  fn: owner()(address)
  is: '0x36aAa286039982456c18Fbb2e0C074Dc1D29B690'
  says: the owner that can call setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  fn: trustedSigner()(address)
  is: '0x36aAa286039982456c18Fbb2e0C074Dc1D29B690'
  says: the stored signer is the owner's own account
  for:
  - action
  - evidence-2
  - justification
- id: signer-eoa
  code: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - action
  - evidence-2
- id: signer-live
  nonce: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  min: 356
  says: the signer and owner account has sent 356 transactions, so it is live
  for:
  - justification
- id: fees
  call: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  fn: currentFees()(uint256)
  is: '3948148977675996'
  says: the fee pool for buys is 0.0039 ETH
  for:
  - what
- id: reward
  call: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  fn: reward()(uint256)
  is: '10000000000000000'
  says: the caller reward is 0.01 ETH
  for:
  - what
- id: fees-check
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  line: 595
  has: if (offerAmount + reserveReward > currentFees) revert NotEnoughEth();
  says: a buy offer needs the fee pool to cover the offer plus twice the reward
  for:
  - what
- id: use-buy-seaport
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  line: 669
  has: _verifyBuyPermit(ACTION_BUY_FROM_SEAPORT, expectedId, totalCost, deadline, backendSignature);
  says: buyMiladyFromSeaport checks a signed buy permit
  for:
  - what
- id: fees-check-seaport
  source: '0x05d10c9fe92aa506c79b48dc3bb30265a8792044'
  file: src/MiladyStrategy.sol
  line: 676
  has: if (totalCost + callerReward > currentFees) revert NotEnoughEth();
  says: a direct Seaport buy needs the fee pool to cover the cost plus the reward
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05d10c9f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MiladyStrategy: NFT buys, sale processing and staking drips need a permit signed by the stored
    trustedSigner (ECDSA, no other path); the signer is the owner 0x36aa…b690, a live account without code that
    can replace it with setTrustedSigner. Re-rated from LOW to INFORMATIONAL PQ-17 on the same root issue; the signed
    buys are dormant at the block (0.0039 ETH fee pool below the 0.01 ETH caller reward), which the owner can restart.
    The refuter agreed; whose the ~$7 is stays unset. Its code-family sibling 0xca14db35…49bd runs different code
    and is not covered here.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permits accept only trustedSigner via ecrecover (MiladyStrategy.sol:1264,1306), owner-only setTrustedSigner rotates it (504); node: signer=owner EOA, fees 0.0039 < 0.01 reward"
  claims: "62e9a75ebf3315f036f4b65ef6712d0acd47308224e03342aad3810fe51bac6c"
related: []
---

## What happens

Its NFT buys, sale processing and staking drips need a permit its backend signer signs with ECDSA. If the signer's account takes real code, permits fail until the owner sets a new signer; an EIP-7702 delegation still works. Its 0.0039 ETH fee pool is below the 0.01 ETH reward, so buys revert now.

## Evidence

- The [verified source](https://etherscan.io/address/0x05d10c9fe92aa506c79b48dc3bb30265a8792044#code) recovers each permit with ecrecover and reverts unless it equals the stored trustedSigner.
- The [owner](https://etherscan.io/address/0x36aaa286039982456c18fbb2e0c074dc1d29b690), an account without code, is also the signer and can replace it with setTrustedSigner.

## Reviewer notes

### Mechanism

createBuyOffer, buyMiladyFromSeaport and processBuyFulfillment call _verifyBuyPermit; processSale, processStorageSale and processTokenTwap call _verifyPermit. Both build an EIP-712 digest bound to the caller, an action, a per-caller nonce and a deadline, call ecrecover with all remaining gas, and revert unless the result is non-zero and equals trustedSigner (lines 1264-1265, 1306-1307). There is no ERC-1271 or code-size branch for the signer. setTrustedSigner (lines 504-506, onlyOwner) overwrites the stored key; Solady's onlyOwner compares the caller with the stored owner, so the owner can call it directly even after its own account takes real code. At block 26,438,999 owner and trustedSigner are the same account 0x36aa...b690, which has no code and nonce 356. The fee pool currentFees is 3,948,148,977,675,996 wei, equal to the ETH balance, while reward is 0.01 ETH: createBuyOffer needs offer + 2 x reward and buyMiladyFromSeaport cost + reward within currentFees, so both revert NotEnoughEth until the hook or owner adds fees (addFees) or the owner lowers the reward (setReward). ethToTwap is 0, the contract holds no PUNKBITS NFT, no buy order is active and storage is empty. The owner can take the ETH out with withdrawAllETH without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the signer: none, the recovered address is compared directly with trustedSigner (lines 1264-1265, 1306-1307); isValidSignature here answers Seaport for this contract's own orders.
- Ruled out: a closed path: the owner is an account without code that has sent 356 transactions, and can add fees, lower the reward or set a new signer, so the signed steps can restart.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all remaining gas, and the token's Solady permit calls the precompile with gas().
- Ruled out: the token's own ERC-20 permit for holders is a separate signed shortcut (approve stays open) and is not folded into this notice.
- Ruled out: the other address of this code family, 0xca14db35609a951010256c7a8cbe004b550e49bd, runs a different build (another NFT collection) with the same trusted signer; it is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
