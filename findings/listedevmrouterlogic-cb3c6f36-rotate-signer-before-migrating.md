---
id: listedevmrouterlogic-cb3c6f36-rotate-signer-before-migrating
format: 2
title: Swap router drops referral fee splits if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the split signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb3c6f3674c2bfa1aecb69fe56e8cf1635af63d4'
  name: ListedEvmRouterLogic
  code: verified
  code_url: https://etherscan.io/address/0xc06d80b81bc90e550cc92f49ee5a35145dfa0559#code
  proxy_of: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  copies: 1
  upgradeable: 'yes'
  admin: '0xefa62737cedba63054d4bd1fb64975f60a7f67b6'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Set a new split signer with setSplitSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  file: ListedEvmRouterLogic.sol
  line: 455
  has: if (ecrecover(digest, v, r, vs) != splitSigner) return s;
  says: a split counts only when ecrecover returns the stored split signer; otherwise it is dropped
  for:
  - evidence-1
  - justification
  - what
- id: settle
  source: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  file: ListedEvmRouterLogic.sol
  lines:
  - 354
  - 368
  has: _pay(token, FEE_RECIPIENT, fee - booked);
  says: without a valid split no payee share is booked and the whole fee is paid to the fee recipient
  for:
  - evidence-1
  - what
- id: swap-goes
  source: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  file: ListedEvmRouterLogic.sol
  line: 223
  has: if (s.ok) _pushAll(feeSide, s);
  says: the swap completes whether or not the split is valid
  for:
  - what
- id: setter
  source: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  file: ListedEvmRouterLogic.sol
  lines:
  - 461
  - 464
  has: function setSplitSigner(address signer) external onlyOwner {
  says: the owner replaces the split signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcb3c6f3674c2bfa1aecb69fe56e8cf1635af63d4'
  fn: splitSigner()(address)
  is: '0xfbb4bb92d78fc66be38797378573d33fea355973'
  says: the split signer is set at the block
  for:
  - what
- id: signer-code
  code: '0xfbb4bb92d78fc66be38797378573d33fea355973'
  is: empty
  says: the split signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0xcb3c6f3674c2bfa1aecb69fe56e8cf1635af63d4'
  fn: owner()(address)
  is: '0xefa62737cedba63054d4bd1fb64975f60a7f67b6'
  says: the owner at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner-live
  nonce: '0xefa62737cedba63054d4bd1fb64975f60a7f67b6'
  min: 124
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xefa62737cedba63054d4bd1fb64975f60a7f67b6'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: paused
  call: '0xcb3c6f3674c2bfa1aecb69fe56e8cf1635af63d4'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - what
- id: renounced
  call: '0xcb3c6f3674c2bfa1aecb69fe56e8cf1635af63d4'
  fn: renounced()(bool)
  is: false
  says: the owner has not renounced its powers
  for:
  - upgradeable
- id: frozen
  call: '0xcb3c6f3674c2bfa1aecb69fe56e8cf1635af63d4'
  fn: upgradesFrozen()(bool)
  is: false
  says: upgrades are not frozen
  for:
  - upgradeable
- id: impl
  call: '0xcb3c6f3674c2bfa1aecb69fe56e8cf1635af63d4'
  fn: implementation()(address)
  is: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  says: the proxy runs this implementation
  for:
  - upgradeable
- id: upgrade
  source: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  file: ListedEvmRouterLogic.sol
  lines:
  - 513
  - 526
  has: function executeUpgrade(address impl) external onlyOwner {
  says: the owner replaces the implementation after the timelock while not renounced, paused or frozen
  for:
  - admin
  - upgradeable
- id: escrow
  source: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  file: ListedEvmRouterLogic.sol
  lines:
  - 361
  - 362
  has: escrow[token] += share;
  says: the router holds booked payee shares in escrow for the payees
  for:
  - whose
- id: sweep
  source: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  file: ListedEvmRouterLogic.sol
  lines:
  - 673
  - 679
  has: if (amt != 0) _pay(token, FEE_RECIPIENT, amt);
  says: anything above the escrow goes to the fee recipient
  for:
  - whose
- id: flush
  source: '0xc06d80b81bc90e550cc92f49ee5a35145dfa0559'
  file: ListedEvmRouterLogic.sol
  line: 390
  has: function flush(address token, address payee) external nonReentrant {
  says: booked shares are paid out without a signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cb3c6f36, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Router proxy (ListedEvmRouterLogic): a referral fee split is valid only when ecrecover returns the
    stored split signer (lines 455, 458); without it the whole fee goes to the fee recipient and swaps complete.
    The live owner (124 txs) replaces the signer with setSplitSigner. PQ-17 migration notice, INFORMATIONAL, candidate
    (signer holder and activity open). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the split signer is replaceable by a live owner and swaps continue without it, a migration notice at INFORMATIONAL kept as a candidate."
  claims: "895450aba61e93e35ca5c6cf4623890492c104ca7a26ef4c4e011e3d9fe9c594"
related: []
---

## What happens

This swap router pays part of a fee to referral payees when the trade carries a split signed with ECDSA by its split signer. If that signer's account takes real code, splits stop and the whole fee goes to the fee recipient; swaps still go through. The owner can replace the signer.

## Evidence

- The [verified source](https://etherscan.io/address/0xcb3c6f3674c2bfa1aecb69fe56e8cf1635af63d4#code) applies a split only when ecrecover returns the stored split signer; otherwise the fee goes to the fee recipient.
- The [owner](https://etherscan.io/address/0xefa62737cedba63054d4bd1fb64975f60a7f67b6) can replace the split signer with setSplitSigner at any time.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy that delegates to ListedEvmRouterLogic. swap, swapTwoLeg and payFee pass an optional 217-byte split to _parseSplit, which returns an empty split (ok false) on any mismatch; at line 455 it compares ecrecover(digest, v, r, vs) with the stored splitSigner. With ok false, _settleFee books no payee shares and pays the whole fee to the constant FEE_RECIPIENT (line 367), and the swap completes. setSplitSigner (lines 461-464, onlyOwner, not blocked by renounce) replaces the key. The owner can also upgrade the implementation after the timelock (executeUpgrade, lines 513-526) while not renounced, not paused and not frozen. Shares already booked stay claimable without a signature through flush (line 390).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a split signer with code: _parseSplit has only the ecrecover comparison (line 455).
- Ruled out: a rated issue: no gas amount is passed to the recovery (Solidity ecrecover forwards all gas), and nobody holds a split signature acted on earlier; the split is checked in the same transaction that uses it, so a migrated signer only stops future splits.
- Ruled out: funds locked: a failed split check makes the split empty and the trade still settles (line 223); booked shares leave through flush (line 390), which needs no signature.
- Ruled out: the key is unset or already a contract: splitSigner is 0xfbb4bb92d78fc66be38797378573d33fea355973, an account with no code at the block.
- Ruled out: the owner cannot act: the owner is an account with no code that has sent 124 transactions; renounced is false, and setSplitSigner does not check renounced anyway.

### Questions

- Who holds the split signer key 0xfbb4bb92d78fc66be38797378573d33fea355973? It has sent no transaction (nonce 0); the source does not say whether the team or a service holds it.
- Activity and every token held: this row has no study leads, so calls in the 90 days before the block and the router's token balances (escrowed payee shares) were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
