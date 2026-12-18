---
id: snpctoken-752ff65b-signed-shortcut-lost
format: 2
title: SnapCoin owner loses its signed self-destruct, not withdraw, on real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: the owner still sends the same ETH to itself by a direct withdraw
  call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  name: SNPCToken
  code: verified
  code_url: https://etherscan.io/address/0x752ff65b884b9c260d212c804e0b7aceea012473#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Use withdraw by direct call instead of the signed selfDestruct once the owner's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  file: SNPCToken.sol
  line: 275
  has: if (ecrecover(prefixedHash(), v, r, s) != owner) {
  says: the signature must recover to the stored owner, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sdfn
  source: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  file: SNPCToken.sol
  line: 274
  has: function selfDestruct(uint8 v, bytes32 r, bytes32 s) public onlyOwner {
  says: selfDestruct is callable only by the owner and takes a signature
  for:
  - action
  - evidence-1
  - what
- id: sd
  source: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  file: SNPCToken.sol
  line: 278
  has: selfdestruct(owner);
  says: the self-destruct sends the contract's ETH to the owner
  for:
  - justification
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x752ff65b884b9c260d212c804e0b7aceea012473'
  is: '0'
  says: the token contract holds no ETH at the block
  for:
  - what
  - whose
- id: eip6780
  ref: https://github.com/ethereum/EIPs/blob/688e939c4e0968f0cbc6a4e79426b498869eec19/EIPS/eip-6780.md
  says: SELFDESTRUCT outside the creating transaction only sends the balance and keeps the code
  for:
  - what
- id: rotate
  source: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  file: SNPCToken.sol
  lines:
  - 111
  - 113
  has: pendingOwner = newOwner;
  says: the owner can name a new pending owner
  for:
  - notes
- id: claim
  source: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  file: SNPCToken.sol
  lines:
  - 119
  - 122
  has: owner = pendingOwner;
  says: the pending owner claims the role, replacing the key the signature must match
  for:
  - notes
- id: owner
  call: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  fn: owner()(address)
  is: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  min: 96204
  says: the owner sends transactions, so the key is live
  for:
  - notes
- id: no1271
  bytecode: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no1271oz
  bytecode: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  for:
  - notes
- id: selfbal
  call: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  fn: balanceOf(address)(uint256)
  args:
  - '0x752ff65b884b9c260d212c804e0b7aceea012473'
  is: '0'
  says: the contract holds none of its own token
  for:
  - notes
- id: withdraw
  source: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  file: SNPCToken.sol
  lines:
  - 312
  - 320
  has: function withdrawTokens(address _someToken) public onlyOwner {
  says: the owner withdraws ETH and tokens by direct calls without a signature
  for:
  - notes
- id: withdraw-eth
  source: '0x752ff65b884b9c260d212c804e0b7aceea012473'
  file: SNPCToken.sol
  lines:
  - 312
  - 313
  has: owner.transfer(address(this).balance);
  says: withdraw sends the contract's ETH balance to the owner by a direct owner-only call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-752ff65b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: withdraw() (onlyOwner, no signature) sends the same ETH to the owner as the post-EIP-6780
    self-destruct, so the same act stays open by a direct call: PQ-19, and the card should say so; direct-path:
    the card omits withdraw(); it should state that the owner keeps that direct path, still INFORMATIONAL, impact
    liveness (the card was edited after this answer)'
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SNPCToken (verified): the owner-only selfDestruct needs ecrecover to return the owner (line 275);
    no ERC-1271 selector in either form. The refuter objected that since EIP-6780 the self-destruct only sends the
    balance to the owner, which withdraw (lines 312-313, owner-only, no signature) also does by a direct call, so
    the same act stays open (patterns.md, LESSONS #855). I moved it to signed-shortcut-lost, PQ-19, INFORMATIONAL
    (from the study''s LOW under rotate-signer), added the withdraw check and rewrote the title, justification,
    action and evidence-2. The contract holds nothing; impact liveness.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selfDestruct (SNPCToken.sol:274-278) is onlyOwner and needs ecrecover to equal owner; withdraw (312-313) sends the same ETH by direct owner call; owner live EOA, both 1271 forms absent"
  claims: "3a4d56c3a466dd4e1c286b9914f44d416492818329578ed1871d5cf26aab2e63"
related: []
---

## What happens

SnapCoin's emergency self-destruct runs only when the owner calls it with its own ECDSA signature. Since EIP-6780 it only sends the token's ETH, none at the block, to the owner, as a direct withdraw does. If the owner's account takes real code, that call fails; an EIP-7702 delegation keeps working.

## Evidence

- [selfDestruct](https://etherscan.io/address/0x752ff65b884b9c260d212c804e0b7aceea012473#code) is owner-only and reverts unless the signature recovers to the owner.
- [withdraw](https://etherscan.io/address/0x752ff65b884b9c260d212c804e0b7aceea012473#code) sends the same ETH balance to the owner by a direct owner-only call, with no signature.

## Reviewer notes

### Mechanism

selfDestruct(v, r, s) (SNPCToken.sol, lines 274-279) is onlyOwner and recovers a prefixed hash of "Signed for Selfdestruct", the contract and msg.sender with ecrecover; it reverts unless the result equals the stored owner, then calls selfdestruct(owner). Under EIP-6780, live on mainnet since Cancun, a selfdestruct in a contract not created in the same transaction only sends its ETH balance and keeps its code; the contract holds no ETH at the block and its fallback rejects ETH. The owner is an account without code at the block (nonce 96,204). transferOwnership (lines 111-114) sets a pending owner that claimOwnership (lines 119-123) installs, so the owner can move the role to another key before taking real code. Token transfers, approvals, burns, withdraw and withdrawTokens use no signature. withdraw (lines 312-313) sends the same balance to the owner by a direct call, so the same act stays open (PQ-19, not a stored-key notice).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the source has none, and the runtime code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a failure with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, and the dossier lists no replays.
- Ruled out: locked funds: the contract holds 0 ETH and 0 of its own token at the block; withdraw and withdrawTokens move funds to the owner by a direct owner call without a signature.
- Ruled out: a closed path: the owner is set and is an account without code that sends transactions (nonce 96,204), so the signed path is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
