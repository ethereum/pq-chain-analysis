---
id: ownbitmultisig-ac48c371-wallets-fixed-signers
format: 2
title: Ownbit 2-of-2 wallet locks its funds if either owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner moves to real code, and the owners can move the funds to a new wallet
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  name: OwnbitMultiSig
  project: ownbit
  code: verified
  code_url: https://etherscan.io/address/0xac48c3712cc677d59566c37e6eb5eccccd207d1b#code
  copies: 139
  family: bd7bb1ad5360b14876615c66a4fcd3f2
  upgradeable: 'no'
value:
  usd: 1226423
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move this wallet's funds to a new wallet before either of its two owners moves its account to real code.
evidence_level: executed
checks:
- id: ecdsa
  source: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  file: OwnbitMultiSig.sol
  line: 167
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  file: OwnbitMultiSig.sol
  lines:
  - 178
  - 181
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be an owner, or the signatures are refused
  for:
  - evidence-1
  - what
- id: required
  source: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  file: OwnbitMultiSig.sol
  line: 162
  has: require(vs.length >= required);
  says: at least `required` signatures are needed
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  file: OwnbitMultiSig.sol
  lines:
  - 64
  - 74
  has: owners = _owners;
  says: the constructor sets the owners and the threshold
  for:
  - what
- id: spenderc20
  source: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  file: OwnbitMultiSig.sol
  lines:
  - 130
  - 140
  has: Erc20(erc20contract).transfer(destination, value);
  says: a spend signed by enough owners sends tokens to any other address
  for:
  - action
  - justification
- id: owners
  call: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  fn: getOwners()(address[])
  is:
  - '0x3b221ec25ecf0363248f2873feca92d3fb001b23'
  - '0xa905a19a37ccb071a2cc2e5ec89a506865fa5b7d'
  says: the wallet has two owners
  for:
  - action
  - evidence-3
  - what
  - whose
- id: required-call
  call: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - what
- id: spendnonce
  call: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  fn: getSpendNonce()(uint256)
  is: 0
  says: the wallet has never spent
  for:
  - evidence-3
- id: code1
  code: '0x3b221ec25ecf0363248f2873feca92d3fb001b23'
  is: empty
  says: the first owner has no code
  for:
  - evidence-3
- id: code2
  code: '0xa905a19a37ccb071a2cc2e5ec89a506865fa5b7d'
  is: empty
  says: the second owner has no code
  for:
  - evidence-3
- id: no-add
  selector: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  fn: addOwner(address)
  absent: true
  says: there is no addOwner function
  for:
  - what
- id: no-remove
  selector: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  fn: removeOwner(address)
  absent: true
  says: there is no removeOwner function
  for:
  - what
- id: no-replace
  selector: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  fn: replaceOwner(address,address)
  absent: true
  says: there is no replaceOwner function
  for:
  - what
- id: no-change
  selector: '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  fn: changeRequirement(uint256)
  absent: true
  says: there is no changeRequirement function
  for:
  - what
- id: replay-tx
  tx: '0xa98ab2c7e350ba72d0db6a426c1dc55f210b05fcf9fd942830abb6035826b739'
  to: '0xeca268e09aff1873bcaab535a4cb71444028e9c5'
  ok: true
  says: the replayed spend is a direct call to another wallet
  for:
  - evidence-2
- id: copy-code
  code: '0xeca268e09aff1873bcaab535a4cb71444028e9c5'
  is: contract
  bytes: 5011
  says: that wallet's runtime code has this wallet's size (its hash is the same)
  for:
  - evidence-2
- id: replay-code
  replay: '0xa98ab2c7e350ba72d0db6a426c1dc55f210b05fcf9fd942830abb6035826b739'
  run: eip8151_signer_code
  ok: false
  says: a real spend on a copy of this code reverts under EIP-8151 when the signer has code
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0xa98ab2c7e350ba72d0db6a426c1dc55f210b05fcf9fd942830abb6035826b739'
  run: eip8151_signer_delegated
  ok: true
  says: the same spend passes when the signer has an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0xa98ab2c7e350ba72d0db6a426c1dc55f210b05fcf9fd942830abb6035826b739'
  run: eip8151
  ok: true
  says: the same spend passes under EIP-8151 when nobody migrates
  for:
  - justification
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
  is: 1227639826105
  says: the wallet holds 1,227,639.83 USDT
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-ac48c371, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OwnbitMultiSig: 2-of-2, owners fixed, spends only by both owners'' ECDSA signatures, no caller
    approval. Holds 1,227,640 USDT, never spent, no calls in the 90 days; locks if either owner moves to real code.
    Re-rated HIGH to INFORMATIONAL (PQ-17). Refuter agreed with no objection.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: An owner or relayer can submit after both owners' wallets vouch in the same transaction. The owners can choose the recipient and spendAny can send ETH without the transfer stipend."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from both of its two owners; owners and threshold are fixed at deployment, and anyone may relay a signed spend. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so one such owner locks it.

## Evidence

- [_validSignature](https://etherscan.io/address/0xac48c3712cc677d59566c37e6eb5eccccd207d1b#code) recovers each signature with ecrecover and accepts only distinct owners, at least two of them.
- [A real spend](https://etherscan.io/tx/0xa98ab2c7e350ba72d0db6a426c1dc55f210b05fcf9fd942830abb6035826b739) on a copy of this code reverts when its signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0xac48c3712cc677d59566c37e6eb5eccccd207d1b#readContract) holds 1,227,639.83 USDT, has never spent, and its two owners have no code.

## Reviewer notes

### Mechanism

spend (lines 116-124), spendERC20 (130-140) and spendAny (146-154) each refuse this wallet as destination and call _validSignature (158-171): at least `required` signatures (2 at the block, getRequired), each recovered with ecrecover (line 167), and _distinctOwners (174-190) requires every recovered address to be a distinct isOwner entry. isOwner, owners and required are written only in the constructor (64-74); no other function writes them, and no function acts on msg.sender, so there is no direct path for an owner. There is no ERC-1271 or code-size branch. Under EIP-8151 ecrecover returns nothing for an owner with real code, so _distinctOwners fails; with two owners and two required, one owner with real code locks the wallet for good. An EIP-7702 delegation still recovers. The wallet has never spent (getSpendNonce 0) and received no call in the 90 days to the block, but holds its USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: _validSignature and _distinctOwners have none (lines 158-190).
- Ruled out: a function that replaces owners or the threshold: only the constructor writes them (lines 64-74); addOwner, removeOwner, replaceOwner and changeRequirement are absent from the runtime code, and the code is not a proxy.
- Ruled out: a signed self-call to change owners: every spend function rejects destination == address(this) (lines 117, 131, 147).
- Ruled out: a direct path for an owner as caller: no function reads msg.sender for authorisation.
- Ruled out: breaks under the change alone: the real spend on a copy replayed under EIP-8151 with no migration succeeds (gas 71,006 vs 67,906).
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 167).
- Ruled out: that this card speaks for every copy: the 138 other addresses running this code have their own owners and thresholds; the replayed spend went to the copy 0xeca268e09aff1873bcaab535a4cb71444028e9c5, whose runtime code hash equals this wallet's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
