---
id: hyperbalz-57bf5fa1-signed-shortcut-lost
format: 2
title: Hyperbalz holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed call, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  name: Hyperbalz
  code: verified
  code_url: https://etherscan.io/address/0x57bf5fa11e146d064530b7eb0e20a01028856da0#code
  copies: 2
  family: 5a5866fb567bfa81cee1a8c5b20349c5
  upgradeable: 'no'
  admin: '0xdc669d28f83efdb475b8fec65321fc30732f7e20'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call the collection directly instead of through a signed relayed call once an account takes real code.
evidence_level: source
checks:
- id: exec-fn
  selector: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the executeMetaTransaction function
  for:
  - what
- id: verify-call
  source: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify to accept the user's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-relay
  source: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after verifying it calls itself with the function data and the user's address appended
  for:
  - what
- id: ecrecover
  source: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: signer ==
  says: verify compares the user address with the ECDSA-recovered signer and nothing else
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msgsender
  source: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 6
  - 22
  has: sender = payable(msg.sender);
  says: msgSender returns the caller on a direct call and reads an appended address only on a self-call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: hb-msgsender
  source: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  file: contracts/Hyperbalz.sol
  lines:
  - 205
  - 212
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender resolves the caller through ContextMixin
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 112
  - 122
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the caller act as owner or approved operator without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 150
  - 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the owner or an approved caller move a token without a signature
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block, which stops purchase
  for:
  - what
- id: supply
  call: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  fn: totalSupply()(uint256)
  is: 2
  says: 2 tokens exist at the block
  for:
  - what
- id: owner
  call: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  fn: owner()(address)
  is: '0xdc669d28f83efdb475b8fec65321fc30732f7e20'
  says: the owner at the block
  for:
  - what
- id: owner-of-0
  call: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xdc669d28f83efdb475b8fec65321fc30732f7e20'
  says: token 0 is held by the owner
  for:
  - what
- id: owner-of-1
  call: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xdc669d28f83efdb475b8fec65321fc30732f7e20'
  says: token 1 is held by the owner
  for:
  - what
- id: owner-code
  code: '0xdc669d28f83efdb475b8fec65321fc30732f7e20'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xdc669d28f83efdb475b8fec65321fc30732f7e20'
  is: 23
  says: the owner has sent 23 transactions, a live key
  for:
  - what
- id: set-paused
  source: '0x57bf5fa11e146d064530b7eb0e20a01028856da0'
  file: contracts/Hyperbalz.sol
  lines:
  - 240
  - 242
  has: '_state ? _pause() : _unpause();'
  says: the owner can lift the pause
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-57bf5fa1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Hyperbalz executeMetaTransaction ECDSA-only (ecrecover == user, no ERC-1271); direct
    approve and transferFrom open; pause stops only purchase. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hyperbalz-57bf5fa1-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "4bcb21c09195e683762c3c430cf52b5ca8fd8abfd7a2df3255c1488782531343"
related: []
---

## What happens

Hyperbalz is an NFT collection with its sale paused and 2 tokens, both held by the owner. A holder can act by a signed meta-transaction a relayer submits, or call the token functions directly. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x57bf5fa11e146d064530b7eb0e20a01028856da0#code) recovers the signer with ecrecover and requires it to equal the user; it never asks the account.
- [approve and transferFrom](https://etherscan.io/address/0x57bf5fa11e146d064530b7eb0e20a01028856da0#code) act for the direct caller; the contract reads an appended user address only when it calls itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 33) builds a MetaTransaction from nonces[userAddress], userAddress and functionSignature and requires verify(...) (lines 46-49). verify (lines 89-105) requires userAddress != 0 and compares it with ecrecover of the EIP-712 hash. On a match it increments the nonce and calls address(this) with functionSignature followed by userAddress (lines 60-64). Hyperbalz._msgSender (Hyperbalz.sol, lines 205-212) returns ContextMixin.msgSender (ContentMixin.sol, lines 6-22), which reads the appended address only when the contract calls itself and otherwise returns msg.sender, so approve, setApprovalForAll and transferFrom (ERC721.sol) act for a direct caller, and onlyOwner (Ownable) accepts the owner either way. executeMetaTransaction has no whenNotPaused guard and ERC721 transfers are not paused; only purchase carries whenNotPaused. The contract is paused at the block (constructor _pause, setPaused by the owner), 2 tokens exist and the owner, an account without code with nonce 23, holds both. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails and the relayed call reverts; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: verify (lines 89-105) compares the ecrecover result directly, and neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a closed path: executeMetaTransaction has no pause guard and transfers are not paused; the pause only stops purchase, and the owner, an account without code with nonce 23, can lift it with setPaused.
- Ruled out: a rated issue: the code passes all gas to ecrecover (no constant gas), the dossier lists no replay, and nothing checks later a signature another party already holds.
- Ruled out: copies: the dossier lists none; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
