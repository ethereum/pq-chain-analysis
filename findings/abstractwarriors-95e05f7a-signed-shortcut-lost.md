---
id: abstractwarriors-95e05f7a-signed-shortcut-lost
format: 2
title: AbstractWarriors holders whose accounts take real code lose relayed calls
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
  address: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  name: AbstractWarriors
  code: verified
  code_url: https://etherscan.io/address/0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdbacda3e1089c4c4f1acdbd88c0e869fb93b5898'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: exec-fn
  selector: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the executeMetaTransaction function
  for:
  - evidence-1
  - justification
  - what
- id: verify-call
  source: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  file: contracts/NativeMetaTransaction.sol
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
  source: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  file: contracts/NativeMetaTransaction.sol
  lines:
  - 60
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after verifying it calls itself with the function signature and the user's address appended
  for:
  - what
- id: ecrecover
  source: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  file: contracts/NativeMetaTransaction.sol
  lines:
  - 95
  - 105
  has: signer == ecrecover(
  says: verify compares the recovered ECDSA signer with the user address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: domain
  call: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  fn: getDomainSeperator()(bytes32)
  is: '0x15d00590f1d40b3e4456258910670c769341a64a947d14d4688759670d3ecc6c'
  says: the EIP-712 domain separator is set for this contract
  for:
  - what
- id: msgsender
  source: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  file: contracts/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: msgSender returns the caller on a direct call and reads an appended address only on a self-call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tradable-msgsender
  source: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  file: contracts/ERC721Tradable.sol
  lines:
  - 76
  - 83
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender resolves the caller through ContextMixin
  for:
  - evidence-2
  - what
- id: approve-fn
  selector: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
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
- id: supply
  call: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  fn: totalSupply()(uint256)
  is: 333
  says: 'totalSupply() is 333: the collection is in use at this address'
  for:
  - what
- id: total-count
  call: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  fn: totalCount()(uint256)
  is: 333
  says: the collection's total count cap is 333
  for:
  - what
- id: name
  call: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  fn: name()(string)
  is: AbstractWarriors
  says: the contract's name is AbstractWarriors
  for:
  - what
- id: symbol
  call: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  fn: symbol()(string)
  is: ABWA
  says: the token symbol is ABWA
  for:
  - what
- id: no-1271
  bytecode: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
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
- who: r-95e05f7a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This NFT collection is in use at the block (333 of 333 minted) and is not a proxy. A holder acts
    by an EIP-712 relayed call through executeMetaTransaction, which recovers the signer with ecrecover and requires
    it to equal the user named in the call, with no ERC-1271 or code check in source or bytecode; a holder whose
    account takes real code loses the relayed call, while direct approve and transferFrom act for msg.sender. Migration
    notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). Minting is closed at the 333 cap and the card does
    not claim it works. The fix is a notice: call the collection directly once the account takes real code. Corrections
    to the author''s draft: none; the refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction verifies ecrecover == user (NativeMetaTransaction.sol 33-67), no ERC-1271 selector is in the code, approve and transferFrom act for msg.sender, and all 333 tokens are minted."
  claims: "2606b0f7074091c044115e54521af58dce5de0d69b67ddc65f339cc0454f582d"
related: []
---

## What happens

AbstractWarriors is an NFT collection with all 333 tokens minted. A holder can act through a signed meta-transaction that a relayer submits, or call the token functions directly. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d#code) recovers the signer with ecrecover and requires it to equal the user; it never asks the account.
- [approve](https://etherscan.io/address/0x95e05f7a337d7d4cfa8b8d33734d0738df050e6d#code) acts for the direct caller; the contract reads an appended user address only when it calls itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (contracts/NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from nonces[userAddress], userAddress and functionSignature, and requires verify(userAddress, metaTx, sigR, sigS, sigV) (lines 46-49). verify (lines 89-105) requires userAddress != address(0) and compares it with ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS). On a match it increments the nonce and calls address(this) with functionSignature followed by userAddress (lines 60-64). ContextMixin.msgSender (contracts/ContentMixin.sol, lines 11-23), reached through ERC721Tradable._msgSender (lines 76-83), returns msg.sender for any caller other than the contract itself and reads the appended address only on that self-call, so direct calls to approve, transferFrom and the other token functions act for the caller. The contract never calls the signer's account and has no ERC-1271 path; under EIP-8151 ecrecover returns no address for an account with real code, so verify fails and the relayed call reverts with "Signer and signature do not match", while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with code: the only signature check is verify (lines 89-105), which compares the ecrecover result directly; neither isValidSignature selector is in the bytecode.
- Ruled out: another signed function: the verified source has ecrecover only in NativeMetaTransaction.sol (line 99); there is no permit or delegateBySig.
- Ruled out: an unused implementation or retired copy: the address is not a proxy, totalSupply() and totalCount() are both 333, so the collection is fully minted at this address; the signed relay remains callable for token approvals and transfers.
- Ruled out: a live mint through the relay: mintAbstract and devMint require TotalSupply + _count <= totalCount and the cap is reached (333 of 333), so the sale is closed; the card does not claim minting works.
- Ruled out: a replay or a transaction: the dossier lists none, and the finding rests on the verified source and state reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
