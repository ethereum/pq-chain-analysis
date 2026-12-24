---
id: colendiscore-cd8468e5-entry-by-own-signature-only
format: 2
title: Colendi cannot score users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the controller earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  name: ColendiScore
  project: colendi
  code: verified
  code_url: https://etherscan.io/address/0xcd8468e5b23359f09f2b736263e112a3c13fe6f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x643a7563d3ed4ed299fd62f0cc84a9bde35a68d4'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Before naming a new controller, warn users that a score query needs an ECDSA signature, which fails once
  their account takes code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  line: 565
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with ECDSA through the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: compare
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  lines:
  - 644
  - 646
  has: require(recoveredUserAddr == userAddr, "Unmatched signature");
  says: the recovered address must equal the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  lines:
  - 714
  - 715
  has: public hasValidProof(signature, userAddr, nonce) onlyScoreController
  says: updateOwnScore needs the user's signature and the controller as sender
  for:
  - evidence-1
  - what
- id: upd
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  lines:
  - 695
  - 696
  has: public hasValidProof(signature, userAddr, nonce) onlyScoreController
  says: updateScore needs the user's signature and the controller as sender
  for:
  - evidence-1
  - what
- id: onlyctl
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  line: 635
  has: require(msg.sender == scoreController,
  says: only the stored score controller may send the scoring calls
  for:
  - evidence-2
  - justification
  - what
- id: controller
  call: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  fn: scoreController()(address)
  args: []
  is: '0x3b48525b567e495c38e057fe886172b3d36fc551'
  says: the score controller at the block names the sender of every scoring call
  for:
  - evidence-2
  - justification
  - what
- id: ctl-code
  code: '0x3b48525b567e495c38e057fe886172b3d36fc551'
  is: empty
  says: the controller is an account without code
  for:
  - evidence-2
  - what
- id: ctl-nonce
  nonce: '0x3b48525b567e495c38e057fe886172b3d36fc551'
  min: 58
  says: the controller has sent transactions
  for:
  - evidence-2
- id: cod-bal
  call: '0xf2ccd161f06d88479b50d4bedbad9992dbdaffdd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  is: '490000000000000000000'
  says: the contract holds 490 COD collected as query fees
  for:
  - whose
  - justification

- id: codback
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  lines:
  - 741
  - 742
  has: require(colendiToken.transfer(msg.sender,colendiToken.balanceOf(address(this)))
  says: the controller can withdraw every COD the contract holds
  for:
  - whose
  - justification

- id: team
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  line: 614
  has: Colendi Controller Account
  says: the verified source names Colendi as the team behind the controller
  for:
  - project
- id: token-name
  call: '0xf2ccd161f06d88479b50d4bedbad9992dbdaffdd'
  fn: name()(string)
  args: []
  is: Colendi Token
  says: the fee token is the Colendi Token
  for:
  - project
- id: ctl-nonce-now
  nonce: '0x3b48525b567e495c38e057fe886172b3d36fc551'
  is: 58
  says: the controller has sent 58 transactions by the pinned block
  for:
  - justification
- id: ctl-nonce-old
  nonce: '0x3b48525b567e495c38e057fe886172b3d36fc551'
  is: 58
  at: 9607421
  says: 'the controller had already sent all 58 by block 9,607,421: nothing since'
  for:
  - justification
- id: cod-now
  call: '0xf2ccd161f06d88479b50d4bedbad9992dbdaffdd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  is: '490000000000000000000'
  says: the contract holds 490 COD at the pinned block
  for:
  - justification
- id: cod-old
  call: '0xf2ccd161f06d88479b50d4bedbad9992dbdaffdd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  is: '490000000000000000000'
  at: 9607421
  says: 'it held the same 490 COD at block 9,607,421: no fee collected since'
  for:
  - justification
- id: owner
  call: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  fn: owner()(address)
  args: []
  is: '0x643a7563d3ed4ed299fd62f0cc84a9bde35a68d4'
  says: the owner who can appoint a controller
  for:
  - action
- id: owner-eoa
  nonce: '0x643a7563d3ed4ed299fd62f0cc84a9bde35a68d4'
  min: 15
  says: the owner is an account that has sent transactions
  for:
  - action
- id: setter
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  lines:
  - 750
  - 751
  has: scoreController = _colendiController;
  says: the owner can replace the controller, which restarts scoring
  for:
  - action
- id: query-cost
  call: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  fn: queryCost()(uint256)
  is: 10000000000000000000
  says: queryCost is 10 COD at the block
  for:
  - what
  - justification

- id: cost-line
  source: '0xcd8468e5b23359f09f2b736263e112a3c13fe6f1'
  file: ColendiScore.sol
  line: 698
  has: require(colendiToken.transferFrom(requestor, address(this), queryCost), "Failed Token Transfer");
  says: a scoring call pulls queryCost from the requestor or the user
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd8468e5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/path-closed: the contract has been dormant since about block 9,607,421 (March 2020): the
    controller has sent nothing and the 490 COD balance is unchanged since; the owner EOA could restart it via transferColendiController,
    so the card should stay a notice but state the dormancy and that activity is none. (the card was edited after
    this answer)'
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ColendiScore: records a user''s score only with that user''s ECDSA signature (no ERC-1271), and only
    the controller 0x3b48...c551, an account without code, sends the call. PQ-21 INFORMATIONAL migration notice
    with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209). Correction by the reader on the refuter''s
    objection: the contract is dormant (controller nonce 58 and 490 COD both unchanged since block 9,607,421), so
    the justification says no score has been recorded since March 2020 and the action is addressed to the owner,
    who can name a new controller (line 750); the refuter''s nonce, balance, owner and setter checks were added.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. ColendiScore: records a user's score only with that user's ECDSA signature (no ERC-1271), and only the controller 0x3b48...c551, an account without code, sends the call. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). Correction by the reader on the refuter's objection: the contract is dormant (controller nonce 58 and 490 COD both unchanged since block 9,607,421), so the justification says no score has been recorded since March 2020 and the action is addressed to the owner, who can name a new controller (line 750); the refuter's nonce, balance, owner and setter checks were added."
  claims: "ed20b79d57b50d23350f54c3469475174f70de6a578eccf53372ab323c44c62a"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the controller sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the controller earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "a29cccd6ef5f89bc905a4b3e5bc2e7886884d8bff8fe1cc8c9c5b856a236356e"

