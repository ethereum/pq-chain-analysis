---
id: custodian-ce00901a-signature-rechecked
format: 2
title: Gluon Custodian exits fail if its fixed operator takes real code
status: confirmed
severity: CRITICAL
justification: "Users present operator-signed entries later; the operator is fixed and nothing gets the funds out."
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  name: Custodian
  code: verified
  code_url: https://etherscan.io/address/0xce00901a0638d758d6f89d59dfa32120d2259b0c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 62581
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep operator account 0x5ccaaae7 free of real code; tell users holding signed entries to exit now.
evidence_level: source
checks:
- id: deposit
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 542
  has: function () external payable { deposit(msg.sender, ETH, msg.value); }
  says: ETH sent in is recorded as the sender's deposit
  for:
  - what
  - whose
- id: ison
  call: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  fn: isOn()(bool)
  args: []
  is: 'false'
  says: the contract is switched off
  for:
  - justification
  - what
- id: off-final
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 127
  has: permanently turn-off functionality
  says: the switch only turns off
  for:
  - what
- id: exit-halt-sig
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 710
  has: verifySignedBy(entry.hash, signature, operator);
  says: exitOnHalt requires the operator's signature on the entry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-sig
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 666
  has: verifySignedBy(entry.hash, signature, operator);
  says: withdraw requires the operator's signature on the entry
  for:
  - evidence-1
  - justification
  - what
- id: op-set
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 491
  has: operator = _operator;
  says: operator is written only in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 529
  has: ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
- id: no-1271
  bytecode: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: op
  call: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  fn: operator()(address)
  args: []
  is: '0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8'
  says: the operator key
  for:
  - action
- id: op-code
  code: '0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8'
  is: empty
  says: the operator account has no code
  for:
  - action
- id: op-nonce
  nonce: '0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8'
  is: 83660
  says: the operator has sent 83,660 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  is: '34679192389419426004'
  says: the contract holds 34.68 ETH
  for:
  - what
- id: exit-halt-caller
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 711
  has: require(entry.account == msg.sender, "claimant must be entry's account");
  says: the entry's account presents its operator-signed entry
  for:
  - justification
  - what
- id: submit-on
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 749
  has: function submit(uint gblockNumber, bytes32 withdrawalsRoot, bytes32 depositsRoot, bytes32 balancesRoot) external
    whenOn {
  says: no new roots can be submitted while off
  for:
  - justification
- id: reclaim-excluded
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 573
  has: require(currentGblockNumber > record.designatedGblock && record.designatedGblock != 0
  says: reclaimDeposit returns a deposit proven absent from a confirmed gblock, without a signature
  for:
  - notes
- id: reclaim-on-halt
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 590
  has: require(record.designatedGblock >= currentGblockNumber, "designated gblock is already confirmed; use exitOnHalt
    instead");
  says: reclaimDepositOnHalt covers only unconfirmed deposits
  for:
  - what
- id: xfer-reclaim
  source: '0xce00901a0638d758d6f89d59dfa32120d2259b0c'
  file: Custodian.sol
  line: 597
  has: transfer(record.quantity, record.asset, record.account);
  says: a reclaim pays the depositor
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-ce00901a, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: a migrated operator leaves the ETH locked in the contract with no exit and pays or
    punishes nobody; that is HIGH (no update path, funds locked), impact funds-locked, not CRITICAL funds-loss;
    what-1: should add that deposits never included in a confirmed gblock still come back without a signature (reclaimDeposit,
    reclaimDepositOnHalt); only balances in the last confirmed root need the operator''s entry (the card was edited
    after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: 'moved: Gluon Custodian, switched off for good (34.68 ETH): users exit through exitOnHalt and withdraw by
    presenting entries the fixed operator signed with ECDSA, entries they already hold; new balance records can
    only be submitted while it is on, so the operator cannot replace them. If the operator''s account takes real
    code those entries stop verifying. Moved from fixed-signer to signature-rechecked (PQ-15): the first author''s
    notice was sent back after its refuter showed users already hold operator-signed entries. A second refuter then
    showed the rating: no owner or operator path moves the funds and every transfer pays the entry''s own account,
    so nobody gains: HIGH, funds-locked, not CRITICAL; and deposits never included in a confirmed block still exit
    without a signature (reclaimDepositOnHalt). The reader re-rated it and added both to What happens with the refuter''s
    checks.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exitOnHalt and withdraw need the constructor-fixed operator's ecrecover signature (Custodian.sol:491,666,710), isOn is false; users who present entries cannot make the operator vouch"
  claims: "ccf16f29cd10409b61f8908978be4f1bfe9b650e82faf87a356dcdb6b595a47c"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "d0011fecc176ea494a6d520ae9dc4961cd132440cf64cda94c76277ac479493f"
related: []
---

## What happens

It is switched off and holds 34.68 ETH. Users exit with entries the operator signed; an operator with real code voids them, locking those balances. Neither amended rule helps: only the operator's own code could vouch, which the users cannot force, and warming it changes only the price.

## Evidence

- [withdraw and exitOnHalt](https://etherscan.io/address/0xce00901a0638d758d6f89d59dfa32120d2259b0c#code) require the operator's ECDSA signature on the entry; operator is set only in the constructor.

## Reviewer notes

### Mechanism

deposit (lines 554-560) records users' ETH and tokens. The contract is off (isOn false); Stoppable has only switchOff (lines 139-144), no way back on. While off, a user leaves through exitOnHalt (702-714), which calls verifySignedBy(entry.hash, signature, operator) (line 710) and requires the caller to be the entry's account, or withdraw (658-674, line 666) for a confirmed withdrawal entry under the same operator signature. recover (514-530) uses ecrecover. operator is written only in the constructor (line 491); owners can add or remove owners but not change it, and the code is not upgradeable. reclaimDepositOnHalt (588-592) needs no signature but only covers deposits not yet in a confirmed gblock. Operator 0x5ccaaae7 has no code, nonce 83,660. The signature is an argument the user supplies (lines 702-711), so users present operator-signed entries they hold; the roots they prove against are frozen because submit is whenOn (line 749) and the contract is off, so the operator cannot revoke or replace them.

Rated CRITICAL (R3, the owner, 2026-12-25): nothing gets the funds out and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: A setter for operator: none; owners manage only owners.
- Ruled out: Restarting the contract: no function sets isOn back to true.
- Ruled out: The signer taking the entries back without migrating: submit needs isOn (line 749), so no new root can replace the frozen ones.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated HIGH to CRITICAL (R3, the owner, 2026-12-25): nothing gets the funds out and no update path exists.

