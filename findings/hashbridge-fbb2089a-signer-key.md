---
id: hashbridge-fbb2089a-signer-key
format: 2
title: HashBridge releases sellers' offered tokens on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key releases sellers' tokens to unpaid orders; no upgrade, so a new contract is the fix.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xfbb2089a40488449ed2440740185bf1041eb50fb"
  name: "HashBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfbb2089a40488449ed2440740185bf1041eb50fb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x495d9979cc0b0d0e673284e63271e3794b46211a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy an exchange that checks post-quantum payment signatures and ask sellers to withdraw their offers.
evidence_level: source
checks:
- id: recover
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 166
  has: address[] memory signList = _recoverAddresses(hash, _sign);
  says: _verifySign recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 56
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - evidence-3
  - notes
- id: signer
  call: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  fn: signer()(address)
  is: '0xc534d992277418b2fbfe6183e8c4796ad2565bcc'
  says: The signer it keeps in storage is 0xc534d992277418b2fbfe6183e8c4796ad2565bcc at the block
  for:
  - what
  - notes
- id: match
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 167
  has: return signList[0] == signer;
  says: the first recovered address must be the stored signer
  for:
  - what
  - evidence-1
- id: release
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 144
  has: TransferHelper.safeTransfer(offers[offerId].token, orders[_orderId].withdrawAddress, amount);
  says: a signed order releases the offered tokens to the order's withdraw address
  for:
  - what
  - evidence-2
  - justification
- id: offer
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 68
  has: TransferHelper.safeTransferFrom(_token, msg.sender, address(this), _amount);
  says: sellers deposit the tokens they offer
  for:
  - whose
  - evidence-2
- id: noupgrade
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 8
  has: contract HashBridge is Ownable {
  says: the contract inherits no upgrade mechanism
  for:
  - action
  - evidence-3
  - justification
- id: sellerwithdraw
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 82
  has: TransferHelper.safeTransfer(offers[_offerId].token, msg.sender, offers[_offerId].amount - _amount);
  says: a seller takes back the unreserved part of an offer through updateOffer
  for:
  - action
- id: held-hash
  call: '0xeb1112ac78d537853150e2a07e8b765e29d3f019'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  is: 526048999999999980863488
  says: The bridge holds 526,049 HASH at the block
  for:
  - what
  - notes
- id: ownerfn
  source: '0xfbb2089a40488449ed2440740185bf1041eb50fb'
  file: HashBridge.sol
  line: 60
  has: function changeReservationTime(uint _reservationTime) public onlyOwner {
  says: changeReservationTime is the only other owner-gated function; neither moves tokens
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: withdrawTokens releases sellers' offered tokens once _verifySign ecrecovers against the stored signer (HashBridge.sol:166-167,144); no upgrade, signer set at block"
  claims: "81ad0734850251830969678705d31375344742d2a9b02b8fa2e0924d8ab99e8e"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawTokens (HashBridge.sol:133-148) pays offered tokens once ecrecover equals stored signer (166-167); only other outflow is updateOffer:82; no 1271, pause or upgrade; 526,049 HASH held."
  claims: "93056ecf6f54d7ac1547e1f68e1077887ca37afa9a5172733acd895ffe45e672"
related: []
---

## What happens

Sellers deposit tokens as offers; an order's tokens are released once the stored signer signs its payment with ECDSA. A forged signer key signs payments never made and takes sellers' tokens. It holds 526,049 HASH at the block.

## Evidence

- [_verifySign](https://etherscan.io/address/0xfbb2089a40488449ed2440740185bf1041eb50fb#code) recovers the signature with ecrecover and requires the stored signer.
- [withdrawTokens](https://etherscan.io/address/0xfbb2089a40488449ed2440740185bf1041eb50fb#code) then releases the offered tokens to the order's withdraw address; sellers deposited them.
- The [contract](https://etherscan.io/address/0xfbb2089a40488449ed2440740185bf1041eb50fb#code) has no upgrade; changeSigner installs only another ECDSA key.

## Reviewer notes

### Mechanism

addOffer (HashBridge.sol 64-72) takes a seller's tokens in. addOrder (105) lets anyone reserve an amount of an offer to a withdraw address. withdrawTokens (133-148, any caller) hashes order id, pay amount, pay token and pay address, recovers the signature with ecrecover (_recoverAddresses, 174-184) and requires the first address to be signer (167), then sends the offered tokens to the order's withdrawAddress. Exits: besides that signed path, a seller takes back the unreserved part of their own offer (updateOffer, 74-82). The only onlyOwner functions are changeSigner (56) and changeReservationTime (60); none moves tokens, and nothing else sends tokens out. It holds 526,049 HASH at the block. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is a new contract sellers move to.

### Checks

- eth_getCode at block 26,600,000: 14,578 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x495d9979cc0b0d0e673284e63271e3794b46211a
- Sourcify/Blockscout for 0xfbb2089a40488449ed2440740185bf1041eb50fb: verified, name HashBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0; HASH (unpriced) balance read separately: 526,049
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): payment wording corrected (payOrder pays in this contract); MEDIUM kept, confirmed.
