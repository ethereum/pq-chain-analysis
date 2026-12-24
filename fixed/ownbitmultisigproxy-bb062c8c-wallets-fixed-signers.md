---
id: ownbitmultisigproxy-bb062c8c-wallets-fixed-signers
format: 2
title: Ownbit 2-of-3 wallet locks if its owner and two signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if key holders move to real code; the owner can replace the signers with one signature first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbb062c8c525c5b27c7ca61d4532909a7620c7aab"
  name: "OwnbitMultiSigProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbb062c8c525c5b27c7ca61d4532909a7620c7aab#code
  proxy_of: "0x7f5c363b60c5304360e8956de5b1ace1ee8e94f9"
  copies: 2
  family: "0x9845fb3e25fd036faaa106c8f8febae41678857f82e96a2d01ea0d9174b0b8a8"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Move the funds, or replace the signers by the owner's signature, before the owner or two signers take real code.
evidence_level: source
checks:
- id: proxy
  bytecode: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  has: 7f5c363b60c5304360e8956de5b1ace1ee8e94f9
  says: the proxy's code holds one fixed implementation address and no way to change it
  for: [proxy_of, upgradeable, notes]
- id: signer-sig
  source: '0x7f5c363b60c5304360e8956de5b1ace1ee8e94f9'
  file: OwnbitMultiSig_EnterpriseWeighted.sol
  lines: [198, 200]
  has: "require(isSigner[a], \"not signer\");"
  says: a spend counts only signatures that ecrecover returns a signer for
  for: [what, evidence-1, justification]
- id: owner-sig
  source: '0x7f5c363b60c5304360e8956de5b1ace1ee8e94f9'
  file: OwnbitMultiSig_EnterpriseWeighted.sol
  lines: [264, 266]
  has: "require(isOwner[a], \"not owner\");"
  says: a change of signers or owners counts only signatures that ecrecover returns an owner for
  for: [what, evidence-1, justification, action]
- id: change-signers
  source: '0x7f5c363b60c5304360e8956de5b1ace1ee8e94f9'
  file: OwnbitMultiSig_EnterpriseWeighted.sol
  lines: [293, 308]
  has: "uint256 ok = _verifyOwnerSigsCount(m, vs, rs, ss);"
  says: changeSigners needs owner signatures and checks nothing about who sends it
  for: [what, action, justification]
- id: own-1271
  source: '0x7f5c363b60c5304360e8956de5b1ace1ee8e94f9'
  file: OwnbitMultiSig_EnterpriseWeighted.sol
  line: 412
  has: "return _isValidAggregateSignature(getMessageHash(hash), signatures) ? ERC1271_MAGICVALUE : ERC1271_INVALID;"
  says: the wallet's own ERC-1271 answer rests on its signers' signatures
  for: [notes]
- id: owners
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  fn: getOwners()(address[])
  is: ["0x09e1f75ed0954fcd8bf5964fb3a63a8b7bf8cc28"]
  says: the wallet has one owner
  for: [what, evidence-2]
- id: owner-required
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  fn: getOwnerRequired()(uint256)
  is: 1
  says: one owner signature changes the signers
  for: [what, action]
- id: signers
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  fn: getSigners()(address[])
  is: ["0x7ea6b90853eb4ba7d40efd7ba954f354b9c70869", "0xb01342c9ddabc24591e43c2259bcb4cb7ffa3874", "0xe567b1afa99220f493c4c3f7049ce1b012617257"]
  says: the wallet has three signers
  for: [what, evidence-2]
- id: weights
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  fn: getSignerWeights()(uint256[])
  is: [1, 1, 1]
  says: each signer has weight one
  for: [what]
- id: sign-required
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  fn: getSignRequired()(uint256)
  is: 2
  says: a spend needs a weight of two
  for: [what, evidence-2]
- id: owner-eoa
  code: '0x09e1f75ed0954fcd8bf5964fb3a63a8b7bf8cc28'
  is: empty
  says: this key's account has no code at the block, so its signature recovers today
  for: [evidence-2]
- id: signer-1-eoa
  code: '0x7ea6b90853eb4ba7d40efd7ba954f354b9c70869'
  is: empty
  says: this key's account has no code at the block, so its signature recovers today
  for: [evidence-2]
- id: signer-2-eoa
  code: '0xb01342c9ddabc24591e43c2259bcb4cb7ffa3874'
  is: empty
  says: this key's account has no code at the block, so its signature recovers today
  for: [evidence-2]
- id: signer-3-eoa
  code: '0xe567b1afa99220f493c4c3f7049ce1b012617257'
  is: empty
  says: this key's account has no code at the block, so its signature recovers today
  for: [evidence-2]
