---
id: cryptochronicle-ff19f2b9-signed-shortcut-lost
format: 2
title: CryptoChronicle holders whose accounts take real code lose relayed calls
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
  address: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  name: CryptoChronicle
  code: verified
  code_url: https://etherscan.io/address/0xff19f2b90c122cc955155c4c26b78b81aa1b2e32#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8828174cfac373ece9c296f712201d2baca347dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that the relayed call stops once their account takes real code; approve and transferFrom by
  direct call keep working.
evidence_level: source
checks:
- id: exec-fn
  selector: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the executeMetaTransaction function
  for:
  - justification
  - what
- id: verify-call
  source: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires verify to accept the user's signature
  for:
  - evidence-1
  - what
- id: exec-relay
  source: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after verifying it calls itself with the function signature and the user's address appended
  for:
  - notes
- id: ecrecover
  source: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 95
  - 105
  has: signer == ecrecover(
  says: verify compares the recovered ECDSA signer with the user address
  for:
  - evidence-1
  - justification
  - what
- id: domain
  call: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  fn: getDomainSeperator()(bytes32)
  is: '0xaf914052d91547b571f0d07b0ef2631a86e5a43e6fc1d2b9b2bb6ae8e0eb2c8c'
  says: the EIP-712 domain separator is set for this contract
  for:
  - what
- id: msgsender
  source: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: msgSender returns the caller on a direct call and reads an appended address only on a self-call
  for:
  - action
  - evidence-2
  - what
- id: tradable-msgsender
  source: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  file: contracts/ERC721Tradable.sol
  lines:
  - 91
  - 98
  has: return ContextMixin.msgSender();
  says: the token functions resolve their caller through ContextMixin.msgSender
  for:
  - evidence-2
- id: approve-fn
  selector: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
- id: transfer-fn
  selector: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  fn: transferFrom(address,address,uint256)
  says: the code has a direct transferFrom function
  for:
  - action
- id: approve-body
  source: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 111
  - 121
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the caller act as owner or approved operator without a signature
  for:
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 152
  - 161
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves the token for the owner or an approved caller without a signature
  for:
  - action
- id: supply
  call: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  fn: totalSupply()(uint256)
  is: 19
  says: 'totalSupply() is 19: the collection is in use at this address'
  for:
  - what
- id: name
  call: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  fn: name()(string)
  is: Crypto Chronicles
  says: the collection's name is Crypto Chronicles
  for:
  - what
- id: symbol
  call: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  fn: symbol()(string)
  is: CCC
  says: the token symbol is CCC
  for:
  - what
- id: no-1271
  bytecode: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff19f2b90c122cc955155c4c26b78b81aa1b2e32'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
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
- who: r-0xff19f2b9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoChronicle, an ERC721 with 19 tokens minted: holders act through an EIP-712 relayed call
    that ecrecovers the signature and requires it to equal the named user (no ERC-1271 selector in the bytecode,
    final or legacy), so a holder whose account takes real code loses that relayed call while direct approve and
    transferFrom keep working (the ERC721 owner clause short-circuits); an EIP-7702 delegation still recovers. PQ-19
    (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice. Live: totalSupply 19 with name,
    symbol and domain separator all readable at the block; the card does not claim the sale works through the relay
    (buy needs payment with the call and the relay''s inner call forwards none) and whether per-artwork minting
    is still open is unestablished; no dossier replay exists, so no sender-gas-limit claim is made. The contract
    holds nothing, so whose is null, and no project or label could be backed by a check. Author and refuter agree;
    no correction was needed.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the only signature path is ecrecover-based verify (NativeMetaTransaction.sol:89-105) with no ERC-1271, and direct approve/transferFrom (ERC721.sol:111-161) still work."
  claims: "54bf1243d3cd6e102f98b9ee1217fc148e8f89912fddeebda37cbd99d02d1dd1"
related: []
---

## What happens

Crypto Chronicles is an NFT collection with 19 tokens minted. A holder can act through a signed meta-transaction that a relayer submits, or call the token functions directly. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xff19f2b90c122cc955155c4c26b78b81aa1b2e32#code) recovers the signer with ecrecover and requires it to equal the user; it never asks the account.
- [approve](https://etherscan.io/address/0xff19f2b90c122cc955155c4c26b78b81aa1b2e32#code) and transferFrom act for the direct caller; the contract reads an appended user address only when it calls itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (contracts/common/meta-transactions/NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from nonces[userAddress], userAddress and functionSignature, and requires verify(userAddress, metaTx, sigR, sigS, sigV) (lines 46-49). verify (lines 89-105) requires userAddress != address(0) and compares it with ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS). On a match it increments the nonce and calls address(this) with functionSignature followed by userAddress (lines 60-64). ContextMixin.msgSender (contracts/common/meta-transactions/ContentMixin.sol, lines 11-23), reached through ERC721Tradable._msgSender (contracts/ERC721Tradable.sol, lines 91-98), returns msg.sender for any caller other than the contract itself and reads the appended address only on that self-call, so direct calls to approve, setApprovalForAll and transferFrom (openzeppelin-solidity/contracts/token/ERC721/ERC721.sol, lines 111-161) act for the caller. The collection's own buy and adminCreateFirstNFT read raw msg.sender, and buy needs payment with the call, which the relay's inner call (lines 61-63) sends none of, so the relay carries token approvals and transfers. Under EIP-8151 ecrecover returns no address for an account with real code, so verify fails and the relayed call reverts with "Signer and signature do not match", while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with code: the only signature check is verify (NativeMetaTransaction.sol, lines 89-105), which compares the ecrecover result with the named user; neither isValidSignature selector is in the bytecode.
- Ruled out: another signed path: the verified source has ecrecover only at NativeMetaTransaction.sol line 99; there is no permit, delegateBySig or order signature.
- Ruled out: an unused or retired address: 19 tokens are minted here (totalSupply()), so holders exist at the block, and the address runs its own code (not a proxy, no upgrade function).
- Ruled out: a fixed gas amount on the recovery: executeMetaTransaction calls the precompile through the compiler's ecrecover, which forwards the caller's remaining gas; no constant gas amount stands beside it (NativeMetaTransaction.sol, lines 97-104).
- Ruled out: a sale through the relay: buy (CryptoChronicle.sol, lines 51-64) pays the owner from the call's payment, and the relay's inner call sends no value, so the card does not claim the sale works through it.
- Ruled out: a replay or a transaction: the dossier lists none, and the finding rests on the verified source and state reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
