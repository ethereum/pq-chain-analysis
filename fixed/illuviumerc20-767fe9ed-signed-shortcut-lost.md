---
id: illuviumerc20-767fe9ed-signed-shortcut-lost
format: 2
title: ILV holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  name: IlluviumERC20
  project: illuvium
  label: 'Illuvium: ILV Token'
  code: verified
  code_url: https://etherscan.io/address/0x767fe9edc9e0df98e07454847909b5e959d7ca0e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3025
  basis: held
activity:
  txs_90d: 38854
impact: liveness
action: Tell ILV holders whose accounts will take real code to delegate votes by calling delegate, not by a signed
  delegateWithSig.
evidence_level: source
checks:
- id: name
  call: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  fn: name()(string)
  is: Illuvium
  says: the token's name on chain is Illuvium
  for:
  - notes
- id: symbol
  call: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  fn: symbol()(string)
  is: ILV
  says: the token's symbol is ILV
  for:
  - what
- id: supply
  call: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  fn: totalSupply()(uint256)
  is: '9177690019543158901579486'
  says: 9,177,690 ILV are in supply
  for:
  - what
- id: hold-6a09
  call: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6a091a3406e0073c3cd6340122143009adac0eda'
  is: '298611273444373556130981'
  says: 0x6a091a34…0eda holds 298,611 ILV
  for:
  - notes
- id: hold-91d4
  call: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91d40e4818f4d4c57b4578d9eca6afc92ac8debe'
  is: '41319444785991000000000'
  says: 0x91d40e48…ebe holds 41,319 ILV
  for:
  - notes
- id: features
  call: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  fn: features()(uint256)
  is: '65535'
  says: 'features are 0xffff: delegations (0x20) and delegations on behalf (0x40) are both enabled'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-recover
  source: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  file: Users/pedrobergamini/Illuvium/illuvium-contracts/contracts/token/IlluviumERC20.sol
  line: 1011
  has: address signer = ecrecover(digest, v, r, s);
  says: delegateWithSig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: bysig-zero
  source: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  file: Users/pedrobergamini/Illuvium/illuvium-contracts/contracts/token/IlluviumERC20.sol
  line: 1014
  has: require(signer != address(0), "invalid signature");
  says: a zero recovery reverts
  for:
  - evidence-1
  - what
- id: bysig-acts
  source: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  file: Users/pedrobergamini/Illuvium/illuvium-contracts/contracts/token/IlluviumERC20.sol
  line: 1022
  has: __delegate(signer, _to);
  says: the votes delegated are the recovered signer's
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-direct
  source: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  file: Users/pedrobergamini/Illuvium/illuvium-contracts/contracts/token/IlluviumERC20.sol
  lines:
  - 975
  - 977
  has: __delegate(msg.sender, _to);
  says: delegate delegates the caller's own votes with no signature when delegations are enabled
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-permit
  bytecode: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  has: d505accf
  absent: true
  says: the code holds no permit selector
  for:
  - notes
- id: no-1271
  bytecode: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0x767fe9edc9e0df98e07454847909b5e959d7ca0e'
  file: IlluviumERC20.sol
  line: 9
  has: '@title Illuvium (ILV) ERC20 token'
  says: 'the verified source names the team: @title Illuvium (ILV) ERC20 token'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-767fe9ed, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $3,025 this address holds is tokens stuck at the token''s own address (2,094.57 USDC
    of it; no function in IlluviumERC20 moves them, and delegation never touches them), not shown to be users''
    funds; the checks offered (supply, ILV balances of the pair 0x6a09… and the EOA 0x91d4…) are about ILV held
    elsewhere. Set whose to null (or back ''users'' with a check that the stuck tokens are users''), and if the
    card names who relies on delegation, say ''ILV holders'' in What happens, not as the ow (the card was edited
    after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IlluviumERC20 (ILV): no permit; delegateWithSig (ECDSA only, no ERC-1271) beside delegate, both
    features on; 9.18M ILV with holders; the $3,025 is stuck at the token address (whose unset). LOW -> INFORMATIONAL
    PQ-19, liveness. Refuter objected only to whose users; the reader unset it and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team illuvium rests on `team`: /Users/pedrobergamini/Illuvium/illuvium-contracts/contracts/token/IlluviumERC20.sol lines 9-9: * @title Illuvium (ILV) ERC20 token"
  claims: "01f71381905a9b001a348e3a77f03af3a0de50a0b072b63a345f8ac44d93ffdf"
related: []
---

## What happens

The ILV token lets holders of its 9.18M ILV delegate their votes by an ECDSA signature (delegateWithSig) or by a direct delegate call; both are enabled. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [delegateWithSig](https://etherscan.io/address/0x767fe9edc9e0df98e07454847909b5e959d7ca0e#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x767fe9edc9e0df98e07454847909b5e959d7ca0e#code) delegates the caller's own votes with no signature; the token's features enable both.

## Reviewer notes

### Mechanism

delegateWithSig (IlluviumERC20.sol 997-1023) requires feature FEATURE_DELEGATIONS_ON_BEHALF (0x40), builds the EIP-712 digest, recovers the signer with plain ecrecover (line 1011, no fixed gas amount), requires a non-zero result (1014), the signer's nonce and an unexpired deadline, and delegates the signer's votes (1022). delegate (973-978) requires FEATURE_DELEGATIONS (0x20) and delegates msg.sender's votes with no signature. features() is 0xffff at the block, so both bits are set. Under EIP-8151 the recovery returns nothing for an account with real code, so delegateWithSig reverts for it; an EIP-7702 delegation still recovers. The code never asks the holder's account: neither isValidSignature selector is in the runtime code. The token has no permit: delegateWithSig is its only recovery. Transfers, approve and transferFrom take no signature. An access manager can change the features (updateFeatures), which is not an EIP-8151 effect.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a permit or other signed path: the source calls ecrecover only in delegateWithSig (line 1011), and the code has no permit selector.
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a break with nobody migrating: delegateWithSig uses Solidity's plain ecrecover with no fixed gas amount; the dossier lists no replays and no copies.
- Ruled out: the held value as the exposure: the 3,025 USD the tool counts is held by the token address itself; the holders' money is the 9.18M ILV supply held by others.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
