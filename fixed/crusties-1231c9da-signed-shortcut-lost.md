---
id: crusties-1231c9da-signed-shortcut-lost
format: 2
title: Crusties holders whose accounts take real code lose signed relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves its account to real code, and that holder can still transfer by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  name: Crusties
  code: verified
  code_url: https://etherscan.io/address/0x1231c9dab79dc31b192f218636457a71f85d5153#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct calls, not by signed meta-transactions.
evidence_level: source
checks:
- id: recover
  source: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: the meta-transaction's signer must equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signed function and the user's address appended
  for:
  - evidence-1
  - what
  - whose
- id: sender
  source: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself acts as the appended user; any other call acts as msg.sender
  for:
  - what
- id: transfer
  source: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  file: contracts/geneticchain/ERC721Sequential.sol
  line: 201
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token for its owner or an approved caller, by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approveall
  source: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  file: contracts/geneticchain/ERC721Sequential.sol
  line: 182
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the caller directly
  for:
  - action
  - what
- id: approvals-on
  call: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  fn: approvalsDisabled()(bool)
  is: false
  says: approvals are enabled at the block
  for:
  - notes
- id: locked
  call: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  fn: isLocked()(bool)
  is: true
  says: the contract is locked, so the signed mint paths are closed
  for:
  - notes
- id: not-locked-guard
  source: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  file: contracts/GeneticChain721.sol
  line: 164
  has: require(_state._locked == 0, "contract is locked");
  says: the notLocked guard of mint, secureMint and claim
  for:
  - notes
- id: lock-once
  source: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  file: contracts/GeneticChain721.sol
  line: 321
  has: _state.setLocked(1);
  says: lockContract sets the lock to 1; it is the only setter of the lock
  for:
  - notes
- id: no-1271
  bytecode: '0x1231c9dab79dc31b192f218636457a71f85d5153'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1231c9da, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Crusties: executeMetaTransaction relays only ECDSA-checked meta-transactions, no ERC-1271 path;
    holders transfer and approve directly. The signed mint paths trust fixed signers but are locked for good (isLocked
    true). A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed. Refuter
    agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b0c96f61839914a540ea0799df6154252d46d26996c46877306184263556d404"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires userAddress == ecrecover (NativeMetaTransaction 98-99) and relays through address(this), while transferFrom and setApprovalForAll take msg.sender directly; the mint signers are locked."
  claims: "b0c96f61839914a540ea0799df6154252d46d26996c46877306184263556d404"
related: []
---

## What happens

Crusties is an NFT collection that runs any of its functions for a holder who signs a meta-transaction, checked with ECDSA alone. A holder whose account takes real code loses that relayed path but still transfers and approves directly; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x1231c9dab79dc31b192f218636457a71f85d5153#code) recovers the signer with ecrecover and then calls the contract on that user's behalf.
- [transferFrom](https://etherscan.io/address/0x1231c9dab79dc31b192f218636457a71f85d5153#code) accepts the token's owner or an approved caller directly, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol) builds the EIP-712 hash of (nonce, userAddress, functionSignature), and verify requires userAddress == ecrecover(hash, v, r, s) (lines 98-99). It then calls address(this) with the user's address appended (lines 61-62); ContextMixin.msgSender reads that address when msg.sender is the contract itself (line 11), and _msgSender is used by transferFrom, safeTransferFrom, approve and setApprovalForAll (ERC721Sequential.sol lines 182, 201, 226). Under EIP-8151 a user whose account has real code recovers to nothing and the relayed call reverts; the same functions stay open by a direct call from the holder, where _msgSender is msg.sender. The code has no ERC-1271 path. Approvals are enabled at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the runtime code has no isValidSignature selector 0x1626ba7e, and verify compares with ecrecover only.
- Ruled out: the fixed mint signers (secureMint and claim compare with two constant addresses): both functions carry notLocked, and the contract is locked at the block (isLocked true); lockContract only sets the lock to 1 and no function clears it, so those paths are closed for good and nothing breaks there.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover in Solidity and the OpenZeppelin ECDSA library, which forward all gas.
- Ruled out: a rated issue that breaks with nobody migrating: no replay is listed for this code, and the relayed call checks the signature in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
