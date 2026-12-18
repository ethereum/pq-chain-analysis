---
id: plotselfmint-fbe8d3b2-signed-shortcut-lost
format: 2
title: Plot NFT holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  name: PlotSelfMint
  code: verified
  code_url: https://etherscan.io/address/0xfbe8d3b2d49a8318db28b5f278844bb30e463136#code
  copies: 1
  admin: '0x666e0986de98ae77007137104fc2cdf33fc96aa6'
value:
  usd: 1353
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that executeMetaTransaction stops once their account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: meta-fn
  source: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  file: contracts/@ProjectOpenSea/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the contract has the relayed-call function
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  file: contracts/@ProjectOpenSea/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 100
  has: ecrecover(
  says: the relayed call needs the named user to equal the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  file: contracts/@ProjectOpenSea/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: after the check the contract calls itself with the user's address appended, so the call runs as that user
  for:
  - what
- id: no-1271
  bytecode: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-fn
  selector: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  fn: transferFrom(address,address,uint256)
  says: the code has a direct transferFrom
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setall-fn
  source: '0xfbe8d3b2d49a8318db28b5f278844bb30e463136'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 136
  has: function setApprovalForAll(address operator, bool approved) public virtual override {
  says: setApprovalForAll is a public function that acts for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbe8d3b2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Plot NFT holders whose accounts take real code lose signed relayed calls. PlotSelfMint lets an NFT
    holder act through executeMetaTransaction with an ECDSA signature, or by a direct call. A holder whose account
    takes real code loses the signed way; the direct call stays, and an EIP-7702 delegation keeps working. Filed
    INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires signer == ecrecover (NativeMetaTransaction.sol:97-100), no ERC-1271, direct approve/transferFrom/setApprovalForAll exist; all checks ok."
  claims: "3961f50a0311429672b409d68df406d95ed7b0cc61dfae9ccc121b997ecabafa"
related: []
---

## What happens

PlotSelfMint lets an NFT holder act through executeMetaTransaction with an ECDSA signature, or by a direct call. A holder whose account takes real code loses the signed way; the direct call stays, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xfbe8d3b2d49a8318db28b5f278844bb30e463136#code) accepts a call for a user only if ecrecover returns that user; the code never asks the user's account.
- [setApprovalForAll](https://etherscan.io/address/0xfbe8d3b2d49a8318db28b5f278844bb30e463136#code), approve and transferFrom also work for the caller itself, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the user's meta transaction, requires ecrecover over its typed hash to equal userAddress (verify, lines 89-105), then calls address(this) with the function data plus userAddress appended. ContextMixin.msgSender reads that appended address as the sender when msg.sender is the contract itself, and PlotSelfMint overrides _msgSender to use it (lines 72-74), so ERC721 approve, setApprovalForAll, transferFrom and the onlyOwner functions run as the user. Each of these also works from the user's own call. Under EIP-8151 ecrecover returns nothing for an account with real code, so that user's signed calls revert; the bytecode holds no ERC-1271 selector, so nothing asks the account instead. buyPlot is not reachable through it with value, since the inner call carries none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the bytecode.
- Ruled out: a recovery with a fixed gas amount: the only ecrecover is a Solidity builtin call, which forwards the gas the call has; the card is not a fixed-gas card.
- Ruled out: a contract with funds the signature moves: the 0.75 ETH it holds can be withdrawn only through the owner's direct withdraw, never by a signature of another user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
