---
id: contract-f3a0d4dc-fixed-signer
format: 2
title: VES owner's deposit locks if the fixed signer key moves to real code
status: confirmed
severity: CRITICAL
justification: The owner sends the fixed signer's signature; only the signer's own account can vouch, and nothing replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  name: VES
  code: verified
  code_url: https://etherscan.io/address/0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46#code
  proxy_of: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  copies: 1
  upgradeable: 'no'
  admin: '0x8f643acb27486c51012af4ffe39f87acbacc27be'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Sign each owner's withdrawal before the signer key's account takes real code; the owner cannot make that
  account vouch.
evidence_level: source
checks:
- id: clone
  bytecode: '0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  has: 363d3d373d3d3d363d73e1f7e5116b900ab45b3379e2bf67d67f85ce33625af4
  says: the address is an EIP-1167 clone that delegates every call to VES 0xe1f7e511
  for:
  - evidence-1
  - justification
  - proxy_of
  - upgradeable
- id: name
  source: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  file: contracts/VES.sol
  line: 15
  has: 'contract VES is Initializable, OwnableUpgradeable {'
  says: the verified source of the implementation names the contract VES
  for:
  - name
- id: const
  source: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  file: contracts/VES.sol
  lines:
  - 27
  - 28
  has: '0x0DAA8Ac1Eb345acDC639dc387B57c8b954e64A93'
  says: the signer is a constant fixed in the code, with no setter
  for:
  - action
  - evidence-1
  - justification
  - upgradeable
  - what
- id: constbc
  bytecode: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  has: 0daa8ac1eb345acdc639dc387b57c8b954e64a93
  says: the deployed VES code holds the signer address as a constant
  for:
  - notes
- id: sigcheck
  source: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  file: contracts/VES.sol
  line: 148
  has: SignerVerification.isMessageVerified(signer, signature, message)
  says: withdraw requires the signature to verify against the constant signer
  for:
  - action
  - evidence-1
