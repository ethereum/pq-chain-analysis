---
id: rariminev2-3b5d2b25-rotate-signer-before-migrating
format: 2
title: Reward claims stop counting if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  name: RariMineV2
  code: verified
  code_url: https://etherscan.io/address/0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x256effcea2ab308d31e318728d2615545171d85b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership, and re-sign open balances, before moving the owner's
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  file: RariMineV2.sol
  line: 615
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: the signed balance list is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  file: RariMineV2.sol
  line: 676
  has: require(prepareMessage(_balances).recover(v, r, s) == owner(), "owner should sign balances");
  says: claim requires the recovered signer to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  file: RariMineV2.sol
  line: 684
  has: require(token.transferFrom(tokenOwner, msg.sender, toClaim), "transfer is not successful");
  says: a claim is paid by transferFrom from tokenOwner
  for:
  - what
- id: rotate
  source: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  file: RariMineV2.sol
  line: 92
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: the owner can hand ownership to a new key
  for:
  - action
  - evidence-2
  - justification
- id: override
  source: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  file: RariMineV2.sol
  line: 693
  has: function doOverride(Balance[] memory _balances) public onlyOwner {
  says: the owner can set claimed amounts, cancelling unclaimed balances
  for:
  - notes
- id: owner
  call: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  fn: owner()(address)
  is: '0x256effcea2ab308d31e318728d2615545171d85b'
  says: the owner whose signature claims need
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x256effcea2ab308d31e318728d2615545171d85b'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x256effcea2ab308d31e318728d2615545171d85b'
  is: 116
  says: the owner key has sent 116 transactions
  for:
  - notes
- id: token
  call: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  fn: token()(address)
  is: '0xfca59cd816ab1ead66534d82bc21e7515ce441cf'
  says: the token claims pay
  for:
  - notes
- id: tokenname
  call: '0xfca59cd816ab1ead66534d82bc21e7515ce441cf'
  fn: symbol()(string)
  is: RARI
  says: the token is RARI
  for:
  - what
- id: tokenowner
  call: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  fn: tokenOwner()(address)
  is: '0x2baf03e3030f0c8685534a3b603c13a4828036c7'
  says: the account claims are paid from
  for:
  - what
- id: fundbal
  call: '0xfca59cd816ab1ead66534d82bc21e7515ce441cf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2baf03e3030f0c8685534a3b603c13a4828036c7'
  is: 0
  says: the funding account holds no RARI
  for:
  - what
- id: fundtry
  call: '0xfca59cd816ab1ead66534d82bc21e7515ce441cf'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x2baf03e3030f0c8685534a3b603c13a4828036c7'
  - '0x256effcea2ab308d31e318728d2615545171d85b'
  - 1
  from: '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: a payout of 1 unit from the funding account, made by this contract, reverts
  for:
  - what
- id: allow
  call: '0xfca59cd816ab1ead66534d82bc21e7515ce441cf'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2baf03e3030f0c8685534a3b603c13a4828036c7'
  - '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  is: 22871922147508533677836778
  says: the funding account still approves this contract
  for:
  - notes
- id: held
  call: '0xfca59cd816ab1ead66534d82bc21e7515ce441cf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd'
  is: 0
  says: the contract holds no RARI
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3b5d2b25, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: RariMineV2 claims need the owner''s ECDSA signature on the balance list; owner
    can transferOwnership. Dormant. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "5c5e07cde5833ee273b9181f335e5a7c099ad4b03ed9ed9abd9a5835cd1c0f2b"
related: []
---

## What happens

A claim pays RARI from a funding account only when the balance list carries the owner's ECDSA signature. If the owner's account takes real code, no claim passes; an EIP-7702 delegation keeps working. At the block the funding account holds no RARI, so claims cannot pay out now.

## Evidence

- [claim](https://etherscan.io/address/0x3b5d2b254224954547a33cbf753bcaa5eb4b27bd#code) recovers the signer with ecrecover and requires it to be the owner.
- The [owner](https://etherscan.io/address/0x256effcea2ab308d31e318728d2615545171d85b) is an account without code and can hand ownership on with transferOwnership.

## Reviewer notes

### Mechanism

claim (lines 675-691) builds a personal-sign message from the hash of the balance list, recovers it with ecrecover (line 615) and requires the result to equal owner() (line 676). It then pays the caller's listed value minus what it already claimed, by transferFrom of the RARI token from tokenOwner (line 684). transferOwnership (line 92, onlyOwner) replaces the owner; doOverride (line 693, onlyOwner) sets claimed amounts, so the owner can already cancel unclaimed balances without migrating. At block 26,438,999 the owner is an account without code (nonce 116); tokenOwner has approved this contract for about 22.9 million RARI but holds 0 RARI, so a transferFrom from this contract reverts and claims are dormant until tokenOwner is refilled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: claim has none (line 676 compares the ecrecover result with owner()).
- Ruled out: a voided-voucher rating: the owner can already cancel unclaimed balances with doOverride (line 693) without migrating, so this is a notice.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover (line 615), which forwards the available gas.
- Ruled out: the contract holding funds: it holds 0 RARI; claims are paid from tokenOwner's balance, which is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
