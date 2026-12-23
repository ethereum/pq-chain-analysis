---
id: trecena-c735dde9-fixed-signer
format: 2
title: Trecena's approval key cannot be replaced if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed key''s account takes real code, warriors lose their approvals; they cannot make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc735dde9827a20218d2e82270837291f6bbea627'
  name: Trecena
  code: verified
  code_url: https://etherscan.io/address/0xc735dde9827a20218d2e82270837291f6bbea627#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 37
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the approval key''s account free of real code, or deploy a new contract with an approval key that can be replaced.'
evidence_level: source
checks:
- id: recover
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 358
  has: address signer = ECDSA.recover(digest, signature);
  says: the approval signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 359
  has: if (signer != TemploMayor) {
  says: the recovered address must be the TemploMayor key, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immut
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 30
  has: address public immutable TemploMayor;
  says: the key is an immutable set at deployment; no function replaces it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 364
  has: trecenaCycles[trecenaCycleId].isApproved[kycApprovedAddress] = true;
  says: a valid signature approves the address for the current cycle
  for:
  - what
- id: gate
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 459
  has: if (!trecenaCycles[trecenaCycleId].isApproved[warriorAddress]) revert WarriorNotApprovedForTrecenaCycle();
  says: a bet reverts unless the bettor is approved for the cycle
  for:
  - what
- id: caller
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 40
  has: ReadyObsidianKnife(address caller,address warrior,uint256 trecenaCycleId,uint256 expiryBlock)
  says: the signed message names the caller, so the user who sends the transaction submits the key's signature
  for:
  - what
- id: exit
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 538
  has: usdcToken.safeTransfer(warriorAddress, reward);
  says: ReceiveRewards pays the bettor (msg.sender) with no signature check
  for:
  - what
  - whose
- id: fee
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 495
  has: usdcToken.safeTransfer(TemploTrecena, fee);
  says: the fee leaves at once; what stays is bettors' offerings
  for:
  - whose
- id: mayor
  call: '0xc735dde9827a20218d2e82270837291f6bbea627'
  fn: TemploMayor()(address)
  is: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  says: the approval key at the block
  for:
  - evidence-2
- id: mayorcode
  code: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  is: empty
  says: the approval key's account has no code
  for:
  - evidence-2
- id: mayornonce
  nonce: '0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97'
  is: 0
  says: the approval key has sent no transaction; it signs off-chain
  for:
  - evidence-2
- id: usdc
  call: '0xc735dde9827a20218d2e82270837291f6bbea627'
  fn: usdcToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the betting token is USDC
  for:
  - evidence-2
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc735dde9827a20218d2e82270837291f6bbea627'
  is: 37368336
  says: the contract holds 37.368336 USDC
  for:
  - evidence-2
- id: no-gate
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 342
  has: external blockNotExpired(expiryBlock) onlyCurrentCycle(trecenaCycleId) {
  says: ReadyObsidianKnife has no caller gate, only expiry and current-cycle modifiers
  for:
  - action
  - justification
  - notes
  - what
- id: sep-caller
  source: '0xc735dde9827a20218d2e82270837291f6bbea627'
  file: Trecena.sol
  line: 347
  has: msg.sender,
  says: the signed caller is whoever sends the approval, a separate field from the warrior
  for:
  - action
  - justification
  - notes
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c735dde9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: approvals do not stop; ReadyObsidianKnife has no caller gate and the warrior is
    a separate field, so the Mayor can submit approvals itself and vouch in the same transaction; unfixed (third-party)
    and pattern: PQ-17 is Fixed by vouch and the signer can be the sender here, so the card reads as covered unless
    it shows why the Mayor cannot submit; justification: ''users submit its signatures'' is the front-end flow,
    not a constraint of the code (lines 342, 347-348); action/setter: a new  (the card was edited after this answer)'
- who: reader-200, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trecena approves, disarms and rearms warriors only on an EIP-712 signature recovering to the immutable
    TemploMayor; bets need a fresh approval each cycle; ReceiveRewards pays with no signature, so impact is liveness.
    PQ-17 INFORMATIONAL notice, covered by the vouch (no unfixed): the knife functions take any caller (line 342)
    and the signed message names caller and warrior separately (347-348), so the Mayor key''s account vouches in
    the transaction, as settled for the Trecena cards of #4267 and #4255. Reader corrections per the refuter: unfixed
    third-party removed; title, justification, what-2, action and mechanism now say the key''s account can vouch
    in each approval transaction.'
- who: "reader-200"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable TemploMayor, ECDSA-only approvals, no caller gate with caller and warrior signed separately, 37.37 USDC as read."
  claims: "5293a14cbe2fb9b3dc1ca726b6c0060bbad4d496168e2700a7d6fa67d51cb3bf"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the warrior or bettor sends the fixed key's approval and loses the entry; nobody who loses can make the immutable key vouch, and no function replaces it"
  claims: "31b6c4da740c96087f3e565db32d42d78e562becb6f4f359b408593e37286800"
related: []
---

## What happens

Warriors offer USDC only after one key, fixed at deployment, signs their approval. If that key's account takes real code, the approvals warriors send fail: they lose the entry, the key does not, and they cannot make it vouch. An EIP-7702 delegation keeps working; payouts need no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0xc735dde9827a20218d2e82270837291f6bbea627#code) recovers each approval with ECDSA and reverts unless it is the immutable TemploMayor key.
- The [approval key](https://etherscan.io/address/0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97) is an account without code that has sent no transaction; the contract holds 37.37 USDC.

## Reviewer notes

### Mechanism

ReadyObsidianKnife, DisarmObsidianKnife and RearmObsidianKnife (lines 337-430) hash an EIP-712 message that binds msg.sender, the warrior, the current cycle id and an expiry block, recover it with OpenZeppelin ECDSA.recover, and revert unless the result equals the immutable TemploMayor (set once in the constructor, line 141). Ready and Rearm set isApproved for the cycle; SunOffering and MoonOffering (via _executeOffering, line 459) revert for a warrior not approved in the current cycle, so every bet needs a fresh Mayor signature per 13-day cycle. The functions take any caller (line 342), and the signed message names the caller and the warrior separately (lines 347-348). Under EIP-8151 an approval no longer counts once that account has real code. ECDSA.recover reverts on an empty result (ECDSA.sol lines 148-149). ReceiveRewards (lines 501-541) pays msg.sender from its own offerings with no signature, so placed bets are not locked. The 1% fee goes to TemploTrecena at offering time (line 495); the USDC left is bettors' net offerings. Amended text: the warrior submits the approval and loses the entry when it fails; the key does not lose. The key's account could send approvals itself and vouch, but no warrior can make it do so, and no function replaces the key: unfixed third-party (patterns.md PQ-17; #4883).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a Mayor with code: the three functions call only ECDSA.recover (lines 358, 389, 421).
- Ruled out: a setter for the key: TemploMayor is immutable (line 30) and the contract is not a proxy and not upgradeable.
- Ruled out: the key unset or already a contract: TemploMayor() returns 0x3602f5bc9a6eeafbc7d0a09a434042c25ce4fd97, which has no code and nonce 0 at the block.
- Ruled out: a closed path: getCurrentCycleId() returns 42 at the block, so the current-cycle guard admits approvals; cycles roll on by block number with no end.
- Ruled out: a second way to be approved: isApproved is set true only in ReadyObsidianKnife and RearmObsidianKnife, both signed by the Mayor.
- Ruled out: locked funds: ReceiveRewards needs no signature; impact is liveness only.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile, so no fixed gas amount is involved.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
