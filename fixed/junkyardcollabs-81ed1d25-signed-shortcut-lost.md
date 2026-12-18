---
id: junkyardcollabs-81ed1d25-signed-shortcut-lost
format: 2
title: JunkyardCollabs holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed meta-transactions stop for holders whose accounts take real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  name: JunkyardCollabs
  code: verified
  code_url: https://etherscan.io/address/0x81ed1d25e5085e1293e28a4683e37bb36a334d61#code
  copies: 1
  upgradeable: 'no'
  admin: '0x564aed71080d74b4550bad82dc0baa12737dcb64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and transfer by direct calls once their accounts take real code; relayed meta-transactions
  stop for them.
evidence_level: source
checks:
- id: mt-verify
  source: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: mt-call
  source: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mt-selector
  selector: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay function is in the runtime code
  for:
  - what
- id: sender
  source: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: the acting user is the appended address on a self-call, else the caller
  for:
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom moves a token when the caller owns it or is approved, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval
  source: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll approves for the caller, with no signature
  for:
  - action
  - evidence-2
  - what
- id: mint-sender
  source: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  file: contracts/JunkyardCollabs.sol
  line: 36
  has: require(allowance[msg.sender] >= amount, "You are not allowed to mint right now");
  says: mint spends the allowance of msg.sender, not of the relayed user
  for:
  - notes
- id: no-1271
  bytecode: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: supply
  call: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  fn: totalSupply()(uint256)
  is: '9'
  says: 9 tokens exist, held by their owners
  for:
  - what
- id: self-allowance
  call: '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  fn: allowance(address)(uint256)
  args:
  - '0x81ed1d25e5085e1293e28a4683e37bb36a334d61'
  is: '0'
  says: the contract's own address has no mint allowance, so a relayed mint cannot pass
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-81ed1d25, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): JunkyardCollabs relays a holder''s call
    only when ecrecover returns that holder; direct transfers and approvals stay open. Live: the relay has no pause,
    window or cap, with 9 tokens minted. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover == userAddress (NativeMetaTransaction.sol 89-105), no 1271; transferFrom/setApprovalForAll take _msgSender directly (ERC721.sol 138, 158); no guard on the relay"
  claims: "723f479e8a9ee92025eb6d5ffd3799f05d60066b8b1b1863cc0863924283165c"
related: []
---

## What happens

JunkyardCollabs is an NFT collection that runs a relayed call for a user when that user signs it with ECDSA. A user whose account takes real code can no longer use that relay; transfers and approvals by direct call still work, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x81ed1d25e5085e1293e28a4683e37bb36a334d61#code) runs a call as the user only if ecrecover returns that user; there is no ERC-1271 path.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x81ed1d25e5085e1293e28a4683e37bb36a334d61#code) take the caller as the holder and need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce and requires verify(): a non-zero userAddress equal to ecrecover of the EIP-712 hash (lines 89-105). It then raises the nonce and calls address(this) with the user's address appended. msgSender() in ContentMixin (lines 11-22) reads that appended address when the caller is the contract itself, so approve, setApprovalForAll, transferFrom and safeTransferFrom act for the signer. Nothing else gates the relay: no pause, window or cap on lines 33-67. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so verify fails; the same functions called directly take msg.sender as the holder (ERC721.sol lines 138, 158). The relay is live at the block for every holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (NativeMetaTransaction.sol lines 99-104).
- Ruled out: a relayed mint for the signer: mint checks allowance of msg.sender (JunkyardCollabs.sol line 36), which on a relayed call is the contract itself, whose allowance is 0; minting stays a direct call by whitelisted accounts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