related: []
---

## What happens

Colendi's score contract records a user's score only with that user's ECDSA signature, and only its controller sends the call. The controller earns the query fees it can withdraw, so it can call the user's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [updateOwnScore and updateScore](https://etherscan.io/address/0xcd8468e5b23359f09f2b736263e112a3c13fe6f1#code) require a signature that recovers to the user named in the call.
- Only the [score controller](https://etherscan.io/address/0x3b48525b567e495c38e057fe886172b3d36fc551), an account without code, may send these calls.

## Reviewer notes

### Mechanism

The modifier hasValidProof (lines 641-648) checks the user's nonce, recovers the signer of keccak256(this, userAddr, nonce) with the eth_sign prefix through OpenZeppelin's ECDSA.recover (plain ecrecover, line 565) and requires it to equal userAddr. updateScore (695-708) and updateOwnScore (714-724) carry it together with onlyScoreController (635): the controller submits the user's signed consent, pulls queryCost (10 COD at the block) from the requestor or the user, stores the score and bumps the nonce. No function records a score without the user's signature, and no ERC-1271 path exists. Under EIP-8151 alone a user whose account has real code recovers to nothing, so neither function can run for it. The controller sends the call and its side earns the query fees (the controller withdraws every COD the contract holds (checks onlyctl, controller, query-cost, codback)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The contract is not upgradeable; owner 0x643a…68d4 (EOA, nonce 15) can replace the controller, and the controller can change the cost and withdraw the 490 COD fees (getCODBack). The 90-day activity and last use were not measured.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for users with code: recoverSigner and hasValidProof (lines 641-660) only compare the recovered address.
- Ruled out: a direct call that records a score without the user's signature: every writing function is onlyScoreController or onlyOwner, and the two scoring functions also carry hasValidProof.
- Ruled out: a rated issue: the recovery forwards all gas (ECDSA.recover calls ecrecover as a Solidity builtin), and no signature is checked later after another party acted on it; the requestor pays only when the call succeeds.
- Covered by the amended text: the sender loses or earns by the call.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
