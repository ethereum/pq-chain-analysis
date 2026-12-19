---
id: yokaimasksethereum-ff4245b8-signed-shortcut-lost
format: 2
title: Yokai Masks holders with real code lose signed relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the relay; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  name: YokaiMasksEthereum
  code: verified
  code_url: https://etherscan.io/address/0xff4245b8fd43f75476608a94768ebb29bb678c2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bf939215e8722c7cb5b3adb4dfff8c8f0a59ebd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that move to real code to transfer and approve by direct calls; the signed relay stops for
  them.
evidence_level: source
checks:
- id: recover
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify compares the user named in the call with the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: relay-check
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires that signature check
  for:
  - evidence-1
- id: no-pause
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 39
  has: ) public payable returns (bytes memory) {
  says: 'executeMetaTransaction carries no modifier: no pause or flag gates the relay'
  for:
  - what
- id: relay-call
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the contract itself with the signer's address appended
  for:
  - what
- id: relay-sender
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: inside the relay the sender is read from the appended address
  for:
  - action
  - what
- id: direct
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: outside the relay the sender is the caller itself, so a direct call does the same act
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender-override
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/YokaiMasksEthereum.sol
  line: 112
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender is the relay-aware sender
  for:
  - evidence-2
- id: transfer-sender
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom authorizes by _msgSender, so it works by relay or by direct call
  for:
  - evidence-2
  - what
- id: code
  code: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  is: contract
  bytes: 10963
  says: the contract is deployed at the block
  for:
  - evidence-1
- id: no1271
  bytecode: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  has: 2c4d74fc
  absent: true
  says: nor its one-bit-shifted form
  for:
  - evidence-1
  - what
- id: relay-selector
  selector: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay entry point is in the deployed code
  for:
  - what
- id: domain
  call: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x7b2c57407d6e098eb6476e4d57827c40c0e1c9b2748bc49915307352a131b472'
  says: the relay's signing domain is set for this address and chain, so signatures verify
  for:
  - what
- id: supply
  call: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  fn: totalSupply()(uint256)
  args: []
  is: 730
  says: 730 masks exist that holders can move by relay or directly
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff4245b8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Yokai Masks holders with real code lose
    signed relayed transfers. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:96-104) needs ecrecover to equal userAddress, no 1271; _msgSender (YokaiMasksEthereum.sol:112) falls back to msg.sender, so direct calls remain"
  claims: "9cff2d6941bda070c773ee0e2f0a9fa91b6ee33a423cde75ed9aab2d7dbcde20"
related: []
---

## What happens

This NFT lets holders approve or move masks by a relayed ECDSA signature or a direct call; the relay is live, with no pause. A holder whose account takes real code loses the signed path; direct calls and EIP-7702 delegations keep working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xff4245b8fd43f75476608a94768ebb29bb678c2c#code) acts as the named user only if ecrecover returns that user; it never asks ERC-1271.
- [_msgSender](https://etherscan.io/address/0xff4245b8fd43f75476608a94768ebb29bb678c2c#code) is the caller itself outside the relay, so transfers and approvals stay open by direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the typed hash with the user's nonce, requires verify (89-105): userAddress nonzero and equal to ecrecover of the hash. It then bumps the nonce and calls the contract itself with the user's address appended. _msgSender is overridden (YokaiMasksEthereum.sol 106-113) to ContextMixin.msgSender, which returns the appended address when the caller is the contract itself and msg.sender otherwise. ERC-721 transfers and approvals check _msgSender, so each signed act has a direct twin. No pause, flag, window or cap guards the relay; the domain separator is set once in the constructor. At the block the separator is set and 730 masks exist, so the relay is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with real code: no isValidSignature in the source, and neither 1626ba7e nor its shifted form 2c4d74fc in the code.
- Ruled out: An implementation used only behind proxies: the constructor sets the domain separator here, and the dossier lists no proxy or copy.
- Ruled out: PQ-17/PQ-16: the recovered address is compared with the user named in the call, and that user can do the same act directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
