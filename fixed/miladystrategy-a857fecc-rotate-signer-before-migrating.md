---
id: miladystrategy-a857fecc-rotate-signer-before-migrating
format: 2
title: MiladyStrategy refuses its backend permits if the signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new key first with one
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  name: MiladyStrategy
  code: verified
  code_url: https://etherscan.io/address/0xa857fecc6dd0368741ef4e0af8c89c8854839b29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
value:
  usd: 35
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new backend key with setTrustedSigner before the owner and signer account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  file: src/MiladyStrategy.sol
  lines:
  - 1051
  - 1052
  has: if (recovered == address(0) || recovered != trustedSigner) revert InvalidSignature();
  says: the permit is recovered with ECDSA and must equal the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: notset
  source: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  file: src/MiladyStrategy.sol
  line: 1028
  has: if (trustedSigner == address(0)) revert SignerNotSet();
  says: with no signer set every permit-gated call reverts
  for:
  - evidence-1
- id: buy
  source: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  file: src/MiladyStrategy.sol
  line: 497
  has: _verifyPermit(ACTION_BUY, deadline, backendSignature);
  says: createBuyOffer needs a backend permit
  for:
  - evidence-3
  - what
- id: sale
  source: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  file: src/MiladyStrategy.sol
  line: 609
  has: _verifyPermit(ACTION_PROCESS_SALE, deadline, backendSignature);
  says: processSale needs a backend permit
  for:
  - what
- id: twap
  source: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  file: src/MiladyStrategy.sol
  line: 694
  has: _verifyPermit(ACTION_TWAP, deadline, backendSignature);
  says: processTokenTwap, the payout to stakers, needs a backend permit
  for:
  - what
- id: rotate
  source: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  file: src/MiladyStrategy.sol
  lines:
  - 436
  - 437
  has: function setTrustedSigner(address _trustedSigner) external onlyOwner {
  says: the owner replaces the backend key with setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  fn: trustedSigner()(address)
  is: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  says: the stored backend key at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  fn: owner()(address)
  is: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  says: the owner is the same account as the backend key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  is: 356
  says: the owner and signer account has sent 356 transactions
  for:
  - evidence-2
- id: nft
  call: '0x5af0d9827e0c53e4799bb226655a1de152a425a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  is: '0'
  says: the contract holds no Milady NFT
  for:
  - what
- id: ethtwap
  call: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  fn: ethToTwap()(uint256)
  is: '0'
  says: no sale proceeds wait to be paid to stakers
  for:
  - what
- id: storage
  call: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  fn: storageCount()(uint256)
  is: '0'
  says: no NFT is in storage for a storage sale
  for:
  - what
- id: buytx
  tx: '0x0dc6c68d1efb0a849ed7f5652886448f8ae5af9e234f79367afe4af18439890e'
  to: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  ok: true
  says: a createBuyOffer call with a backend permit succeeded
  for:
  - evidence-3
- id: addfees
  source: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  file: src/MiladyStrategy.sol
  lines:
  - 466
  - 468
  has: currentFees += msg.value;
  says: the ETH pool is fees paid in by the trading hook
  for:
  - whose
- id: notify
  source: '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  file: src/MiladyStrategy.sol
  line: 716
  has: 'IMldystrStaking(stakingContract).notifyReward{value: dripAmount}();'
  says: sale proceeds are paid to the staking contract for token stakers
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa857fecc6dd0368741ef4e0af8c89c8854839b29'
  is: '19330855017703898'
  says: the ETH the contract holds at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a857fecc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MiladyStrategy backend permits: raw ecrecover against trustedSigner, owner can setTrustedSigner;
    PQ-17 INFORMATIONAL, idle. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MiladyStrategy permits need raw ecrecover == trustedSigner, and the live owner can setTrustedSigner. Idle but not closed. PQ-17 INFORMATIONAL."
  claims: "cedf010ea9e949582e85eaee97f82d58fb04ed60ecf19c18ff67e87f41e08d43"
related: []
---

## What happens

Buy offers, sale processing and staker payouts need a permit from one stored backend key, held by the owner's account. If it moves to real code, they fail until the owner sets a new key; an EIP-7702 delegation keeps working. At the block they are idle: it holds no Milady and nothing to pay out.

## Evidence

- [_verifyPermit](https://etherscan.io/address/0xa857fecc6dd0368741ef4e0af8c89c8854839b29#code) recovers each permit with ECDSA and reverts unless it equals the stored trustedSigner.
- [setTrustedSigner](https://etherscan.io/address/0xa857fecc6dd0368741ef4e0af8c89c8854839b29#code) lets the owner replace the key; owner and signer are one account with no code and a nonce of 356.
- [A buy offer](https://etherscan.io/tx/0x0dc6c68d1efb0a849ed7f5652886448f8ae5af9e234f79367afe4af18439890e) went through with a backend permit.

## Reviewer notes

### Mechanism

createBuyOffer (line 497), processBuyFulfillment (544), processSale (609), processTokenTwap (694) and processStorageSale (843) all call _verifyPermit, which reverts when trustedSigner is unset (1028), builds an EIP-712 digest over the caller, action, a per-caller nonce and a deadline, recovers it with the raw ecrecover precompile and reverts unless the result equals trustedSigner (1051-1052). No signature library and no ERC-1271 branch is used, and no function lets anyone, the owner included, do these acts without a permit. setTrustedSigner (436-437) is onlyOwner; Solady's onlyOwner compares caller() with the stored owner, so the owner can still rotate the key by a direct call even after its own account takes real code. At block 26,438,999 trustedSigner and owner are both 0x36aa...b690, an account with no code and a nonce of 356. State: the contract holds no Milady, ethToTwap is 0, storageCount is 0, currentFees is 0.00933 ETH, below a new offer plus two rewards of 0.01 ETH; the one recorded buy order (token 497206) ended at timestamp 1771337999, before the block. The paths are idle but reopen as the hook adds fees (addFees, line 467) or the owner lowers the reward. The ETH it holds (0.0193 ETH = currentFees plus one reserved reward) is trading fees meant for NFT buys whose proceeds go to stakers (716); the owner can also withdraw ETH with transferEther (352).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the backend signer: _verifyPermit has none (lines 1027-1053); it uses raw ecrecover, not OpenZeppelin SignatureChecker or Solady SignatureCheckerLib.
- Ruled out: a direct path for the same acts: every permit-gated function calls _verifyPermit with no owner bypass; PQ-19 does not fit because the key holder cannot do these acts by a direct call.
- Ruled out: breaks with nobody migrating: the ecrecover call forwards all gas (Solidity's ecrecover), no fixed gas amount; the dossier lists no replays.
- Ruled out: the inherited Solady ERC20 permit (ECDSA only, recovers the token holder) is a separate signed-shortcut issue for token holders, not this card's key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
