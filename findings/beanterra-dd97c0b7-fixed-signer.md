---
id: beanterra-dd97c0b7-fixed-signer
format: 2
title: Beanterra allowlist mints fail if resumed after the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fails only if minting resumes and the signer has real code; the key is fixed and minters cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  name: Beanterra
  code: verified
  code_url: https://etherscan.io/address/0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463#code
  copies: 1
  upgradeable: 'no'
  admin: '0x740bd230e0eb24fce639460c237f262b7fe56aa3'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Run any new allowlist mint before the signer's account takes real code; the public mint needs no signature
  but has one limit for all.
evidence_level: source
checks:
- id: wl
  source: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  file: Beanterra.sol
  lines:
  - 1186
  - 1193
  has: require(checkSig(msg.sender, wl_max, signature), "Invalid signature");
  says: a mint with a signature must pass the check, and then has a personal limit
  for:
  - evidence-1
  - what
- id: compare
  source: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  file: Beanterra.sol
  lines:
  - 1213
  - 1215
  has: return signer == keccak256(abi.encodePacked('Beanterra', _addr, cnt, stage)).recover(signature);
  says: the recovered signer must be the stored key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  file: Beanterra.sol
  lines:
  - 1156
  - 1163
  has: signer = _signer;
  says: the constructor sets the key, the one write to it in the source
  for:
  - justification
  - what
- id: public
  source: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  file: Beanterra.sol
  lines:
  - 1190
  - 1193
  has: require(mint_num + currMintCount <= stageAddrLimit[stage], "Exceed address mint limit");
  says: without a signature the general limit applies
  for:
  - action
  - evidence-1
  - what
- id: paused
  source: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  file: Beanterra.sol
  line: 1175
  has: require(!paused, "Contract paused");
  says: a mint needs the contract unpaused
  for:
  - justification
- id: pay
  source: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  file: Beanterra.sol
  line: 1179
  has: require(msg.value >= mint_num * stagePrice[stage], "Insufficient eth");
  says: the minter pays
  for:
  - whose
- id: unpause
  source: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  file: Beanterra.sol
  lines:
  - 1290
  - 1292
  has: paused = _state;
  says: the owner sets the pause
  for:
  - action
  - what
- id: wd
  source: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  file: Beanterra.sol
  lines:
  - 1301
  - 1303
  has: function withdrawFund(address _to) public onlyOwner
  says: the owner takes the proceeds out
  for:
  - whose
- id: name
  call: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  fn: name()(string)
  is: Beanterra
  says: the collection
  for:
  - what
- id: ispaused
  call: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  fn: paused()(bool)
  is: true
  says: the contract is paused
  for:
  - evidence-2
  - what
- id: sup
  call: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  fn: totalSupply()(uint256)
  is: 296
  says: 296 tokens exist
  for:
  - what
- id: stage
  call: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  fn: stage()(uint8)
  is: 3
  says: the stage is 3
  for:
  - what
- id: lim
  call: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  fn: stageLimit(uint8)(uint256)
  args:
  - 3
  is: 2500
  says: 2,500 in all in stage 3
  for:
  - what
- id: addr
  call: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  fn: stageAddrLimit(uint8)(uint256)
  args:
  - 3
  is: 5
  says: 5 for a wallet without a signature in stage 3
  for:
  - what
- id: resume
  call: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  data: '0x02329a290000000000000000000000000000000000000000000000000000000000000000'
  from: '0x740bd230e0eb24fce639460c237f262b7fe56aa3'
  is: 0x
  says: the owner's call that lifts the pause succeeds
  for:
  - what
- id: key
  call: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  fn: signer()(address)
  is: '0x4c2e77fe90b3b929016f2491ec925cb7cb81b7f6'
  says: the signer at the block
  for:
  - notes
- id: keycode
  code: '0x4c2e77fe90b3b929016f2491ec925cb7cb81b7f6'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: used
  tx: '0x8c1359539c6c0fc76354478213171570297cde32e632e6b37fda2f3a0967ee8a'
  to: '0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463'
  ok: true
  says: a mint with a signature went through in January 2022
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd97c0b7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: ''without one, a smaller limit applies'' is not true in general; say ''without one,
    the stage''s general limit applies'' (5 in stage 3, while real signed limits were 3, 6, 15 and 30); action:
    ''allows fewer tokens'' is wrong for the same reason; say the public mint needs no signature but has one limit
    for all, which the owner can set for a later stage; evidence-2 (true, but weak): the linked mint carries no
    signature; link a signed one, such as 0x8c1359539c6c0fc76354478213171570297cde32e632 (the card was edited after
    this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on the general limit''s wording; corrected, with a signed mint as evidence'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on the general limit's wording; corrected, with a signed mint as evidence"
  claims: "d3ab94a7160dd4773887bb946b30bb2d8bf45c835e416e413e3181923802774c"
related: []
---

## What happens

Beanterra gives a personal mint limit to callers with a signature of one key, set at deployment. Minting is dormant: paused at 296 of 2,500, but the owner can resume it. If the key has real code then, mints with a signature fail, and minters cannot make it vouch. Mints without one still work.

## Evidence

- [mint](https://etherscan.io/address/0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463#code) with a signature reverts unless it recovers to the stored signer; without one, the stage's general limit applies.
- [A signed mint](https://etherscan.io/tx/0x8c1359539c6c0fc76354478213171570297cde32e632e6b37fda2f3a0967ee8a) went through in January 2022; the contract is [paused](https://etherscan.io/address/0xdd97c0b7ed3dc93d09a681de0e7228b5dfeae463#readContract).

## Reviewer notes

### Mechanism

mint (Beanterra.sol lines 1174-1204) takes an optional signature. With one, checkSig (1213-1215) recovers the signer of the caller, its personal limit and the stage with OpenZeppelin's ECDSA and compares it with signer, written in the constructor (1160) and by no function; the caller may then mint up to its personal limit. Without one, stageAddrLimit applies. An empty recovery reverts in the library. The minter is the caller, so the signer cannot send the mint for it, and the minter cannot make the signer vouch: third-party.

State: dormant. The contract is paused in stage 3, whose limits are 2,500 in all and 5 for a wallet without a signature, at 0.05 ETH. The owner, an account without code that has sent 39 transactions, can lift the pause (1290-1292); the call succeeds from it at the block. Stages only move forward, and the owner can set up later ones.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: signer has one write, in the constructor; not a proxy.
- Ruled out: closed for good: the pause is the owner's to lift and the stage limit is not reached.
- Ruled out: mints stopping: a mint without a signature still works when minting is on.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: locked funds: withdrawFund is the owner's and needs no signature; the balance is 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