- id: spend-two
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  from: '0x3333333333333333333333333333333333333333'
  data: '0x7c99df4a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022c217403dd3c157871ca36c34e1bb0bfc6ab46c05d115c76e6fe220f3548f82a0bd2fe8776756cb8e2d26e0a300cde3cc813c333f99d58c5e202b359b13ab66700000000000000000000000000000000000000000000000000000000000000025f63d3c96086bfa5d0daf4f842e08c701fe770f0e1c34fdff92e492176dadb11118e81d5f84af05d6c0adb25e7f64ea6d08ca45f8e3dd2c06f5f7386574214940000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab':
      stateDiff:
        '0xe43fa4ca28cb1d7042f5c858ec0ffb1c4644094500219738430e2f9d5f6cec9b': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xb3f1151616903c8026b3aa38c8b1dad0160682911821a068969b3a89b4da6ddb': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xed0ece4bbe9e8d649175535c5ef956daccb7b66b7b427e74b88b56b685ee55a8': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc0be9050cee0fa74355d9fe04e0cc85fb307c71262468a128e22eb01c21e5e33': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x'
  says: with two test keys set as signers, a spend both signed goes through from an outside sender
  for: [what, evidence-1]
- id: spend-one
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  from: '0x3333333333333333333333333333333333333333'
  data: '0x7c99df4a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012c217403dd3c157871ca36c34e1bb0bfc6ab46c05d115c76e6fe220f3548f82a00000000000000000000000000000000000000000000000000000000000000015f63d3c96086bfa5d0daf4f842e08c701fe770f0e1c34fdff92e492176dadb110000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab':
      stateDiff:
        '0xe43fa4ca28cb1d7042f5c858ec0ffb1c4644094500219738430e2f9d5f6cec9b': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xb3f1151616903c8026b3aa38c8b1dad0160682911821a068969b3a89b4da6ddb': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xed0ece4bbe9e8d649175535c5ef956daccb7b66b7b427e74b88b56b685ee55a8': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc0be9050cee0fa74355d9fe04e0cc85fb307c71262468a128e22eb01c21e5e33': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: insufficient signer weight
  says: the same spend with one signature is refused
  for: [what]
- id: change-by-owner-sig
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  from: '0x3333333333333333333333333333333333333333'
  data: '0x288a785300000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a344f91b4cdedec03e617012e14a6fe38e5af69fbb79bd8b932e6917e97731e700000000000000000000000000000000000000000000000000000000000000016d295490ba5c345bd559c00fc873bfbd80ce1a65584e014a3bfdedb4fd843d56'
  override:
    '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab':
      stateDiff:
        '0x278ede3f666d816ed125e29e6ecf3ab7442a98606521d843b9d05a93b5ad7d7f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x'
  says: with a test key set as owner, that key's signature alone replaces the signers
  for: [what, action, justification]
- id: owner-direct
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  from: '0x09e1f75ed0954fcd8bf5964fb3a63a8b7bf8cc28'
  data: '0x288a785300000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a344f91b4cdedec03e617012e14a6fe38e5af69fbb79bd8b932e6917e97731e700000000000000000000000000000000000000000000000000000000000000016d295490ba5c345bd559c00fc873bfbd80ce1a65584e014a3bfdedb4fd843d56'
  reverts_with: not owner
  says: the owner's own call without its signature is refused
  for: [what, notes]
- id: last-spend
  tx: '0xf228400997a3353030d27f34d9a3db59b1a932a67475fe9d18d47c3933cb2746'
  to: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  ok: true
  says: the wallet spent through a relayed call at block 26,559,353
  for: [evidence-3, whose]
- id: spends
  call: '0xbb062c8c525c5b27c7ca61d4532909a7620c7aab'
  fn: getSpendNonce()(uint256)
  is: 6
  says: the wallet has made six spends
  for: [evidence-3, whose]
- id: owner-nonce
  nonce: '0x09e1f75ed0954fcd8bf5964fb3a63a8b7bf8cc28'
  is: 0
  says: this key's account has never sent a transaction, so others send the wallet's spends
  for: [evidence-3, notes]
- id: signer-1-nonce
  nonce: '0x7ea6b90853eb4ba7d40efd7ba954f354b9c70869'
  is: 0
  says: this key's account has never sent a transaction, so others send the wallet's spends
  for: [evidence-3, notes]
- id: signer-2-nonce
  nonce: '0xb01342c9ddabc24591e43c2259bcb4cb7ffa3874'
  is: 0
  says: this key's account has never sent a transaction, so others send the wallet's spends
  for: [evidence-3, notes]
- id: signer-3-nonce
  nonce: '0xe567b1afa99220f493c4c3f7049ce1b012617257'
  is: 0
  says: this key's account has never sent a transaction, so others send the wallet's spends
  for: [evidence-3, notes]
- id: copy-code
  code: '0x6dc0d1dbabb0ee5cd35cd1329f159c3133ac7fe7'
  is: contract
  bytes: 176
  says: a second address has code of the same length as this wallet
  for: [notes]
