---
id: subscription-80c162bd-rotate-signer-before-migrating
format: 2
title: Subscription purchases stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases revert if the signer's account takes real code, but the owner can replace the key before
  that with one call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80c162bd592f58ece113404befd5dd24fdf35a49'
  name: Subscription
  code: verified
  code_url: https://etherscan.io/address/0xe6d1065899956be4fa1e3c5459159c4b8bf77274#code
  proxy_of: '0xe6d1065899956be4fa1e3c5459159c4b8bf77274'
  copies: 2
  family: cf63ddf23d9ba4fd946294053d7c8438
  upgradeable: 'yes'
  admin: '0x850ea2e1745edd7f567a9fca2a53f05a13d1aff5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 55
impact: liveness
action: Replace the signer key with changeSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: sig-eth
  source: '0xe6d1065899956be4fa1e3c5459159c4b8bf77274'
  file: contracts/Subscription.sol
  lines:
  - 177
  - 189
  has: signerWallet != ECDSA.recover(
  says: the ETH purchase recovers the signature with ECDSA and reverts unless it equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sig-token
  source: '0xe6d1065899956be4fa1e3c5459159c4b8bf77274'
  file: contracts/Subscription.sol
  lines:
  - 242
  - 262
  has: signerWallet != ECDSA.recover(
  says: the token purchase applies the same signature check against the stored signer
  for:
  - evidence-1
  - what
- id: allowed
  source: '0xe6d1065899956be4fa1e3c5459159c4b8bf77274'
  file: contracts/Subscription.sol
  lines:
  - 484
  - 486
  has: if (!allowedTokens[token])
  says: a purchase requires the token to be allowed
  for:
  - what
- id: change
  source: '0xe6d1065899956be4fa1e3c5459159c4b8bf77274'
  file: contracts/Subscription.sol
  lines:
  - 334
  - 346
  has: external checkAddressZero(newSigner) onlyOwner
  says: changeSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-set
  source: '0xe6d1065899956be4fa1e3c5459159c4b8bf77274'
  file: contracts/Subscription.sol
  line: 345
  has: signerWallet = newSigner;
  says: changeSigner writes the new key into storage
  for:
  - action
  - evidence-3
- id: owner
  call: '0x80c162bd592f58ece113404befd5dd24fdf35a49'
  fn: owner()(address)
  is: '0x850ea2E1745EDD7F567A9FCa2a53f05A13D1AFF5'
  says: the owner that can call changeSigner
  for:
  - action
  - evidence-3
  - justification
- id: ownernonce
  nonce: '0x850ea2e1745edd7f567a9fca2a53f05a13d1aff5'
  is: 28
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  call: '0x80c162bd592f58ece113404befd5dd24fdf35a49'
  fn: signerWallet()(address)
  is: '0xBEA27f00dd8a062F614d8C7fF8FA0f61023202CE'
  says: the signer key stored in the contract at the block
  for:
  - what
- id: signercode
  code: '0xbea27f00dd8a062f614d8c7ff8fa0f61023202ce'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: buy
  call: '0x80c162bd592f58ece113404befd5dd24fdf35a49'
  fn: buyEnabled()(bool)
  is: true
  says: buying is enabled at the block
  for:
  - what
- id: eth-allowed
  call: '0x80c162bd592f58ece113404befd5dd24fdf35a49'
  fn: allowedTokens(address)(bool)
  args:
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is: true
  says: ETH is an allowed purchase token
  for:
  - what
- id: tx
  tx: '0xb1dd2972a68b9c954b14736bb92f0a6cbe168eda657a693789006379c6400924'
  to: '0x80c162bd592f58ece113404befd5dd24fdf35a49'
  ok: true
  says: a real subscribeWithToken purchase at this address succeeded
  for:
  - evidence-2
- id: signer-at-tx
  call: '0x80c162bd592f58ece113404befd5dd24fdf35a49'
  fn: signerWallet()(address)
  is: '0xBEA27f00dd8a062F614d8C7fF8FA0f61023202CE'
  at: 22351962
  says: the stored signer was the same key when that purchase succeeded
  for:
  - evidence-2
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address for a recovered account with real code and still returns one for an EIP-7702
    delegation
  for:
  - what
- id: subscribed
  logs: '0x80c162bd592f58ece113404befd5dd24fdf35a49'
  topic: '0x515c898ca4acd651001089280510403193c79aa1392bff857ecc30c22199018e'
  topics:
  - '0x0000000000000000000000000b40b7ce5391713dbfda689c6eefa7b5257235d5'
  from: 22351962
  to: 22351962
  min: 1
  says: the contract emitted Subscribed for that buyer in the block of that transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80c162bd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Subscription: a PQ-17 migration notice, kept. The EIP-1967 proxy 0x80c162bd runs the logic 0xe6d10658;
    both purchase functions compare ECDSA.recover with signerWallet(), which is 0xBEA27f00…, an EOA with no code
    and nonce 0, and the live owner 0x850ea2e1… can rotate it with changeSigner (a call from the owner succeeds,
    a non-owner reverts). The purchase path is live: buyEnabled is true, ETH is allowed and the feed is fresh. The
    address holds /bin/bash and nothing else moves funds out. The old note''s setTokenPriceFeed is not a signer
    setter (it writes price feeds). INFORMATIONAL, PQ-17, liveness. The refuter agreed with no objection; the study
    counts one more address running this code, whose state this card does not state.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: both purchase functions recover with ECDSA and require signerWallet (sig-eth, sig-token), the signer 0xBEA27f00 has no code and nonce 0, changeSigner is onlyOwner and the owner 0x850ea2e1 is a live EOA whose call succeeds while a stranger's reverts, buying is enabled with a fresh ETH feed, a real purchase succeeded, and no ERC-1271 path or fixed gas exists. The loss is only for the signer's own account moving to real code, and the owner can rotate the key first, which is the PQ-17 notice."
  claims: "c199089dec8176bafb0a869f772038c250301188880bffe9dbccba9d1d6eab11"
related: []
---

## What happens

This contract sells subscriptions for ETH or allowed tokens, and every purchase needs a signature from one signer key stored in it. Buying is enabled. If that key's account takes real code before the owner replaces it, all purchases revert; an EIP-7702 delegation keeps working.

## Evidence

- [Verified source](https://etherscan.io/address/0xe6d1065899956be4fa1e3c5459159c4b8bf77274#code) recovers each purchase signature with ECDSA and reverts unless it equals the stored signer.
- A real purchase [0xb1dd2972…](https://etherscan.io/tx/0xb1dd2972a68b9c954b14736bb92f0a6cbe168eda657a693789006379c6400924) succeeded: the contract emitted Subscribed for the buyer in that block, when the stored signer was [0xBEA27f00…](https://etherscan.io/address/0xBEA27f00dd8a062F614d8C7fF8FA0f61023202CE), an account with no code.
- `changeSigner`, which replaces the key, is onlyOwner; the [owner](https://etherscan.io/address/0x850ea2E1745EDD7F567A9FCa2a53f05A13D1AFF5) can call it.

## Reviewer notes

### Mechanism

Both purchase functions build a hash from the caller and the purchase parameters, recover it with ECDSA.recover and compare the result with signerWallet: subscribeWithETH at Subscription.sol lines 177-189, subscribeWithToken at lines 242-262, each reverting with InvalidSignature on a mismatch. changeSigner (lines 334-346, onlyOwner) writes signerWallet at line 345. At block 26,438,999 signerWallet is 0xBEA27f00dd8a062F614d8C7fF8FA0f61023202CE, an account with empty code and nonce 0; owner() is 0x850ea2E1745EDD7F567A9FCa2a53f05A13D1AFF5, an account with nonce 28. Buying is enabled and ETH is an allowed token. A real subscribeWithToken transaction at block 22,351,962 succeeded, and signerWallet was the same key then, so its signature recovered to the stored signer. Under EIP-8151 the precompile returns no data when the recovered account has real code (a 7702 delegation still returns the address), so ECDSA.recover cannot produce the signer and the purchase reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 or other route for a signer with code: the verified source has no isValidSignature, and both purchase functions compare only with signerWallet.
- Ruled out: Not a signature another party holds and the contract re-checks later: it is checked in the same call that buys, so nothing is voided for a counterparty and the rated re-check row does not apply.
- Ruled out: No fixed gas amount on the recovery: both functions call ECDSA.recover with all gas, the scan found no constant, and the dossier has no replay, so nothing fails with nobody migrating.
- Ruled out: The signed path is open at the block: buying is enabled, the signer is set to an account with empty code, and ETH is allowed; this is not a sale that ended.
- Ruled out: The signer is an EOA today (code empty, nonce 0), so nothing is broken at the block; the notice is for the day that account adopts real code.
- Ruled out: The contract is upgradeable by the owner (UUPS, _authorizeUpgrade onlyOwner, lines 496-498), so an upgrade is a second fix; the card names the cheaper key rotation.
- Ruled out: This address is the proxy in use (55 calls in the 90 days to block 26,024,131); the study counts one more address running the same code, whose state this card does not state.
- Ruled out: Value read at the block is 0 ETH and no priced tokens, so the card claims no money at stake; unpriced token balances were not read.
- Ruled out: The old row also named setTokenPriceFeed as a function that replaces the signer; it writes price feeds (TokenRegistry.sol lines 31-69), not the signer, so the card names only changeSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
