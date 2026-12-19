---
id: buylifc-f7e1c283-rotate-signer-before-migrating
format: 2
title: Lifestory LIFC sale stops if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Sales stop only if the signer moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  name: BuyLIFC
  project: lifestory
  code: verified
  code_url: https://etherscan.io/address/0xf7e1c2830ec55f052738dd7e7c6761de5c69762c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x564afd625b09e4d846e9c377cda72510ff2e7e13'
value:
  usd: 59
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSigningAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  line: 1900
  has: address signer = ECDSA.recover(hash, sign.v, sign.r, sign.s);
  says: buy recovers the signer of the offer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  line: 1902
  has: 'require(signer == signingKey, "BUY_TOKEN: invalid signature");'
  says: the recovered signer must equal the stored signingKey
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  line: 912
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: payout
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  line: 1966
  has: _lifeCoinContract.safeTransfer(msg.sender, amount);
  says: on a valid signature the buyer receives LIFC from this contract
  for:
  - what
- id: lifc-addr
  bytecode: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  has: 03d36e88640ef26f269d2042750abae34d7cde28
  says: the LIFC token address is an immutable in the runtime code
  for:
  - what
- id: lifc-bal
  call: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  is: '98760745610479711302976'
  says: the contract holds about 98,760 LIFC to sell
  for:
  - what
- id: rotate
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  lines:
  - 1921
  - 1923
  has: function setSigningAddress(address newSigningKey) public onlyOwner {
  says: setSigningAddress replaces the signing key, owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  line: 1796
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions require the caller to be the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner
  call: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  fn: owner()(address)
  args: []
  is: '0x564afd625b09e4d846e9c377cda72510ff2e7e13'
  says: the owner at the block is a non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x564afd625b09e4d846e9c377cda72510ff2e7e13'
  is: empty
  says: the owner is an account without code, which can send the setter call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  fn: signingKey()(address)
  args: []
  is: '0x83b3fc7fffa00551ce4ba72c7a561683aa707ccb'
  says: the stored signing key at the block
  for:
  - notes
- id: signer-eoa
  code: '0x83b3fc7fffa00551ce4ba72c7a561683aa707ccb'
  is: empty
  says: the signing key's account has no code, so its signatures count today
  for:
  - notes
- id: tx
  tx: '0xbf1ca71fe49b4cc4580d9751938ea3f847e881b1db849928721c88ccba97d37c'
  to: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  ok: true
  says: a buy call to this contract succeeded, so a signature recovering to the signing key was accepted
  for:
  - notes
- id: withdraw-eth
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  lines:
  - 1973
  - 1974
  has: payable(msg.sender).transfer(address(this).balance);
  says: the owner withdraws all ETH the sale collected
  for:
  - whose
- id: withdraw-token
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  lines:
  - 1981
  - 1983
  has: currency.safeTransfer(msg.sender, currency.balanceOf(address(this)));
  says: the owner withdraws any token balance, so what the contract holds is the operator's
  for:
  - whose
- id: team
  source: '0xf7e1c2830ec55f052738dd7e7c6761de5c69762c'
  file: BuyLIFC.sol
  line: 1845
  has: BuyLIFC - Lifestory buying LIFC contract (BUY_TOKEN)
  says: the verified source names Lifestory as the contract's team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7e1c283, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-42, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lifestory BuyLIFC sale: buy accepts an offer only when ECDSA recovers the stored signing key,
    no ERC-1271 and no unsigned buy; the owner (a live account without code) replaces the key with setSigningAddress.
    Holds about 98,760 LIFC and 0.033 ETH that only the owner withdraws (operator). A migration notice: INFORMATIONAL
    PQ-17 (was LOW). Reader''s correction after the card check: dropped the evidence bullet that called the cited
    June 2023 transaction a purchase, which no check showed. Refuter had agreed with the earlier text.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires ECDSA.recover to equal signingKey (BuyLIFC.sol:1900-1902), with no ERC-1271 or unsigned buy; owner-only setSigningAddress (1921) and an owner without code back the fix"
  claims: "f599bad48866e9c6f094ab8de93424a3aa4899203280d2fa14578366647b813d"
related: []
---

## What happens

This contract sells LIFC to a buyer who sends an offer signed by one stored signing key; it holds about 98,760 LIFC. If that key's account moves to real code, its signatures stop counting and sales stop; an EIP-7702 delegation keeps working. The owner can set a new key.

## Evidence

- [buy](https://etherscan.io/address/0xf7e1c2830ec55f052738dd7e7c6761de5c69762c#code) recovers the offer's signer with ECDSA and requires it to equal the stored signingKey.
- [setSigningAddress](https://etherscan.io/address/0xf7e1c2830ec55f052738dd7e7c6761de5c69762c#code) lets the owner, an account without code, replace the signing key.

## Reviewer notes

### Mechanism

buy is guarded by requiresValidSignature: it checks the deadline, hashes an EIP-712 BuyLIFC struct bound to msg.sender and a per-buyer nonce, recovers the signer with OpenZeppelin ECDSA.recover (which calls ecrecover and forwards all gas) and requires the result to equal the stored signingKey. On a match it takes payment (ETH or an ERC-20) and sends the buyer LIFC from this contract's balance. setSigningAddress (onlyOwner) replaces signingKey. At the block signingKey is 0x83b3fc7f...7ccb, an account without code, and the owner is 0x564afd62...7e13, also without code. The contract holds about 98,760 LIFC (token 0x03d36e88...de28, an immutable in the bytecode) and about 0.0327 ETH that only the owner can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: buy only compares the ecrecover result with signingKey.
- Ruled out: a direct way to buy without the signature: buy is the only function that sends LIFC to a buyer, and it always runs the signature check; the owner can instead withdraw tokens.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas, so nothing breaks under the change with nobody migrating.
- Ruled out: a closed path: the signing key is set to an account without code, the owner is a live account without code, and the contract still holds LIFC to sell.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