- id: recover
  source: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  file: contracts/libs/SignerVerifiation.sol
  line: 12
  has: return recoverSigner(getPrefixedHashMessage(concatenatedParams), signature) == signer;
  says: the library accepts a signature only if ecrecover returns the signer
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  file: contracts/libs/SignerVerifiation.sol
  line: 27
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - notes
- id: wd
  source: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  file: contracts/VES.sol
  lines:
  - 128
  - 132
  has: ) public onlyOwner {
  says: withdraw can be called by the owner alone
  for:
  - action
  - what
  - justification
- id: transfer
  source: '0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362'
  file: contracts/VES.sol
  line: 151
  has: IERC20(VESToken).transfer(msg.sender, _amount);
  says: after the signature check withdraw sends the VES to the owner
  for:
  - what
- id: sigreq
  call: '0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  data: '0x744fb6ca00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000016345785d89ffff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8f643acb27486c51012af4ffe39f87acbacc27be'
  reverts_with: Signature is wrong
  says: the owner's withdraw of the 1,000 VES with a wrong signature reverts
  for:
  - what
- id: notowner
  call: '0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  data: '0x744fb6ca00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000016345785d89ffff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0daa8ac1eb345acdc639dc387b57c8b954e64a93'
  reverts_with: '0x118cdaa7'
  says: the signer itself cannot call withdraw, it is not the owner
  for:
  - notes
- id: owner
  call: '0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  fn: owner()(address)
  is: '0x8f643acb27486c51012af4ffe39f87acbacc27be'
  says: the owner of this clone at the block
  for:
  - what
  - whose
- id: init
  call: '0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  fn: isInitialized()(bool)
  is: true
  says: this clone was initialized at its own address
  for:
  - notes
- id: bal
  call: '0x387f0314a91cd878a6a62f6a58dfbdc4c93be496'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  is: '1000000000000000000000'
  says: the clone holds 1,000 VES (18 decimals)
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  is: '0'
  says: the clone holds no ETH
  for:
  - notes
- id: funded
  logs: '0x387f0314a91cd878a6a62f6a58dfbdc4c93be496'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000008f643acb27486c51012af4ffe39f87acbacc27be'
  - '0x000000000000000000000000f3a0d4dc57dfbffbd2bd74d32bbc94fefd127b46'
  from: 20941330
  to: 20941330
  count: 1
  has: 3635c9adc5dea00000
  says: in its creation block the owner sent the clone 1,000 VES
  for:
  - evidence-2
  - what
  - whose
- id: fundtx
  tx: '0xa3b9ddde63c7a71fd8e067fa041dc4421ce2e091e5392e0ee14441e5e04efa8d'
  to: '0xa9ee3cd5e12103276c890d3a1e6f68970d0a9ef1'
  ok: true
  says: the owner's call to the VES factory that created and funded this clone succeeded
  for:
  - evidence-2
  - whose
- id: signercode
  code: '0x0daa8ac1eb345acdc639dc387b57c8b954e64a93'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3a0d4dcb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but a notice must say what to do first and the code settles it: e.g. ''Before
    moving the signer key to code, sign withdrawals so each owner can take its VES out, or use an EIP-7702 delegation.'';
    facts: Upgradeable shows ''not established'' though the address is an EIP-1167 clone of non-upgradeable code
    with a constant signer; it can be ''no'', backed by the clone check. (the card was edited after this answer)'
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VES clone (EIP-1167 of 0xe1f7e511, made by factory 0xa9ee3cd5), initialized, holds 1,000 VES its
    owner paid in: the owner-only withdraw releases them only with a signature recovering to the constant signer
    0x0daa8ac1, which nothing can replace: PQ-17 INFORMATIONAL notice, funds-locked if the key holder migrates unprepared.
    The refuter objected that the action was empty and upgradeable unset; the reader added the action (sign each
    owner''s withdrawal before moving the key to code, or use an EIP-7702 delegation) and upgradeable no (clone
    of code with a constant signer), and dropped the key-holder question to the mechanism. Other clones 0xcd295ed5,
    0xbd3fb2c1, 0xd3bf8000, 0x6f18addd, 0xbac9a6e7 are its copies.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (VES.sol:128-151) needs ecrecover to return the constant signer (lines 27-28, library line 12); sigreq reverts on a wrong signature; 1,000 VES held (bal)"
  claims: "9dec952eb5a34e7323885e3eb4f4bae91f19ff8f612418f362af13d1b91e2cc2"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner-only withdraw (VES.sol:128-151) needs the constant signer's signature (lines 27-28); notowner shows signer is not owner, so the owner loses and cannot make it vouch"
  claims: "578573abcd5d22192878dd5829c676b9fe0f3bbc92252662321a971abcc530eb"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "46e4add4a299f50fbe61710058e1dc9e9ac9d2d3668ef64da571950fe2275506"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks and header facts re-ran ok, no other card covers this issue; the owner loses the VES and only the fixed signer's account could vouch: CRITICAL by R3/R4."
  claims: "46e4add4a299f50fbe61710058e1dc9e9ac9d2d3668ef64da571950fe2275506"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 18 checks and header facts re-ran ok; the name VES and proxy_of 0xe1f7e511 are backed by the clone and source checks, and the code is verified at the implementation: CRITICAL by R3/R4."
  claims: "66b7ebc3a8fef2af69328ee089b03d91be06f27dac171b23db71e6aca8fe2c27"
related: []
---

## What happens

This VES contract holds 1,000 VES its owner paid in and pays them back only in the owner's own withdraw, with a signature from a key fixed in the code. If that key's account takes real code, it fails: a warm signer does not help, and only the signer's own account can vouch.

## Evidence

- [withdraw](https://sourcify.dev/server/repo-ui/1/0xe1f7e5116b900ab45b3379e2bf67d67f85ce3362) in the code this clone runs accepts only a signature that recovers to the constant signer.
- The owner [paid in](https://etherscan.io/tx/0xa3b9ddde63c7a71fd8e067fa041dc4421ce2e091e5392e0ee14441e5e04efa8d) the 1,000 VES this address still holds.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone that delegates every call to VES 0xe1f7e511. withdraw(amount, validTo, signature) is onlyOwner; it builds a string of the caller, this address, the amount and validTo, and calls the linked library SignerVerification (0x41369433), whose isMessageVerified recovers the signature with ecrecover and compares it with the constant signer 0x0DAA8Ac1. On a match it transfers the VES to the owner. VES functions: initialize (initializer, already run), addVESToBalance (onlyOwner, pulls VES in), withdraw, getVESBalance, owner, transferOwnership, renounceOwnership, rewardsOwner, isFinish, isInitialized, VESToken and receive; withdraw is the one that sends VES out. The clone has no upgrade path, and the signer is a compile-time constant with no setter. Who holds the signer key 0x0daa8ac1 is not shown on chain; the notice applies to whoever does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: isMessageVerified only compares the ecrecover result with the constant (library lines 7-28).
- Ruled out: a direct path for the signer: withdraw called from the signer address reverts with OwnableUnauthorizedAccount (check notowner).
- Ruled out: an unused address: owner set, initialized, and holding 1,000 VES at the block (checks owner, init, bal).
- Ruled out: copies: factory 0xa9ee3cd5 made five other clones of this code (nonces 1, 3-6: 0xcd295ed5, 0xbd3fb2c1, 0xd3bf8000, 0x6f18addd, 0xbac9a6e7), each with its own owner and VES balance; they are separate rows, not this card.
- Ruled out: a signer that already has real code: 0x0daa8ac1 has no code at the block (check signercode).
- Ruled out: a rated break by itself: no fixed gas is given to the precompile; the library uses the plain ecrecover builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: the owner sends the fixed signer's signature, and only the signer's own account could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
