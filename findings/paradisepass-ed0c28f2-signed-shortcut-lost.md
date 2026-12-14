---
id: paradisepass-ed0c28f2-signed-shortcut-lost
format: 2
title: Pass holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder still transfers and approves by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  name: ParadisePass
  code: verified
  code_url: https://etherscan.io/address/0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe17f1ec3916df923be2882f22fa4e6e85265d4f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve passes by direct call, not by relayed
  signature.
evidence_level: source
checks:
- id: entry
  source: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to verify for the named user
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify compares the user with the address ecrecover returns, and nothing else
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call is made to the contract itself with the user's address appended
  for:
  - what
- id: relay-sender
  source: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  file: contracts/ERC1155Tradable.sol
  lines:
  - 237
  - 244
  has: return ContextMixin.msgSender();
  says: the token reads the appended user as the sender of a relayed call
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  file: openzeppelin-solidity/contracts/token/ERC1155/ERC1155.sol
  line: 134
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: a transfer goes through when the sender, direct or relayed, is the holder or approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  file: openzeppelin-solidity/contracts/token/ERC1155/ERC1155.sol
  line: 107
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the approval for the sender, direct or relayed
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  fn: paused()
  absent: true
  says: the contract has no pause flag
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: pass-held
  call: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  - '1'
  is: '0'
  says: the contract holds none of its own pass id 1
  for:
  - notes
- id: sale-off
  call: '0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419'
  fn: saleIsActive()(bool)
  is: 'false'
  says: the public sale is off at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed0c28f2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ParadisePass ERC-1155: executeMetaTransaction checks only ECDSA, no ERC-1271 and no pause; a holder
    whose account takes real code loses relayed transfers and approvals and keeps direct safeTransferFrom and setApprovalForAll.
    INFORMATIONAL PQ-19; live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover to return the user (NativeMetaTransaction.sol 46-49, 96-104), with no 1271 or pause; ERC1155 lines 107, 134 take the same act directly"
  claims: "53aadd64370c15f4fe6f7dca2aa0b3570ebc5b7ea79a58051f1f8fb2632261c1"
related: []
---

## What happens

This mint pass lets a relayer transfer or approve passes for a holder who signed with ECDSA; no flag or window stops that path, so it is live. A holder whose account takes real code loses it (an EIP-7702 delegation keeps working); the holder's direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419#code) runs a call only when ecrecover returns the named user, with no ERC-1271 fallback.
- [The token](https://etherscan.io/address/0xed0c28f292fd70f44b3f06ed0cfd8fda1fad3419#code) treats the relayed user as the sender, so the holder's own safeTransferFrom or setApprovalForAll does the same act.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) requires verify(): the signer must be nonzero and equal ecrecover of the EIP-712 hash of (nonce, user, call data) (lines 96-104). It then bumps the user's nonce and calls the contract itself with the user's address appended (61-63). ContextMixin.msgSender (line 11) reads that address when the caller is the contract, and ERC1155Tradable._msgSender returns it (237-244), so OpenZeppelin's safeTransferFrom, safeBatchTransferFrom and setApprovalForAll act for the signer (ERC1155.sol 104-108, 134). The same functions take a direct call from the holder. No flag, window or pause guards executeMetaTransaction; the only guards are the signature and the per-user nonce. The owner's onlyOwner functions also read _msgSender, so the owner can act by meta-transaction too, and directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b, and verify (lines 96-104) has only ecrecover.
- Ruled out: a fixed gas amount: Solidity 0.8 ecrecover forwards all gas; the dossier lists no replays for this code.
- Ruled out: a rated issue: no signature is held by another party and checked later; a holder with real code keeps direct transfers, so nothing is locked.
- Ruled out: holdings: ETH balance is 0 at the block and the contract holds none of its own pass id 1; Etherscan token lists show no tokens received. The card makes no holdings claim.
- Ruled out: mint by meta-transaction: mint uses msg.sender, which is the contract itself on the relayed path, so the relayed path does not mint for a user; the public sale is off (saleIsActive false) and is not the signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
