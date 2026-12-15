---
id: lazyme-2772fd1c-signed-shortcut-lost
format: 2
title: Meta-transaction signatures stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed relayed calls stop for accounts with real code; the holder's own calls do the same acts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  name: LazyMe
  code: verified
  code_url: https://etherscan.io/address/0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa94a143459851cf657556442d277063cc9c9517a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve, setApprovalForAll or transferFrom directly before moving their account to
  real code.
evidence_level: source
checks:
- id: name
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/LazyMe.sol
  has: contract LazyMe is ERC721Tradable
  says: the contract is declared LazyMe
  line: 8
  for:
  - name
- id: hdr
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: function executeMetaTransaction(
  says: the signed entry is executeMetaTransaction
  line: 33
  for:
  - evidence-1
  - what
- id: relay
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: address(this).call(
  says: the signed call is made by this contract itself
  line: 61
  for:
  - what
- id: appended
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: abi.encodePacked(functionSignature, userAddress)
  says: the named user is appended to the call data
  line: 62
  for:
  - what
- id: msgs
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/ContentMixin.sol
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself reads the user from the appended data
  line: 11
  for:
  - what
- id: msgs2
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/ERC721Tradable.sol
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender is that read
  line: 71
  for:
  - what
- id: vhdr
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: function verify(
  says: the check is the function verify
  line: 89
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: ecrecover(
  says: the whole verify body recovers with ecrecover
  lines:
  - 89
  - 105
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  has: signer ==
  says: the recovered address is compared with the named user
  line: 98
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 1626ba7e is absent from the runtime code
  for:
  - justification
  - what
- id: ahdr
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  has: function approve(address to, uint256 tokenId)
  says: the direct approve function
  line: 111
  for:
  - evidence-2
  - what
- id: aguard
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  has: require(_msgSender() == owner
  says: approve requires the caller to be the token owner or approved for all
  line: 115
  for:
  - evidence-2
- id: aact
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  has: _approve(to, tokenId);
  says: approve sets the approval
  line: 119
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shdr
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  has: function setApprovalForAll(
  says: the direct setApprovalForAll function
  line: 134
  for:
  - evidence-2
  - what
- id: sact
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the operator approval for the caller
  line: 137
  for:
  - action
  - evidence-2
  - justification
  - what
- id: thdr
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  has: function transferFrom(
  says: the direct transferFrom function
  line: 151
  for:
  - evidence-2
  - what
- id: tact
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  has: _transfer(from, to, tokenId);
  says: transferFrom transfers the token
  line: 155
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  fn: totalSupply()(uint256)
  is: '9'
  says: total supply reads 9
  for:
  - evidence-3
- id: arg
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 35
  has: bytes memory functionSignature
  says: the signed call carries a caller-chosen functionSignature
  for:
  - what
- id: tguard
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom requires the caller to be the owner or approved
  for:
  - evidence-2
  - what
- id: req
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress
  says: executeMetaTransaction requires verify(userAddress, ...) to hold before the call
  for:
  - evidence-1
  - justification
  - what
- id: msghdr
  source: '0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086'
  file: contracts/ERC721Tradable.sol
  line: 65
  has: function _msgSender()
  says: the contract overrides _msgSender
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
- who: r-0x2772fd1c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Signed relayed calls stop for accounts with real code; the holder''s own
    calls do the same acts.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:33-62) requires verify (ecrecover, signer ==) then address(this).call(functionSignature+user); no 1626ba7e; direct approve/setApprovalForAll/transferFrom checked."
  claims: "a3c1105f95c9cbd01a41d58bd320538d78d3aac43576e4d10fa13bcf95df2436"
related: []
---

## What happens

executeMetaTransaction recovers a signer with ecrecover, requires it to equal the named user, then runs any function of this contract as that user. No ERC-1271 selector; a holder with real code can still call approve, setApprovalForAll, transferFrom, doing the same acts.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086#code) verifies with ecrecover and compares the result with the named user.
- [approve, setApprovalForAll and transferFrom](https://etherscan.io/address/0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086#code) act for the direct caller.
- [Total supply](https://etherscan.io/address/0x2772fd1c62c684a0da5bd751e950cfdfbb3ab086#code) reads 9.

## Reviewer notes

### Mechanism

hdr, relay and appended: the signed entry calls this contract with the named user appended; msghdr, msgs and msgs2: _msgSender reads that user as the caller. recover and cmp: verify recovers with ecrecover and compares with the named user. aact, sact and tact: the direct calls do approve, setApprovalForAll and transfer for the direct caller. arg and relay: the signed bytes are run by this contract. aguard and tguard: the direct calls require the caller to be owner or approved. req: executeMetaTransaction requires verify with the named user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the selector 1626ba7e is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
