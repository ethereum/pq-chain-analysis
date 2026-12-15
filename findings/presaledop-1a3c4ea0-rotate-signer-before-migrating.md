---
id: presaledop-1a3c4ea0-rotate-signer-before-migrating
format: 2
title: Dop presale stops selling if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  name: PreSaleDop
  project: dop
  code: verified
  code_url: https://etherscan.io/address/0x1a3c4ea05881817628087a065cd7b4e5bd82085d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x226ee632a76e902f0fb549d3d18adf357c3c0162'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before that key's account moves to real code, if sales are to reopen.
evidence_level: source
checks:
- id: recover
  source: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  file: contracts/PreSaleDop.sol
  lines:
  - 567
  - 577
  has: ECDSA.recover(
  says: the recovered address must equal signerWallet or the call reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: msg
  source: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  file: contracts/PreSaleDop.sol
  line: 564
  has: abi.encodePacked(msg.sender, code, deadline)
  says: the signed message binds the buyer, the code and the deadline
  for:
  - what
- id: buy-eth
  source: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  file: contracts/PreSaleDop.sol
  line: 420
  has: _verifyCode(code, deadline, v, r, s);
  says: purchaseWithEth checks the signature
  for:
  - evidence-1
  - what
- id: buy-usdt
  source: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  file: contracts/PreSaleDop.sol
  line: 475
  has: _verifyCode(code, deadline, v, r, s);
  says: purchaseWithUsdt checks the signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  file: contracts/PreSaleDop.sol
  lines:
  - 324
  - 333
  has: signerWallet = newSigner;
  says: changeSigner (onlyOwner) replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: newround
  source: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  file: contracts/PreSaleDop.sol
  lines:
  - 233
  - 237
  has: external onlyOwner
  says: createNewRound, owner only, opens a new sale round
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  fn: owner()(address)
  is: '0x226ee632a76e902f0fb549d3d18adf357c3c0162'
  says: the owner who can replace the signer and open rounds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x226ee632a76e902f0fb549d3d18adf357c3c0162'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x226ee632a76e902f0fb549d3d18adf357c3c0162'
  is: 23
  says: the owner has sent 23 transactions
  for:
  - notes
- id: signer
  call: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  fn: signerWallet()(address)
  is: '0x3b0c9401816142a2af1064a2975825fe98925fd3'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x3b0c9401816142a2af1064a2975825fe98925fd3'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: count
  call: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  fn: getRoundCount()(uint8)
  is: 2
  says: two rounds were created
  for:
  - what
- id: round2
  call: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  fn: rounds(uint8)(uint256,uint256,uint256)
  args:
  - 2
  is:
  - 1693514400
  - 1693515600
  - 25000000000000000
  says: the last round ended at 1693515600, 2023-08-31
  for:
  - what
- id: buy
  call: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  fn: buyEnable()(bool)
  is: true
  says: buying is enabled; only the ended rounds stop purchases
  for:
  - notes
- id: claim
  call: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  fn: claimEnable()(bool)
  is: false
  says: claiming is not enabled
  for:
  - notes
- id: team
  source: '0x1a3c4ea05881817628087a065cd7b4e5bd82085d'
  file: contracts/PreSaleDop.sol
  lines:
  - 13
  - 14
  has: /// @author Dop
  says: the verified source names Dop as its author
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
- who: r-1a3c4ea0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PreSaleDop: a purchase goes through only with a signature from one stored signer key, recovered
    with ECDSA and no ERC-1271 path; the owner (a live account without code) replaces the key with changeSigner.
    PQ-17 migration notice, re-rated LOW to INFORMATIONAL. Sales are dormant: both rounds ended on 2023-08-31, and
    the owner can open a new round with createNewRound. Project dop from the verified source''s author line. The
    refuter agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyCode (PreSaleDop.sol:556-578) requires ECDSA.recover to equal signerWallet for both purchases; changeSigner and createNewRound are onlyOwner, and both rounds ended before the block."
  claims: "4105f653664fc985c42caf45a01a67d7f8fd3afecaf7e98be36b4bc0dffb1903"
related: []
---

## What happens

This presale sells Dop tokens for ETH or USDT only to buyers holding a code signed by one stored signer key. Its two rounds ended in 2023, but the owner can open a new one. If the signer's account takes real code, purchases fail; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x1a3c4ea05881817628087a065cd7b4e5bd82085d#code) checks each purchase's signature with ECDSA against the stored signer.
- The [owner](https://etherscan.io/address/0x226ee632a76e902f0fb549d3d18adf357c3c0162), an account without code, can replace the signer and open new rounds.

## Reviewer notes

### Mechanism

purchaseWithEth (lines 406-441) and purchaseWithUsdt (lines 461-496) each call _verifyCode, which hashes msg.sender, the code and the deadline, wraps it as an eth_sign message, recovers the signer with ECDSA.recover and reverts InvalidSignature unless it equals signerWallet (lines 556-578). There is no ERC-1271 path. Purchases also need buyEnable and a running round (_verifyInRound, lines 443-451). changeSigner (lines 324-333, onlyOwner) replaces signerWallet; createNewRound (lines 233-254, onlyOwner) opens a new round starting at or after now. At block 26,438,999: signerWallet 0x3b0c...5fd3 has no code and nonce 0; owner 0x226e...0162 has no code and nonce 23; buyEnable true; claimEnable false; getRoundCount 2; round 2 ended at 1693515600 (2023-08-31), long before the block's timestamp 1794969479, so no purchase is possible until the owner opens a round.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: _verifyCode only compares the recovered address (lines 567-577), and no other function credits claims.
- Ruled out: claims: claimTokens and claimTokensBatch (lines 507-540) need no signature, so recorded purchases stay claimable whatever the signer does; they are gated by claimEnable (false at the block) and dopToken (unset at the block).
- Ruled out: path closed for good: no; the owner is an account without code with 23 sent transactions, and createNewRound reopens sales.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, a staticcall that forwards all gas.
- Ruled out: holdings: purchases forward ETH and USDT at once to claimsContract and fundsWallet (lines 430-432, 481-487); the tool read $0 at the block. Other unpriced tokens were not listed, so the card makes no holdings claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
