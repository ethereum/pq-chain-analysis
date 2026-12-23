---
id: batchburnerwithshipping-d2825065-fixed-signer
format: 2
title: Users cannot burn and ship NFTs if the backend signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed backend signer takes real code, users lose the burn-and-ship order; they cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  name: BatchBurnerWithShipping
  code: verified
  code_url: https://etherscan.io/address/0xd28250657b3715a86a8bf9bd8fba89fd2cf14148#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeeaf52f5a45ca847a0044790eeed0b84169ca930'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new burner with a replaceable signer before the backend signer's account takes real code.
evidence_level: source
checks:
- id: signer-getter
  call: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  fn: trustedSigner()(address)
  is: '0x48e92527a8cf53552fd3c626db013d6667cc4e6b'
  says: the trusted signer is 0x48e92527
  for:
  - justification
  - what
- id: signer-code
  code: '0x48e92527a8cf53552fd3c626db013d6667cc4e6b'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner-live
  nonce: '0xeeaf52f5a45ca847a0044790eeed0b84169ca930'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: signer-ctor
  source: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  file: src/extensions/BatchBurnerShipping.sol
  line: 72
  has: trustedSigner = _trustedSigner;
  says: the constructor sets the trusted signer once
  for:
  - action
  - evidence-1
  - what
- id: order
  source: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  file: src/extensions/BatchBurnerShipping.sol
  line: 86
  has: function batchBurnWithShipping(
  says: batchBurnWithShipping is the signed burn-and-ship entry point
  for:
  - what
- id: recover
  source: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  file: src/extensions/BatchBurnerShipping.sol
  line: 127
  has: address recoveredSigner = ECDSA.recover(
  says: each order recovers its signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  file: src/extensions/BatchBurnerShipping.sol
  line: 132
  has: require(recoveredSigner == trustedSigner, "Invalid signature");
  says: the recovered signer must equal the fixed trustedSigner
  for:
  - evidence-2
  - justification
  - what
- id: fee
  source: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  file: src/extensions/BatchBurnerShipping.sol
  line: 138
  has: IERC20(paymentToken).safeTransferFrom(
  says: the caller pays the shipping fee to the fee recipient
  for:
  - what
- id: burn
  source: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  file: src/extensions/BatchBurnerShipping.sol
  line: 161
  has: nft.burn(tokenId);
  says: the order burns the caller's NFTs
  for:
  - what
- id: no-1271
  selector: '0xd28250657b3715a86a8bf9bd8fba89fd2cf14148'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: "who-sends"
  source: "0xd28250657b3715a86a8bf9bd8fba89fd2cf14148"
  file: "src/extensions/BatchBurnerShipping.sol"
  lines: [94, 112]
  has: "msg.sender,"
  says: "the order is external, and the signed hash names its sender: the user sends it"
  for:
  - what
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d2825065, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified BatchBurnerWithShipping 0xd2825065, not a proxy, no upgrade. Its constructor sets the immutable
    trustedSigner 0x48e92527 (line 72), and batchBurnWithShipping (86-176) recovers each order with OpenZeppelin
    ECDSA.recover (127) and requires the result to equal trustedSigner (132) before charging the shipping fee and
    burning the caller''s NFTs. No ERC-1271 selector. The signer has no code and nonce 0 at the block; users submit
    the backend order, so unfixed: third-party. PQ-17 INFORMATIONAL migration notice, liveness: if the signer takes
    real code every order reverts and users keep their NFTs; the contract holds no ETH and its owner can only change
    the fee recipient or selfdestruct. Refuter r-d2825065 agreed; no correction. Draft written by the reader session
    (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show the constructor-set trustedSigner, ECDSA-only order recovery, and the fee-and-burn order path; PQ-17 fits and no duplicate."
  claims: "37f282a0cdf13699e08553e8be6c7d7f9731b4308aa04491349bc7def22a1ac3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the hash names msg.sender, so the user sends the order and loses it; trustedSigner is set only in the constructor"
  claims: "3ee4652e699d7da71bdf5686360448b159f787038eca3acc0fc2e8cd706876b9"
related: []
---

## What happens

This burner burns users' NFTs and charges a shipping fee for orders signed by a signer that the constructor sets once. If the signer's account takes real code, every order reverts: users lose the shipment but keep their NFTs, the signer does not lose, and users cannot make it vouch.

## Evidence

- [BatchBurnerShipping.sol](https://etherscan.io/address/0xd28250657b3715a86a8bf9bd8fba89fd2cf14148#code) sets trustedSigner in the constructor and recovers each order with ECDSA.recover against it.
- [The order call](https://etherscan.io/address/0xd28250657b3715a86a8bf9bd8fba89fd2cf14148#code) reverts unless the recovered signer equals trustedSigner; the contract has no ERC-1271 selector.

## Reviewer notes

### Mechanism

BatchBurnerWithShipping is not a proxy and has no upgrade selector. Its constructor sets the immutable trustedSigner (BatchBurnerShipping.sol 64-72); no function assigns it again. batchBurnWithShipping (86-176) requires an unexpired order, hashes the caller, NFT contract, token ids, payment token, shipping amount, expiry, chain id, this address and orderId, prepends the Ethereum signed message prefix, recovers the signer with OpenZeppelin ECDSA.recover (127-130) and requires it to equal trustedSigner (132). Passing transfers the shipping fee from the caller to feeRecipient (138-142), checks the caller owns or is approved for each NFT (152-160) and burns each token (161). The contract holds 0 ETH; owner is 0xeeaf52f5 (live EOA, nonce 48) and can only change feeRecipient or selfdestruct. The signer 0x48e92527 has no code and nonce 0 at the block. Amended text: the user sends the order (the signed hash names msg.sender, line 112) and loses it; the signer does not lose and the user cannot make it vouch: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the contract has no isValidSignature selector or call; ECDSA.recover is the only check.
- Ruled out: A signer setter: trustedSigner is set once in the constructor and is never assigned elsewhere in the source.
- Ruled out: A direct unsigned path: burning and shipping only run inside batchBurnWithShipping after the signature check.
- Ruled out: Locked funds: the contract holds 0 ETH and the order reverts before the fee transfer or burn, so users keep their NFTs.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