- id: copy-same
  bytecode: '0x6dc0d1dbabb0ee5cd35cd1329f159c3133ac7fe7'
  has: 60806040526004361015603c575b365f80375f803681737f5c363b60c5304360e8956de5b1ace1ee8e94f95af43d5f803e156038573d5ff35b3d5ffd5b5f3560e01c635c60da1b03600d57346076575f366003190112607657737f5c363b60c5304360e8956de5b1ace1ee8e94f960805260206080f35b5f80fdfea26469706673582212201259f71a613760e58d54ad41111c88329abb20c587ee8c22947127dd74db19a164736f6c63430008240033
  says: that address runs this wallet's whole proxy code, the same fixed implementation
  for: [notes]
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0xbb062c8c525c5b27c7ca61d4532909a7620c7aab']
  is: 0
  says: the wallet holds no USDT, the token its last spend sent
  for: [notes]
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xbb062c8c525c5b27c7ca61d4532909a7620c7aab']
  is: 1380
  says: the wallet holds 0.001380 USDC
  for: [notes]
- id: lookalike-held
  call: '0x61bed6bbb0f8088b41fb394d740ca28a45192995'
  fn: balanceOf(address)(uint256)
  args: ['0xbb062c8c525c5b27c7ca61d4532909a7620c7aab']
  reverts: true
  says: the other token sent to the wallet answers no balance
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-e019-77d1-a239-ae6d0dd237fd, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spend (198-200) and changeSigners (264-266, 293-313) count only ecrecover'd stored keys; test-key calls, owners, signers, thresholds and key nonces all re-read as stated"
  claims: "92266be2e45fe599c38349d133c08806171b6e452f632d561c1acbc035127887"
- who: "skylenet:T-01a2a9d6-e019-77d1-a239-ae6d0dd237fd, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers and owner lose; spend and changeSigners do not read msg.sender, so a signer or the owner sends the transaction and first calls each migrated key's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet spends on the ECDSA signatures of two of its three signers. If signers' accounts take real code, only its single owner can replace them, and only by its own ECDSA signature, not a direct call. Once the owner and two signers have real code, nothing moves its funds.

## Evidence

- [Spending and changing signers](https://etherscan.io/address/0x7f5c363b60c5304360e8956de5b1ace1ee8e94f9#code) both count only signatures that ecrecover returns a stored signer or owner for.
- The [wallet](https://etherscan.io/address/0xbb062c8c525c5b27c7ca61d4532909a7620c7aab#readProxyContract) has one owner and three signers, needs two signers to spend, and none of the four accounts has code.
- It has made six spends; the [last](https://etherscan.io/tx/0xf228400997a3353030d27f34d9a3db59b1a932a67475fe9d18d47c3933cb2746) was sent by an account that is none of its keys.

## Reviewer notes

### Mechanism

The proxy delegates every call to an implementation fixed in its code (OwnbitMultiSigV21(Proxy).sol line 5); neither has an upgrade function. spend (163-187) recovers each signature with ecrecover (198), requires a stored signer (200), distinct signers and a total weight of signRequired (177); it has no other guard and never reads msg.sender. changeOwners (274-290) and changeSigners (293-313) count owner signatures the same way (264-266), ownerRequired of them, and also ignore msg.sender. Under EIP-8151 a key whose account has real code recovers to zero, and the call reverts. The wallet's own isValidSignature answers other contracts; it never asks a signer by ERC-1271. initialize (73-106) refuses once owners or signers are set.

### Checks

- At block 26,700,000: one owner (ownerRequired 1), three signers of weight 1, signRequired 2, spendNonce 6, configNonce 0 (the signers were never changed). None of the four keys has code or has sent a transaction.
- Re-run with two fresh test keys set as signers, and a third as owner, by stateDiff at 30M gas: a spend both sign passes from an outside sender and from a signer; one signature reverts (insufficient signer weight); keys not stored as signers revert (not signer); one owner signature replaces the signers; the same call without the owner key stored reverts (not owner).
- Holds no ETH, no USDT and 0.001380 USDC at the block. Transfer records show one other token sent to it: a lookalike with no balance answer.
- Copies: creation records match this runtime code at one other address, 0x6dc0d1dbabb0ee5cd35cd1329f159c3133ac7fe7 (spendNonce 5); it has no card.
- Ruled out: an exit without a signature: no function other than spend sends funds.
- Amended text: the holders lose, and spend and changeSigners do not read msg.sender. A signer or the owner sends the transaction itself and first calls each migrated key's wallet, which vouches for its own signature, as for the other Ownbit wallets of this pattern. The relayer that sends today is no set party: the holders do not need it.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader: rating kept; copies set to 2; covered by a vouch, so filed in fixed/.
