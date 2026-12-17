---
id: mblkvesting-7fb43960-rotate-signer-before-migrating
format: 2
title: MBLK deposits and collections stop if their signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an approved signer's account takes real code; the owner can approve a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  name: MBLKVesting
  code: verified
  code_url: https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code
  copies: 2
  family: 13f51f98ce3f988cc3b5f6f686455c07
  upgradeable: 'no'
  admin: '0xa51ceda3b9c151c8f74286b48a6769436b5452a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve a new signer with updateSignerStatus before moving an approved signer's account to real code.
evidence_level: source
checks:
- id: dep
  source: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  file: MBLKVesting.sol
  lines:
  - 1647
  - 1648
  has: require(authorizedSigners[msgSigner], "Invalid Signer");
  says: DepositFunds requires the recovered signer to be approved
  for:
  - evidence-1
  - what
- id: col
  source: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  file: MBLKVesting.sol
  lines:
  - 1664
  - 1670
  has: MBLK.transfer(msg.sender, amount_);
  says: CollectFunds sends MBLK to the caller after requiring an approved recovered signer
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  file: MBLKVesting.sol
  line: 713
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  file: MBLKVesting.sol
  lines:
  - 1632
  - 1633
  has: function updateSignerStatus(address signer, bool status) external onlyOwner {
  says: the owner approves or removes signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admintransfer
  source: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  file: MBLKVesting.sol
  lines:
  - 1674
  - 1676
  has: function AdminTransfer(address to, uint256 amount_) external onlyAdmin
  says: the owner or an admin moves MBLK out without a signature
  for:
  - evidence-3
  - what
- id: owner
  call: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  fn: owner()(address)
  is: '0xa51ceda3b9c151c8f74286b48a6769436b5452a0'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xa51ceda3b9c151c8f74286b48a6769436b5452a0'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-3
- id: token
  call: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  fn: MBLK()(address)
  is: '0xf47245e9a3ba3dca8b004e34afc1290b1d435a52'
  says: the token it moves is MBLK
  for:
  - evidence-3
- id: bal
  call: '0xf47245e9a3ba3dca8b004e34afc1290b1d435a52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fb439601528b63aa85bc559d410cbffd63796de'
  is: '1156450715950000000100640'
  says: the contract holds 1,156,450.7 MBLK (18 decimals)
  for:
  - evidence-3
- id: upd1
  tx: '0x38c58ad531297a5c38795b120f94a9b66403bc89cc4fbbacfddd379da3c192ec'
  to: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  ok: true
  says: the owner's updateSignerStatus(0x8c2fb6f7..., true) at block 18,641,661
  for:
  - notes
- id: upd2
  tx: '0x062a0db221ba4596ec2060858810c46f7e9ed3301f33be662bfa2340ddd3eda5'
  to: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  ok: true
  says: the owner's updateSignerStatus(0xf474deb4..., true) at block 20,261,768
  for:
  - notes
- id: signer1
  call: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  fn: isSigner(address)(bool)
  args:
  - '0x8c2fb6f7c08df994e2313e07fb13b245fb6b0f79'
  is: true
  says: 0x8c2fb6f7... is an approved signer at the block
  for:
  - what
- id: signer2
  call: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  fn: isSigner(address)(bool)
  args:
  - '0xf474deb4e04922a3ec72aac28e67cab6e10f42c7'
  is: true
  says: 0xf474deb4... is an approved signer at the block
  for:
  - what
- id: signer1code
  code: '0x8c2fb6f7c08df994e2313e07fb13b245fb6b0f79'
  is: empty
  says: signer 0x8c2fb6f7... has no code
  for:
  - what
- id: signer2code
  code: '0xf474deb4e04922a3ec72aac28e67cab6e10f42c7'
  is: empty
  says: signer 0xf474deb4... has no code
  for:
  - what
- id: collect
  tx: '0xe3f349a264afcc2e266670bf103144a9b1ecf1cf467eed49556b095033cd6c1c'
  to: '0x7fb439601528b63aa85bc559d410cbffd63796de'
  ok: true
  says: a signed CollectFunds succeeded at block 21,269,215 (November 2024)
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
- who: r-7fb43960, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: MBLKVesting deposits and collections need a signature that plain ecrecover
    recovers to an owner-approved signer (no ERC-1271). Reader correction: the author''s open question on the signers
    is answered from the owner''s two updateSignerStatus transactions; isSigner is true for 0x8c2fb6f7 and 0xf474deb4,
    both without code; a signed CollectFunds succeeded at block 21,269,215. Refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DepositFunds/CollectFunds require an owner-set signer via plain ecrecover (MBLKVesting.sol:1647-1665, 713); owner EOA can rotate via updateSignerStatus; not paused, both signers live"
  claims: "d5074433016bf01d34f184997553726e1a55ee0d71363ab56f560b852caf7c01"
related: []
---

## What happens

Users deposit and collect MBLK with a signature from an owner-approved signer; two keys without code are approved. If a signer's account takes real code, its signatures stop counting; EIP-7702 delegation still works. The owner can approve a new signer; the owner and admins can also move the tokens.

## Evidence

- [DepositFunds and CollectFunds](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) accept a signature only if ECDSA recovers an approved signer.
- [updateSignerStatus](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) lets the owner, an account without code, approve or remove signers.
- The [contract](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) is not paused and holds 1,156,450 MBLK, which AdminTransfer can also move out.

## Reviewer notes

### Mechanism

DepositFunds (lines 1640-1655) and CollectFunds (lines 1657-1672) hash the caller, amount and order number, add the Ethereum signed-message prefix, recover the signer with OpenZeppelin ECDSAUpgradeable 4.9 (recover, line 1688; ecrecover at line 713) and require authorizedSigners[signer] (lines 1648 and 1665). DepositFunds then pulls MBLK from the caller; CollectFunds sends MBLK to the caller. authorizedSigners is set only by updateSignerStatus (lines 1632-1634, onlyOwner). The owner at the block is 0xa51ceda3b9c151c8f74286b48a6769436b5452a0, an account without code that has sent 15 transactions. AdminTransfer (lines 1674-1677, owner or admin) moves MBLK out without a signature. The contract is not a proxy; it was initialized at its own address (owner set). paused() is false at the block. The owner approved two signers with updateSignerStatus (transactions at blocks 18,641,661 and 20,261,768); isSigner returns true for both at the block, and neither has code. A signed CollectFunds succeeded at block 21,269,215.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the recovery is ECDSAUpgradeable.recover (lines 662-668, 698-718), plain ecrecover, with no isValidSignature call anywhere in the source.
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover call, which forwards all gas.
- Ruled out: an unused implementation: the contract has no DELEGATECALL, and owner() and MBLK() are set at its own address.
- Ruled out: the owner being the signer: isSigner(owner) is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
