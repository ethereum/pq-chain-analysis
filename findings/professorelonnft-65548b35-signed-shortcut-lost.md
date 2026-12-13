---
id: professorelonnft-65548b35-signed-shortcut-lost
format: 2
title: 'ProfessorElonNFT, no token minted: real-code accounts lose relayed calls'
status: candidate
severity: INFORMATIONAL
justification: Only an account that moves to real code loses the signed way; its direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  name: ProfessorElonNFT
  code: verified
  code_url: https://etherscan.io/address/0x65548b356cfe8644d75ad021c0f2daf629d9d5c6#code
  copies: 2
  family: 62e62bdf0025bfc001cff3e1bfdd046c
  upgradeable: 'no'
  admin: '0x28e8013a574ad83db368b7ff5382bea0c54c96c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders, once tokens exist, that relayed signed calls stop when their account takes real code; direct
  calls keep working.
evidence_level: source
checks:
- id: name
  source: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  file: contracts/ProfessorElonNFT.sol
  line: 26
  has: ERC721Tradable("Professor Elon Rocket Factory", "PERF", _proxyRegistryAddress)
  says: the collection is named Professor Elon Rocket Factory (PERF) in its constructor
  for:
  - what
- id: exec
  source: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match"
  says: executeMetaTransaction requires the signature to verify for the named user
  for:
  - evidence-1
  - what
- id: verify
  source: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER"); return signer == ecrecover('
  says: verify accepts only when ecrecover returns the named user; it has no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) );
  says: the signed call runs on this contract with the user's address appended
  for:
  - evidence-1
  - what
- id: direct
  source: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: '} else { sender = payable(msg.sender); }'
  says: a call from anyone other than the contract itself acts for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  file: contracts/ERC721Tradable.sol
  lines:
  - 93
  - 100
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender is ContextMixin.msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: a transfer is allowed to the token's holder or its approved operator, as _msgSender
  for:
  - evidence-2
  - what
- id: reserve
  source: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  file: contracts/ProfessorElonNFT.sol
  lines:
  - 94
  - 99
  has: function reserve(address to, uint256 numberOfTokens) public onlyOwner { uint i; for (i = 0; i < numberOfTokens;
    i++) { mintTo(to); } }
  says: the owner can mint any number of tokens with reserve, behind no guard but onlyOwner
  for:
  - action
  - what
- id: supply
  call: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at this address
  for:
  - what
- id: owner
  call: '0x65548b356cfe8644d75ad021c0f2daf629d9d5c6'
  fn: owner()(address)
  is: '0x28e8013a574ad83db368b7ff5382bea0c54c96c9'
  says: the contract's owner, who can call reserve
  for:
  - what
- id: owner-code
  code: '0x28e8013a574ad83db368b7ff5382bea0c54c96c9'
  is: empty
  says: the owner is an account without code, so it can sign and call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65548b35, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProfessorElonNFT: signed relayed calls are accepted only when ecrecover returns the user, beside
    direct calls; no token is minted at the block, and the owner, an account without code, can mint. Re-rated from
    LOW to INFORMATIONAL (PQ-19), a migration notice. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify accepts only ecrecover == user (verify); direct calls act for msg.sender (direct, override); no token yet, code-less owner can reserve (supply, owner-code, reserve)"
  claims: "8458bd9249ae4e13f7a5468adfdf347e3e620f0cda7921daaf821a5eed7b6fb0"
related: []
---

## What happens

This NFT collection lets an account act by an ECDSA-signed relayed request or by a direct call. No token is minted yet; its owner, an account without code, can mint at any time. An account that takes real code loses the signed way and keeps the direct call; an EIP-7702 delegation keeps signing.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x65548b356cfe8644d75ad021c0f2daf629d9d5c6#code) acts for the named user only if ecrecover returns that user.
- [msgSender](https://etherscan.io/address/0x65548b356cfe8644d75ad021c0f2daf629d9d5c6#code) is the caller itself on a direct call, so transfers and approvals need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed hash of (nonce, userAddress, functionSignature), and verify (lines 89-105) requires userAddress to be non-zero and equal to ecrecover of that hash. It then raises the user's nonce and calls this contract with functionSignature followed by userAddress. _msgSender (ERC721Tradable.sol, lines 93-100) returns ContextMixin.msgSender, which reads the appended address when the caller is the contract itself and is msg.sender otherwise (ContentMixin.sol, lines 11-23). Every act keyed on _msgSender (transfers, approve, setApprovalForAll, and the owner's onlyOwner functions) is open both ways. The signed path has no pause of its own. State at the block: totalSupply is 0, so no holder has a token here; the owner, an account with no code, can mint with reserve (lines 94-99, onlyOwner and no other guard), so the collection is dormant, not closed. Under EIP-8151 ecrecover returns nothing for an account with real code, so its relayed calls are refused; a delegated account still recovers. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: verify compares only with ecrecover, and no file of the verified source calls isValidSignature.
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover, which forwards all remaining gas, and the scan found no fixed gas amount and no replay.
- Ruled out: a path closed for good: the owner can mint with reserve, which checks neither the sale flag nor the supply; the sale flag was not read, as the card does not need it.
- Ruled out: implementation code: the address is no proxy, and its constructor sets the EIP-712 domain at this address.

### Questions

- Whose money is at stake? No token is minted at the block (totalSupply 0), so no holder has anything here yet.
- Is this a retired or test deployment beside the other address of its code family? The gateway counts no call in the 90 days; the study's row says 10 transactions, the last on 2026-10-11.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
