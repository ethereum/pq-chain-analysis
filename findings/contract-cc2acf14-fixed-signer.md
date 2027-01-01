---
id: contract-cc2acf14-fixed-signer
format: 2
title: NFT sale stops minting if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases need a signature from the signer stored at initialization; if that account takes real code,
  purchases revert.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc2acf141aa84e8024982ee48cc79eedc7920779'
  code: bytecode
  code_url: https://etherscan.io/address/0xcc2acf141aa84e8024982ee48cc79eedc7920779#code
  proxy_of: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  copies: 1
  upgradeable: 'no'
  admin: '0x264da74351d937a15868107b322bd7c379eab826'
value:
  usd: 20
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new sale with a new signer, before the signer migrates.
evidence_level: bytecode
checks:
- id: clone-code
  code: '0xcc2acf141aa84e8024982ee48cc79eedc7920779'
  is: contract
  bytes: 45
  says: the clone is 45 bytes of code
  for:
  - evidence-1
- id: clone-impl
  bytecode: '0xcc2acf141aa84e8024982ee48cc79eedc7920779'
  has: 73a3c3ab8d59047cb321ab65b83d4a321d6440cf45
  says: the clone embeds implementation 0xa3c3ab8d
  for:
  - evidence-1
- id: impl-code
  code: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  is: contract
  bytes: 7682
  says: the implementation is 7,682 bytes of code
  for:
  - evidence-1
- id: selector
  bytecode: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  has: 636222cb6c14
  says: the dispatcher carries selector 0x6222cb6c
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  has: 6020604051602081039080840390855afa15
  says: the purchase handler calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  has: 609e546001600160a01b03908116911614
  says: the recovered address is compared with the signer at slot 0x9e
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xcc2acf141aa84e8024982ee48cc79eedc7920779'
  slot: '0x9e'
  is: '0x000000000000000000000000264da74351d937a15868107b322bd7c379eab826'
  says: slot 0x9e holds signer 0x264da743
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-getter
  call: '0xcc2acf141aa84e8024982ee48cc79eedc7920779'
  fn: owner()(address)
  is: '0x264da74351d937a15868107b322bd7c379eab826'
  says: owner() is 0x264da743
  for:
  - evidence-2
  - whose
- id: owner-code
  code: '0x264da74351d937a15868107b322bd7c379eab826'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x264da74351d937a15868107b322bd7c379eab826'
  min: 1
  says: the signer account is live
  for:
  - notes
- id: init-reverts
  call: '0xcc2acf141aa84e8024982ee48cc79eedc7920779'
  fn: initialize()
  reverts: true
  says: the initializer is already used
  for:
  - evidence-2
- id: no-setter
  selector: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner function
  for:
  - action
  - evidence-1
- id: no-1271
  selector: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - upgradeable
- id: withdraw-sel
  bytecode: '0xa3c3ab8d59047cb321ab65b83d4a321d6440cf45'
  has: 637d9b97e014
  says: the implementation carries withdrawOwnerFunds 0x7d9b97e0
  for:
  - evidence-2
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc2acf141aa84e8024982ee48cc79eedc7920779'
  is: '11000000000000000'
  says: the clone holds 0.011 ETH
  for:
  - evidence-2
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc2acf14, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified 45-byte EIP-1167 clone 0xcc2acf14 of implementation 0xa3c3ab8d (7,682 bytes). Slot 0x9e
    holds signer 0x264da743 (also owner() from slot 0x33; EOA, nonce 10, no code). The initializer writes slot 0x9e
    and initialize() reverts as already used. Selector 0x6222cb6c dispatches to a handler that calls ecrecover at
    0x1275 and compares the recovered address with slot 0x9e at 0x12a7; Invalid signature string present; no setSigner,
    upgradeTo or ERC-1271 selector exists. The clone holds 0.011 ETH (0) of sale proceeds; withdrawOwnerFunds 0x7d9b97e0
    is present, so whose is operator. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: buyers submit
    the signature, the signer is fixed in code after initialization, and buyers cannot make it vouch. Impact liveness:
    purchases revert. Refuter r-cc2acf14 agreed with no objection; no correction. Draft written by the reader session
    (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm clone impl 0xa3c3ab8d, signer slot 0x9e, purchase ecrecover compare, 0.011 ETH operator proceeds, no setter/ERC-1271; PQ-17 third-party fits."
  claims: "1bd759ed10a0ba0fcad4fb9226ba293293e81628fff82dac6435cfcbc7595415"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the purchase compares the recovered address with slot 0x9e, written only by an initializer that has run; no setter or upgrade; the clone's balance is as stated."
  claims: "ab632ee55d4b0d1f090ebc7936938679bfea738e530378892a8c2d9255ff94f6"
related: []
---

## What happens

This clone's purchase 0x6222cb6c compares the ecrecover result with signer 0x264da743, stored at slot 0x9e during initialization. If that signer takes real code, recovery returns nothing and purchases revert; buyers submit the signature and cannot make the signer vouch.

## Evidence

- [The clone](https://etherscan.io/address/0xcc2acf141aa84e8024982ee48cc79eedc7920779#code) delegates to implementation 0xa3c3ab8d, whose 0x6222cb6c handler calls ecrecover and compares the result with slot 0x9e; no setter or ERC-1271 path exists.
- [The proxy](https://etherscan.io/address/0xcc2acf141aa84e8024982ee48cc79eedc7920779#code) holds 0.011 ETH of sale proceeds; signer 0x264da743 is an EOA with no code, and the initializer is already used.

## Reviewer notes

### Mechanism

The 45-byte code at this address is an EIP-1167 clone that delegatecalls implementation 0xa3c3ab8d (7,682 bytes). Slot 0x9e holds the signer 0x264da743; owner() reads slot 0x33 and returns the same address. The initializer writes slot 0x9e and is already used (initialize() reverts). Selector 0x6222cb6c dispatches to a handler that calls ecrecover at 0x1275 and compares the recovered address with the slot 0x9e signer at 0x12a7; the Invalid signature string is present. No setSigner, upgradeTo or ERC-1271 selector exists. The clone holds 0.011 ETH of sale proceeds, withdrawable by the owner via withdrawOwnerFunds 0x7d9b97e0; owner and signer are an EOA with nonce 10 and no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and purchase calls ecrecover directly.
- Ruled out: A signer setter or upgrade: slot 0x9e is written only by the already-used initializer; no setSigner or upgradeTo selector exists.
- Ruled out: A reopened initializer: initialize() reverts at the clone at the block.
- Ruled out: Locked funds: the clone holds the operator's sale proceeds and the owner can withdraw them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
