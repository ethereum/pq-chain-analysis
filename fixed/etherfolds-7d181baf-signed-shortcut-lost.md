---
id: etherfolds-7d181baf-signed-shortcut-lost
format: 2
title: Etherfolds holders whose accounts take real code lose relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for a holder with real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  name: EtherFolds
  code: verified
  code_url: https://etherscan.io/address/0x7d181baf4940c5666fe380248453e4678e6e6cb6#code
  copies: 1
  admin: '0xb88960041501bbc20a3d45a52c9345611fe6f995'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that once their account takes real code, relayed calls stop and they must transfer or approve
  by direct call.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify() compares the named user with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: address(this).call(
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msgsender
  source: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  file: contracts/ERC721Tradable.sol
  lines:
  - 90
  - 97
  has: return ContextMixin.msgSender();
  says: _msgSender reads the appended user when the contract calls itself
  for:
  - what
- id: transfer
  source: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom takes a direct call from the owner or an approved account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll takes a direct call from the holder
  for:
  - action
- id: supply
  call: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  fn: totalSupply()(uint256)
  is: 12
  says: 12 tokens exist at the block
  for:
  - what
- id: sale
  call: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  fn: isSaleActive()(bool)
  is: true
  says: the public sale is active at the block
  for:
  - what
- id: withdraw
  source: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  file: contracts/EtherFolds.sol
  lines:
  - 54
  - 56
  has: function withdraw(uint amount) public onlyOwner
  says: only the owner can withdraw the ETH the sale collected
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  is: 80000000000000000
  says: the contract holds 0.08 ETH of sale proceeds
  for:
  - whose
- id: owner
  call: '0x7d181baf4940c5666fe380248453e4678e6e6cb6'
  fn: owner()(address)
  is: '0xb88960041501bbc20a3d45a52c9345611fe6f995'
  says: the owner at the block
  for:
  - whose
- id: owner-eoa
  code: '0xb88960041501bbc20a3d45a52c9345611fe6f995'
  is: empty
  says: the owner is an account without code
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d181baf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Etherfolds (verified): executeMetaTransaction relays a holder''s ECDSA-signed transfer or approval,
    no ERC-1271 or code-size branch; open (only a per-user nonce); holders can still call transferFrom and setApprovalForAll
    directly. 0.08 ETH sale proceeds, owner-withdrawn (operator). PQ-19, INFORMATIONAL. Refuter agreed; no correction
    by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Etherfolds (verified): executeMetaTransaction relays a holder's ECDSA-signed transfer or approval, no ERC-1271 or code-size branch; open (only a per-user nonce); holders can still call transferFrom..."
  claims: "68b33f44cba204d75cfef045e372a33966dabbd3d81d93068b0669dc624160ed"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Etherfolds: executeMetaTransaction relays an ECDSA-signed call with no ERC-1271, while transferFrom and setApprovalForAll take direct calls; 12 tokens and 0.08 ETH."
  claims: "68b33f44cba204d75cfef045e372a33966dabbd3d81d93068b0669dc624160ed"
related: []
---

## What happens

Etherfolds is an NFT collection with 12 tokens minted; its public sale is still open. Anyone can relay a holder's transfer or approval that the holder signed with ECDSA. A holder whose account takes real code loses this path; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7d181baf4940c5666fe380248453e4678e6e6cb6#code) runs a call for the user named in it if ecrecover returns that user.
- [transferFrom](https://etherscan.io/address/0x7d181baf4940c5666fe380248453e4678e6e6cb6#code) also accepts a direct call from the token's owner or an approved account.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, the named user and the call data, requires verify() to return true, raises the nonce and calls the contract itself with the user's address appended. verify (lines 89-105) requires the named user to be nonzero and compares it with ecrecover of the EIP-712 digest; there is no ERC-1271 path. _msgSender (ERC721Tradable.sol, lines 90-97) reads the appended address when the caller is the contract itself, so ERC721 transfers, approvals and the owner's admin functions run for the signer. The same functions take a direct call from the user (ERC721.sol, lines 136-139 and 158). The mints use msg.sender and the relayed call carries no ETH, so a relayed mint does not reach the sale. At the block the public sale is active, presale and partner sale are off, 12 tokens exist, and the contract holds 0.08 ETH that only the owner, an EOA, can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed or dormant path: executeMetaTransaction (lines 33-67) has no pause, flag, window or cap; its only guard is the per-user nonce, so the signed path is open at the block for every holder, and the sale flags do not touch transfers or approvals.
- Ruled out: an ERC-1271 path for signers with code: verify() compares only ecrecover's result with the named user (lines 96-104), and the source has no isValidSignature.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call in Solidity 0.8, which forwards all gas.
- Ruled out: a locked asset: every relayed act (transfer, approve, setApprovalForAll, the owner's admin functions) is also a public function that takes a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
