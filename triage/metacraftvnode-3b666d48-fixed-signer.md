---
id: metacraftvnode-3b666d48-fixed-signer
format: 2
title: MetaCraft node sales stop if the voucher key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: If the voucher key takes real code, buyers' purchases fail and they can't make it vouch; no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  name: MetaCraftVNode
  code: verified
  code_url: https://etherscan.io/address/0x3b666d48c3f02bfa59a196f8ee2fc28506781220#code
  copies: 2
  family: '0x4a2d80b54c639fd03ea617a4b42c4d3485cc1f47f93e0f6b59f16d8320c6d7ed'
  upgradeable: 'no'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: third-party
action: Deploy a sale whose voucher key a function can replace before that key's account takes real code; an EIP-7702
  delegation is safe.
evidence_level: source
checks:
- id: buy
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  lines:
  - 3113
  - 3114
  has: bool isVerified = verified(publicKey,challenge, signature);
  says: buyNode requires a signature that verifies against publicKey
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 3237
  has: address recoveredSigner = ethSignedMessageHash.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 3240
  has: return (recoveredSigner == expectedSigner);
  says: the recovered address is only compared with the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 3111
  has: getChallenge(timestamp, nonce, parentAddress, msg.sender)
  says: the voucher is bound to the buyer who sends the call
  for:
  - what
- id: keydecl
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 2759
  has: address public publicKey = address(0xEe8b45a0c599e8E6512297f99687BF5FE3359147);
  says: the key is set at its declaration
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selfcalls
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  lines:
  - 2928
  - 2933
  has: if (_type == TransactionType.SetSalesAddress && selector == this.setFeeAddress.selector) return true;
  says: the multisig can only call setOwner, setLockHalt and setFeeAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 3131
  has: ERC20Token.safeTransferFrom(msg.sender, feeAddress, mintPrice);
  says: the buyer pays the price in the sale token
  for:
  - what
- id: token
  call: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  fn: ERC20Token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the sale token is USDT
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related:
- metacraftvnode-33fb159d-fixed-signer
---

## What happens

This contract sells node NFTs for USDT. buyNode accepts a purchase only with a voucher signed by one key fixed in the contract. If that key's account takes real code, every purchase is refused. Buyers send the call and cannot make the key vouch, and no function replaces it.

## Evidence

- [buyNode](https://repo.sourcify.dev/1/0x3b666d48c3f02bfa59a196f8ee2fc28506781220) reverts unless the voucher's ECDSA signer equals publicKey; the code never asks that account.
- [publicKey](https://repo.sourcify.dev/1/0x3b666d48c3f02bfa59a196f8ee2fc28506781220) is set where it is declared; the multisig can only change owners, the lock flags and the fee address.

## Reviewer notes

### Mechanism

The same code family as 0x33fb159d24b455273b415ee19b135d30e67e21ec (the same code), whose reviewed card (metacraftvnode-33fb159d-fixed-signer) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (token) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check minted and what rests on it (evidence-3), because it gives FAIL: 0.
- Left out here: check held and what rests on it (whose), because it gives FAIL: 0.
- Left out with those parts: check keyval.
- Left out with those parts: check keycode.
- Left out with those parts: check keynonce.
- Left out with those parts: check halted.
- Left out with those parts: check owner1.
- Left out with those parts: check owner6.

### History

- 2026-12-27: Written by script from the reviewed card of the same code (metacraftvnode-33fb159d-fixed-signer), by tools/copies.py; no reader has read this address.
