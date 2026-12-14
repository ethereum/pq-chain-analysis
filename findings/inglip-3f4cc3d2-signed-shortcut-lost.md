---
id: inglip-3f4cc3d2-signed-shortcut-lost
format: 2
title: Inglip owner loses the signed trading enable once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: only the owner''s signed way stops, and only when its account takes real code; the direct
  call keeps working.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  name: INGLIP
  code: verified
  code_url: https://etherscan.io/address/0x3f4cc3d235286f621d293a7af9667ae045575fe2#code
  copies: 2
  family: 5e717a70bacb6539060eec009787cbf4
  upgradeable: 'no'
  admin: '0x3953b2be5792dd232b79acd067468d6f1f15d69b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct enableTrading call, not a signature, once the owner account takes real code; the signed way
  stops working.
evidence_level: source
checks:
- id: permit-body
  source: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  file: INGLIP.sol
  line: 718
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed way to enable trading takes v, r, s
  for:
  - what
- id: recover
  source: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  file: INGLIP.sol
  line: 743
  has: address sender = ecrecover(digest, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  file: INGLIP.sol
  line: 744
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal the stored owner, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  file: INGLIP.sol
  lines:
  - 699
  - 702
  has: function enableTrading() external onlyOwner {
  says: the same act has a direct call, gated only by the owner check, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sets
  source: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  file: INGLIP.sol
  lines:
  - 745
  - 747
  has: tradingActive = true;
  says: the signed call sets trading and swaps on
  for:
  - evidence-2
- id: owner-key
  call: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  fn: owner()(address)
  is: '0x3953b2be5792dd232b79acd067468d6f1f15d69b'
  says: the stored owner the signature must match, at this block
  for:
  - justification
- id: owner-no-code
  code: '0x3953b2be5792dd232b79acd067468d6f1f15d69b'
  is: empty
  says: the owner account holds no code today, so it still signs and can still call
  for:
  - justification
- id: trading-on
  call: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  fn: tradingActive()(bool)
  is: true
  says: trading is already enabled at the block
  for:
  - what
- id: no-1271
  bytecode: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 check of a signer's account; the code takes ECDSA recoveries only
  for:
  - justification
  - what
- id: supply
  call: '0x3f4cc3d235286f621d293a7af9667ae045575fe2'
  fn: totalSupply()(uint256)
  is: '420690000000000000000000000000000'
  says: the token at this address holds its full supply, a deployed token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f4cc3d2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: INGLIP token (verified source): the row moves from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost
    (PQ-19) on the author''s pattern test - patterns.md''s choosing rule reads the surviving direct call first,
    and the same act the signed path does (enableTrading) has an onlyOwner direct call (enableTrading, lines 699-702)
    beside the signed enableTradingWithPermit, so an owner whose account takes real code loses only the signed way
    while the direct call keeps working; an EIP-7702 delegation keeps both. State at the block: tradingActive and
    swapEnabled are already true, the only writes to tradingActive set it true, and updateSwapEnabled keeps the
    enable path reopenable, so the signature has almost nothing left to switch on and the path is not closed; the
    owner is a live codeless EOA. INFORMATIONAL (the row was LOW). The row stands for 2 addresses of this code:
    this card reads only this address''s own state (its own 90-day call count is 0; the study''s 13 transactions
    to 2026-11-06 cover both copies) - the second copy is listed on the task for the lead''s copy hunt. Refuter
    agreed with no objections (its own re-reads of the owner, sale state, source lines and selector absence); reader
    settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok; source: single ecrecover requires owner() (743-744), direct onlyOwner enableTrading (699-702) survives, no 1271 selector, trading on, owner codeless - PQ-19 notice settled."
  claims: "eca8421a8d8f8a7f88499b6b93a2bc2bb000935bc3f501a7ea2204f520a5153e"
related: []
---

## What happens

The Inglip token lets its owner enable trading by signature or direct call; a signature must recover to the owner. Trading is already enabled at this block. An owner whose account takes real code loses only the signed way; the direct call keeps working, and an EIP-7702 delegation still recovers.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x3f4cc3d235286f621d293a7af9667ae045575fe2#code) recovers the signature and requires it to equal the stored owner.
- [enableTrading](https://etherscan.io/address/0x3f4cc3d235286f621d293a7af9667ae045575fe2#code) sets the same flags for the owner's own call, with no signature.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 718-748) builds an EIP-712 digest over the domain 'Trading Token', version '1', and the struct Permit('Enable Trading', nonce 0), recovers the signer with ecrecover (line 743) and requires it to equal owner() (line 744), then sets tradingActive and swapEnabled to true. enableTrading (lines 699-702) is the same act by direct call: onlyOwner, no signature. The signature is checked against the stored owner of the Ownable base; transferOwnership and renounceOwnership (lines 37-47), both callable by the owner itself, replace that key. At block 26,438,999 owner() is 0x3953B2Be5792DD232b79aCD067468D6F1F15d69b, an account with no code, and tradingActive and swapEnabled are already true. The only writes to tradingActive in the verified source are these two functions, both to true, so nothing can turn trading off; only updateSwapEnabled (lines 803-805) can set swapEnabled false, and the owner's direct enableTrading call re-enables it without a signature. The source holds no other ecrecover and no isValidSignature selector. Under EIP-8151 an owner account that takes real code makes the recovery return nothing, so the signed call reverts 'Invalid signature' for that owner; a 7702 delegation still recovers, and every owner function still works when the owner calls it directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: the code holds no isValidSignature selector (checked in both byte shapes) and the verified source has no branch that asks the signer's account.
- Ruled out: the key unset or already a contract: owner() is 0x3953B2Be5792DD232b79aCD067468D6F1F15d69b and its account held no code at the block, so the key is live and a signature can still match it.
- Ruled out: the signed path closed for good: it is not; the owner can still pause swaps, and either path re-enables them, so the signed call keeps a use.
- Ruled out: a signature another party already holds and the contract checks later: the signature is consumed in the same call that enables trading, and nobody else holds it.
- Ruled out: a fixed gas amount on the recovery: the study's scan of this code records no gas constant on the recovery call, and the signed call is an ordinary transaction with its own gas.
- Ruled out: an unused or other copy of the code: two addresses run it; the state read here (owner, flags) is this address's own, and the family's recent activity is the study's figure for both copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
