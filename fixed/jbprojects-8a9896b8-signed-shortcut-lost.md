---
id: jbprojects-8a9896b8-signed-shortcut-lost
format: 2
title: Project NFT holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  name: JBProjects
  code: verified
  code_url: https://etherscan.io/address/0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8c0deb14f9bb6660eedd29da658ec256a4a095b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders who plan to move their accounts to real code to delegate by a direct call instead of a signature.
evidence_level: source
checks:
- id: recover
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 112
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 111
  has: 'require(block.timestamp <= expiry, "Votes: signature expired");'
  says: the signed path's time guard is the expiry the signer chose
  for:
  - evidence-1
  - what
- id: nonce
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 118
  has: 'require(nonce == _useNonce(signer), "Votes: invalid nonce");'
  says: each signature uses the signer's next nonce
  for:
  - evidence-1
  - what
- id: sig-delegate
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 119
  has: _delegate(signer, delegatee);
  says: the signer's votes are delegated to the delegatee it signed
  for:
  - evidence-1
  - what
- id: delegate-direct
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 98
  has: _delegate(account, delegatee);
  says: delegate lets the caller delegate its own votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: units
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Votes.sol'
  line: 39
  has: return balanceOf(account);
  says: a holder's voting units are the number of NFTs it holds
  for:
  - what
- id: inherits
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: contracts/JBProjects.sol
  line: 27
  has: contract JBProjects is JBOperatable, ERC721Votes, Ownable, IJBProjects {
  says: the project NFT contract inherits the voting extension
  for:
  - what
- id: owner-fn
  source: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  file: contracts/JBProjects.sol
  line: 177
  has: function setTokenUriResolver(IJBTokenUriResolver _newResolver) external override onlyOwner {
  says: the contract's own owner-only function sets the URI resolver, not a delegation guard
  for:
  - notes
- id: code
  code: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  is: contract
  says: the contract has code at the block
  for:
  - what
- id: sel-sig
  selector: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes delegateBySig
  for:
  - what
- id: sel-direct
  selector: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  fn: delegate(address)
  says: the deployed code exposes delegate
  for:
  - action
  - evidence-2
  - what
- id: no1271
  bytecode: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  has: 1626ba7e
  absent: true
  says: the code never calls the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  has: 2c4d74fc
  absent: true
  says: nor the selector in the shifted form a compiler can emit
  for:
  - evidence-1
  - what
- id: count
  call: '0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1'
  fn: count()(uint256)
  is: 5
  says: 5 projects (each one NFT) had been created by the block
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
- who: r-8a9896b8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this projects token''s delegateBySig checks
    ECDSA only; delegate does the same directly. Live: only the signer''s expiry and nonce guard it, with 5 projects
    created. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers by ecrecover with no ERC-1271 (Votes.sol 111-119, ECDSA.sol 152, no 1626ba7e) and delegate (Votes.sol 95-98) does the same act directly; only guards are expiry and nonce"
  claims: "2aa0f0d815b51f42872ea206a854ca490b5557f259b29f3ae251852836767767"
related: []
---

## What happens

Its project NFTs count as votes; a holder delegates them by a direct call or by an ECDSA signature anyone can submit. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working. Both paths are open at the block; 5 projects exist.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1#code) recovers the signer with ECDSA, checks nonce and expiry, and moves the signer's votes; no ERC-1271.
- [delegate](https://etherscan.io/address/0x8a9896b8d61ca66a231e9cf224dd4d80643e3ca1#code) lets the holder move the same votes by a direct call.

## Reviewer notes

### Mechanism

delegateBySig (Votes.sol 103-120) requires block.timestamp <= expiry (line 111), recovers the signer with ECDSA.recover (line 112), which calls ecrecover with no ERC-1271 branch (ECDSA.sol 152), consumes the signer's nonce (line 118) and calls _delegate(signer, delegatee) (line 119). delegate (lines 95-98) calls _delegate(_msgSender(), delegatee): the same act by a direct call. Voting units are the holder's NFT balance (ERC721Votes.sol 38-39). JBProjects (line 27) inherits ERC721Votes and adds no override, pause or owner switch on either path; the owner's functions on this path: none (setTokenUriResolver, line 177, sets only the URI resolver). The only guards are the signature's own expiry and the signer's nonce, so the path is live while the code is there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the recovery is ECDSA only (ECDSA.sol 152) and the runtime code has neither 0x1626ba7e nor its shifted form 0x2c4d74fc.
- Ruled out: an implementation used only behind proxies: the constructor sets operatorStore and the ERC721 name (JBProjects.sol 105-109), there is no initializer, and the study's copy table lists no proxy or delegate running this code.
- Ruled out: a rated issue: the recovery forwards all gas through the Solidity ecrecover builtin, so no gas amount is fixed in the code; nothing another party relied on is re-checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
