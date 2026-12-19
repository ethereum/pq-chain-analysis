---
id: presaledop-2d4e8121-rotate-signer-before-migrating
format: 2
title: Dop presale stops taking purchases if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  name: PreSaleDop
  project: dop
  code: verified
  code_url: https://etherscan.io/address/0x2d4e8121aee68679054018037832947a3e0bcf8a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d0cf00f85015567084e79a76a65d6f5e912b8d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with changeSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  file: contracts/PreSaleDop.sol
  lines:
  - 595
  - 605
  has: signerWallet !=
  says: _verifyCode reverts unless the address ECDSA recovers equals the stored signerWallet
  for:
  - evidence-1
  - justification
  - what
- id: eth-path
  source: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  file: contracts/PreSaleDop.sol
  line: 434
  has: _verifyCode(code, deadline, v, r, s);
  says: purchaseWithEth checks the signed code
  for:
  - what
- id: usdt-path
  source: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  file: contracts/PreSaleDop.sol
  line: 476
  has: _verifyCode(code, deadline, v, r, s);
  says: purchaseWithUsdt checks the signed code
  for:
  - what
- id: rotate
  source: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  file: contracts/PreSaleDop.sol
  lines:
  - 338
  - 346
  has: signerWallet = newSigner;
  says: changeSigner, callable by the owner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  fn: signerWallet()(address)
  is: '0xeC38Df358d2CB3557Cb6Cb9ebdB43a35891F4826'
  says: the signer key the presale checks at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xec38df358d2cb3557cb6cb9ebdb43a35891f4826'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: owner
  call: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  fn: owner()(address)
  is: '0x9D0CF00f85015567084E79A76a65D6F5e912b8d2'
  says: the owner that can call changeSigner and createNewRound
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x9d0cf00f85015567084e79a76a65d6f5e912b8d2'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x9d0cf00f85015567084e79a76a65d6f5e912b8d2'
  is: 264
  says: the owner has sent 264 transactions
  for:
  - action
- id: count
  call: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  fn: getRoundCount()(uint8)
  is: 6
  says: round 6 is the last round created
  for:
  - evidence-3
  - what
- id: round6
  call: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  fn: rounds(uint8)(uint256,uint256,uint256)
  args:
  - 6
  is:
  - 1698379200
  - 1699020000
  - 13300000000000000
  says: round 6 ended at 1,699,020,000 (2023-11-03)
  for:
  - evidence-3
  - what
- id: round-check
  source: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  file: contracts/PreSaleDop.sol
  lines:
  - 625
  - 632
  has: revert RoundEnded();
  says: a purchase reverts once the round's end time has passed
  for:
  - what
- id: new-round
  source: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  file: contracts/PreSaleDop.sol
  lines:
  - 256
  - 266
  has: function createNewRound(
  says: the owner can create a new round that starts after the last one ends
  for:
  - evidence-3
  - what
- id: team
  source: '0x2d4e8121aee68679054018037832947a3e0bcf8a'
  file: contracts/PreSaleDop.sol
  lines:
  - 12
  - 14
  has: /// @author Dop
  says: the verified source names Dop as its author, for the presale of the Dop token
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
- who: r-2d4e8121, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: PreSaleDop purchases need a code signed by the stored signer, checked by ECDSA
    only; the live owner can set a new key with changeSigner; sale dormant since 2023 but reopenable with createNewRound;
    INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyCode (PreSaleDop.sol:595-605) compares signerWallet with ECDSA.recover; changeSigner (338-346) lets the code-less, live owner rotate it; round 6 ended 2023-11-03."
  claims: "a4ed26d6f039dcf828d2c5fb10ceb7a754ef8b9585392fa97701895bdd8c0af0"
related: []
---

## What happens

Dop's presale asks buyers paying ETH or USDT for a code signed by its stored signer key. If that key's account moves to real code, purchases fail; an EIP-7702 delegation keeps working, and the owner can set a new key. Its last round ended in November 2023; the owner can open a new one.

## Evidence

- [_verifyCode](https://etherscan.io/address/0x2d4e8121aee68679054018037832947a3e0bcf8a#code) compares the stored signerWallet with the address ECDSA recovers from the buyer's signed code.
- [changeSigner](https://etherscan.io/address/0x2d4e8121aee68679054018037832947a3e0bcf8a#code) lets the owner, an account without code at the block, set a new signer key.
- [rounds](https://etherscan.io/address/0x2d4e8121aee68679054018037832947a3e0bcf8a#readContract) shows the sixth and last round ending on 2023-11-03; createNewRound lets the owner add one.

## Reviewer notes

### Mechanism

purchaseWithEth (lines 420-452) and purchaseWithUsdt (lines 462-490) check the deadline, the round window (_verifyInRound, lines 625-633) and then _verifyCode (lines 585-606), which hashes msg.sender, the code and the deadline, recovers the signer with OpenZeppelin ECDSA (plain ecrecover, all gas forwarded) and reverts unless it equals the stored signerWallet. A matching signature adds the bought amount to claims[buyer][round]; ETH goes on to fundsWallet and USDT is pulled straight to fundsWallet. changeSigner (lines 338-347, onlyOwner) replaces signerWallet. At the block the signer 0xec38df358d2cb3557cb6cb9ebdb43a35891f4826 has no code and nonce 0, the owner 0x9d0cf00f85015567084e79a76a65d6f5e912b8d2 has no code and nonce 264, buyEnable is true, getRoundCount is 6 and round 6 ended at 1,699,020,000 (2023-11-03), so every purchase reverts on the round window today; createNewRound (lines 256-277, onlyOwner) can open a new round.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyCode has none (lines 585-606).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover directly with all gas (ECDSA.sol line 139).
- Ruled out: a direct path without the signature: purchaseWithClaim (lines 492-528) skips it but only the claims contract may call it (line 497), so buyers have no direct path.
- Ruled out: a voucher rechecked later: the signed code is checked in the same call that records the purchase, so nobody holds a signature they already acted on.
- Ruled out: copies: the copies table lists no other account running this code.
- Ruled out: funds held: 0 ETH and 0 USDT at the block; ETH and USDT are forwarded to fundsWallet in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
