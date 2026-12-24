---
id: etwallet-a394b66f-7702-own-key-only
format: 2
title: Account's funds lock if it takes its ETWallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2'
  name: ETWallet
  code: verified
  code_url: https://etherscan.io/address/0xa58588fbff536471a529833eb7fb818d7287844f#code
  copies: 182
  family: '0x5c9bebd9565dc80822821e65b10eee76047d3c6e62031e0f117f1c785a76c4b5'
value:
  usd: 2605
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: funds-locked
action: Tell ETWallet users to keep the EIP-7702 delegation, or move to logic with another key, before taking real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2'
  is: delegation
  target: '0xa58588fbff536471a529833eb7fb818d7287844f'
  says: the account's code is an EIP-7702 delegation to ETWallet 0xa585...844f
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2'
  is: 22
  says: the account has nonce 22
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2'
  is: '1443791682434790350'
  says: the account holds 1.44 ETH
  for:
  - evidence-3
- id: name
  source: '0xa58588fbff536471a529833eb7fb818d7287844f'
  file: contracts/ETWallet.sol
  line: 47
  has: contract ETWallet is IUnlockCallback {
  says: the verified logic is ETWallet
  for:
  - action
  - name
  - what
- id: onlyself
  source: '0xa58588fbff536471a529833eb7fb818d7287844f'
  file: contracts/ETWallet.sol
  lines:
  - 106
  - 109
  has: if (msg.sender != address(this)) revert NotSelf();
  says: onlySelf admits only the account itself as caller
  for:
  - action
  - evidence-2
  - what
- id: buy
  source: '0xa58588fbff536471a529833eb7fb818d7287844f'
  file: contracts/ETWallet.sol
  lines:
  - 160
  - 166
  has: onlySelf
  says: buyV2, which spends the account's ETH, is onlySelf
  for:
  - evidence-2
  - what
- id: inv
  source: '0xa58588fbff536471a529833eb7fb818d7287844f'
  file: contracts/ETWallet.sol
  line: 376
  has: function invalidateNonces(uint256 wordPos, uint256 mask) external onlySelf {
  says: cancelling pull nonces is onlySelf
  for:
  - evidence-2
- id: selfok
  call: '0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2'
  data: '0x2bce68d200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2'
  is: 0x
  says: invalidateNonces succeeds when the account calls itself
  for:
  - evidence-2
  - what
- id: pull
  source: '0xa58588fbff536471a529833eb7fb818d7287844f'
  file: contracts/ETWallet.sol
  line: 369
  has: if (_recover(digest, signature) != address(this)) revert BadSignature();
  says: a signed pull needs the account's own signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own1271
  source: '0xa58588fbff536471a529833eb7fb818d7287844f'
  file: contracts/ETWallet.sol
  line: 153
  has: 'return _recover(hash, signature) == address(this) ? bytes4(0x1626ba7e) : bytes4(0xffffffff);'
  says: ERC-1271 replies are valid only for the account's own key
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: rec
  source: '0xa58588fbff536471a529833eb7fb818d7287844f'
  file: contracts/ETWallet.sol
  line: 439
  has: return ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
  - what
- id: bad1271
  call: '0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  is: ffffffff00000000000000000000000000000000000000000000000000000000
  says: a signature from another key gets the ERC-1271 failure value
  for:
  - what
- id: ptx
  tx: '0x43e74a4a07147011314bdd740352ff95dcbe41dd3a8f0f57de8b8d2d27506fa2'
  to: '0x42fedcd746280ce973e602bdd5c3f36c625ff468'
  ok: true
  says: a collector wallet's gather transaction succeeded
  for:
  - evidence-3
- id: plog
  logs: '0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2'
  topic: '0xf7fd83ff0269a4ba587a67e64f7423a58341e882fa57cff862d4b5a977d68fd3'
  from: 26428085
  to: 26428085
  count: 1
  says: in that block the account logged one Pulled, a pull it signed
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a394b66f, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to verified ETWallet 0xa585...844f (183 accounts; this the richest). Every
    ETH mover and invalidateNonces are self-only; pullTo and isValidSignature require ecrecover == address(this);
    no owner, admin, upgrade or ERC-1271. As real code the account could neither sign nor send: INFORMATIONAL PQ-20,
    funds-locked. Pending pulls can be cancelled by the account without migrating and carry deadlines (not PQ-15).
    Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pullTo and isValidSignature accept only recover == address(this) (ETWallet.sol:369, 153); trades are onlySelf (:106-109); unlockCallback needs the pool manager (:303); node backs balances and the pull"
  claims: "64f9409f33287cbbafca91ed36b2192bca6805ccbacfa572818ec8c96901a25b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 182 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "82856cf5291aea9591c93adec224d3b335dc40eabaf29adc9ec7719fa1be4720"
related: []
---

## What happens

This account runs ETWallet logic through an EIP-7702 delegation, which keeps working. Its trades run only when it calls itself; signed token pulls and ERC-1271 replies count only its own key. As real code it could neither sign nor send: its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa58588fbff536471a529833eb7fb818d7287844f#code) releases a signed token pull and answers ERC-1271 only when ECDSA recovers the account's own address.
- Its [trades and nonce cancels](https://etherscan.io/address/0xa58588fbff536471a529833eb7fb818d7287844f#code) are onlySelf: they run only when the account sends to itself.
- The [account](https://etherscan.io/address/0xa394b66f8c05e3910d1c8d07a31c1fcfbaac39e2) has nonce 22, holds 1.44 ETH and [made a signed pull](https://etherscan.io/tx/0x43e74a4a07147011314bdd740352ff95dcbe41dd3a8f0f57de8b8d2d27506fa2).

## Reviewer notes

### Mechanism

EOA (nonce 22) delegated by EIP-7702 to ETWallet 0xa58588fbff536471a529833eb7fb818d7287844f (verified; no owner, no admin, no stored config). buyV2, sellV2, gatherSellV2, buyV4, sellV4, gatherSellV4 and invalidateNonces are onlySelf (msg.sender == address(this), line 107): only a transaction the account sends to itself. pullTo (lines 357-373), open to any caller, sends a token amount to msg.sender when the EIP-712 Pull digest recovers (_recover, plain ecrecover with all gas, line 439) to address(this) (line 369). isValidSignature (line 153) returns the magic value only for address(this). receive accepts ETH; ETH leaves only inside the onlySelf trades. In block 26,428,085 collector 0x42fedcd746280ce973e602bdd5c3f36c625ff468 sent a gather that pulled a token from this account with its signature (one Pulled log). As a delegation all of this keeps working; with this logic as real code the recovery returns nothing, ERC-1271 replies fail, and the account cannot send (EIP-3607), so the onlySelf trades are gone too: its ETH and tokens lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 183 addresses run this code.
- Ruled out: a stored key or an ERC-1271 path for another key: the logic keeps no owner or signer; isValidSignature and pullTo compare the recovered address with address(this) only (lines 153, 369).
- Ruled out: a direct path after migrating: every function that moves ETH is onlySelf, and an account with real code cannot send (EIP-3607); pullTo needs the account's signature.
- Ruled out: breaks-by-itself: ecrecover forwards all gas; the family replays 0x03fd7080b690ee40e58d34fe73fe8bd5119b8f66de518f701fec929fdbeaf22b and 0xad14ffc0dc992f645d1b7bfc43aad7da84a8a0818ab92598916bd9f5fef5cd98 (other accounts, not cited) succeed under EIP-8151; the second reverts only with the logic as real code at its account.
- Ruled out: unused-implementation: a live EOA (nonce 22, 1.44 ETH), the richest of the 183 accounts with this logic in the study's data. EIP-7702 accounts get no per-copy rows: this row carries the family's card.
- Ruled out: a stranger calling an onlySelf function was not run: new reverting calls with custom errors did not answer through the gateway; the source lines back it.
- Ruled out: old card findings/etwallet-a394b66f-7702-own-key-only.md: filed LOW, liveness; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked. No other filed card names this logic.
- Copies (#3670): 182 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 183, was every account the scan found on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 183 -> 182, in use, with their list (#3670).
- 2026-12-23: family keyed by the delegate (#4933, #3670).
