---
id: subscription-92831c35-rotate-signer-before-migrating
format: 2
title: Subscription purchases stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  name: Subscription
  code: verified
  code_url: https://etherscan.io/address/0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 55
impact: liveness
action: Replace the signer key with changeSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  file: contracts/Subscription.sol
  lines:
  - 167
  - 177
  has: signerWallet != ECDSA.recover(
  says: subscribe reverts unless the ECDSA recovery equals the stored signer wallet
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that yields no address becomes an InvalidSignature error
  for:
  - evidence-1
  - what
- id: throws
  source: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover throws that error, so the purchase call reverts
  for:
  - what
- id: signer
  call: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  fn: signerWallet()(address)
  is: '0xbea27f00dd8a062f614d8c7ff8fa0f61023202ce'
  says: the one signer wallet the contract stores at the block
  for:
  - what
- id: nocode
  code: '0xbea27f00dd8a062f614d8c7ff8fa0f61023202ce'
  is: empty
  says: the signer account holds no code at the block, so its signatures recover today
  for:
  - what
- id: change
  source: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  file: contracts/Subscription.sol
  lines:
  - 211
  - 213
  has: function changeSigner( address newSigner ) external checkAddressZero(newSigner) onlyOwner {
  says: changeSigner is an owner-only function that takes a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set
  source: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  file: contracts/Subscription.sol
  line: 222
  has: signerWallet = newSigner;
  says: it writes the stored signer wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  fn: owner()(address)
  is: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
  says: the owner that can call changeSigner
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a multisig that needs two of its owners to act
  for:
  - notes
- id: safenonce
  call: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
  fn: nonce()(uint256)
  is: 11
  says: the owner multisig has executed 11 transactions, so it can act
  for:
  - notes
- id: buy
  call: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  fn: buyEnabled()(bool)
  is: true
  says: buying is enabled at the block
  for:
  - what
- id: pays
  source: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  file: contracts/Subscription.sol
  line: 186
  has: GEMS.safeTransferFrom(msg.sender, fundsWallet, purchaseAmount);
  says: a purchase moves the buyer's GEMS to the funds wallet
  for:
  - evidence-3
  - what
- id: yearset
  source: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  file: contracts/Subscription.sol
  line: 187
  has: subEndTimes[msg.sender] = block.timestamp + SUBSCRIPTION_TIME;
  says: a purchase records a subscription that ends one subscription time later
  for:
  - evidence-3
  - what
- id: year
  source: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  file: contracts/Subscription.sol
  line: 17
  has: uint256 private constant SUBSCRIPTION_TIME = 31536000;
  says: the subscription time is 31,536,000 seconds, 365 days
  for:
  - what
- id: tx
  tx: '0xce640d4520fc1a77e3b031773d07190ada8a2519b2f79372908bae033bb84923'
  to: '0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c'
  ok: true
  says: a real purchase of this contract succeeded
  for:
  - evidence-3
- id: deleg
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns the recovered address for empty code or an EIP-7702 delegation indicator only
  for:
  - what
- id: signernonce
  nonce: '0xbea27f00dd8a062f614d8c7ff8fa0f61023202ce'
  is: 0
  says: the signer key has never sent a transaction, so it is an off-chain signing key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-92831c35, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Subscription (0x92831c35): a PQ-17 migration notice, kept. Its only purchase path recovers with OpenZeppelin
    ECDSA and requires the stored signer 0xBEA27f00…, an EOA with no code and nonce 0, and changeSigner is owner-only
    under a live 2-of-7 Safe (0x574197bd…, nonce 11). buyEnabled is true at the block and 55 transactions called
    it in the 90 days before, so the path is live; payments go to the funds wallet and the address holds /bin/bash
    (ETH 0, GEMS 0), so impact is liveness. No ERC-1271, no proxy, no replay or fixed gas in the dossier. The refuter
    agreed with no objection.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: subscribe recovers with ECDSA and requires the stored signer wallet, changeSigner is owner-only under a live 2-of-7 Safe, the signer 0xBEA27f00 has no code and nonce 0, a real GEMS purchase emitted Subscribed, buyEnabled is true and 55 calls in 90 days show the path is live, and the address holds $0. The loss is only for the signer's account moving to real code, and the owner can rotate the key first, which is the PQ-17 notice."
  claims: "51a6bdb46b3787a634f53ddcd75c3af84e3f94eec1690a7575041988df9fbc77"
related: []
---

## What happens

Subscription sells a one-year subscription paid in GEMS. Each purchase needs a signature from the one stored signer key, which the owner can replace. If that key's account takes real code, the check fails and nobody can buy until the owner replaces it; an EIP-7702 delegation still works.

## Evidence

- [subscribe](https://etherscan.io/address/0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c#code) recovers the signature with ECDSA and reverts unless it recovers to the stored signer wallet.
- [changeSigner](https://etherscan.io/address/0x92831c35eb46d8ca2f520cba1111d0ae9a9a8a4c#code) is owner-only and stores a new signer wallet.
- A [purchase](https://etherscan.io/tx/0xce640d4520fc1a77e3b031773d07190ada8a2519b2f79372908bae033bb84923) paid GEMS and started a subscription, so the signed path works.

## Reviewer notes

### Mechanism

subscribe (lines 128-195) hashes keccak256(abi.encodePacked(msg.sender, referenceNormalizationFactor, referenceTokenPrice, deadline, GEMS)), applies MessageHashUtils.toEthSignedMessageHash and calls ECDSA.recover(v, r, s); it reverts InvalidSignature unless the result equals the stored signerWallet. ECDSA.tryRecover calls ecrecover and maps a zero address to RecoverError.InvalidSignature, which recover throws as ECDSAInvalidSignature, so a signer account with real code turns every purchase into a revert. changeSigner (onlyOwner, lines 211-223) writes signerWallet. At the block the signer is 0xBEA27f00dd8a062F614d8C7fF8FA0f61023202CE, an account with no code and nonce 0, and the owner is a Safe 1.3.0 with threshold 2, seven owners and nonce 11. The EIP describes an EOA using a 7702 delegation as a bridge to post-quantum authorization, after which the account holds regular deployed code instead of the delegation indicator, so the signer account can end up with real code. subEndTimes is written only at line 187.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: subscribe compares the ECDSA recovery directly with signerWallet (lines 167-177), so a signer contract answering ERC-1271 would not be consulted.
- Ruled out: the key is set: signerWallet() is 0xBEA27f00dd8a062F614d8C7fF8FA0f61023202CE at the block, an off-chain signing key with no code and no outgoing transaction, so its signatures recover today.
- Ruled out: the path is open: buyEnabled() is true at the block and the owner, a Safe 1.3.0 with threshold 2, seven owners and nonce 11, can call changeSigner.
- Ruled out: no other function grants a subscription: subEndTimes is written only at line 187, inside subscribe.
- Ruled out: the signature is the operator's, not the buyer's: the message names msg.sender but is signed by signerWallet, so a buyer whose account takes real code can still buy.
- Ruled out: no fixed gas amount: the source calls ECDSA.recover with all gas, and the dossier has no replay of a transaction failing on its sender's gas limit, so no gas issue is claimed here.
- Ruled out: an EIP-7702 delegation at the signer still recovers under EIP-8151, which exempts delegation indicators, so only real code at that account breaks it.
- Ruled out: the dossier's recovery table lists this signer for 14 recoveries up to block 22,267,697; the transaction cited in Evidence is one of them and its signature recovers to 0xBEA27f00dd8a062F614d8C7fF8FA0f61023202CE when checked off chain.
- Ruled out: copies: the code family holds one address, this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
