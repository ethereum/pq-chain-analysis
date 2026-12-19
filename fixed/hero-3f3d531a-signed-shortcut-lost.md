---
id: hero-3f3d531a-signed-shortcut-lost
format: 2
title: Darkest Heroes holders with real code lose signed relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only relayed meta-transactions break for a holder with real code; direct transfers and approvals
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  name: Hero
  code: verified
  code_url: https://etherscan.io/address/0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3c89c1fced99b91e8ef017cf8400d77e42e48da7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer or approve Darkest Heroes tokens by a direct call, not a signed meta-transaction, after moving
  an account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  file: Hero.sol
  lines:
  - 474
  - 494
  has: ecrecover(
  says: verify compares the named user with the ECDSA signer and has no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  file: Hero.sol
  line: 432
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature of the named user
  for:
  - evidence-1
  - what
- id: relay
  source: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  file: Hero.sol
  lines:
  - 446
  - 447
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: ctx
  source: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  file: Hero.sol
  line: 147
  has: if (msg.sender == address(this))
  says: a self-call takes the sender from the appended address
  for:
  - what
- id: msgs
  source: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  file: Hero.sol
  line: 1765
  has: return ContextMixin.msgSender();
  says: the token functions use the relayed sender as the caller
  for:
  - what
- id: xfer
  source: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  file: Hero.sol
  line: 1277
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the owner or an approved caller directly
  for:
  - action
  - evidence-2
  - what
- id: live
  call: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x348e7399212ba53274a86f7c1f688451945efebe'
  - 0x
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - 27
  reverts_with: Signer and signature do not match
  says: the relayed path is open at the block and stops only at the signature check
  for:
  - what
- id: direct
  call: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  from: '0x348e7399212ba53274a86f7c1f688451945efebe'
  data: '0x23b872dd000000000000000000000000348e7399212ba53274a86f7c1f688451945efebe000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000001d650'
  is: 0x
  says: the holder of token 120400 can transfer it by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner120400
  call: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  fn: ownerOf(uint256)(address)
  args:
  - 120400
  is: '0x348e7399212ba53274a86f7c1f688451945efebe'
  says: token 120400 belongs to the account used in the direct-call check
  for:
  - notes
- id: supply
  call: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  fn: totalSupply()(uint256)
  is: '36'
  says: 36 tokens exist at the block
  for:
  - notes
- id: selfbal
  call: '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3f3d531a1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares the user with ecrecover, no 1271 (Hero.sol:474-494); a bogus-signature relay reaches the signature check at the block (live) and a holder's direct transferFrom succeeds"
  claims: "e118a8b799013387ca53a6a99ea954de221ee027e67e24a097c8a50769eb85fa"
related: []
---

## What happens

This Darkest Heroes NFT contract runs a relayed call for a user when that user's ECDSA signature recovers to the named address. A holder whose account takes real code loses that signed path; an EIP-7702 delegation keeps working. The holder can still transfer and approve with a direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9#code) requires the ECDSA signer to equal the user, then calls the contract on that user's behalf.
- [transferFrom](https://etherscan.io/address/0x3f3d531ac0c86e93f033af8f69e362d4cf1012b9#code) accepts a direct call from the token's owner.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 418-452) builds the MetaTransaction with the user's nonce, requires verify (lines 474-494), which compares the named user with ecrecover over the EIP-712 hash and has no ERC-1271 branch, then calls the contract itself with the user's address appended (lines 446-447). ContextMixin.msgSender (line 147) reads that appended address when the caller is the contract, and ERC721Tradable._msgSender (line 1765) uses it, so ERC721 transferFrom, approve and setApprovalForAll run for the signer. The same functions accept a direct call from the holder (line 1277). No pause or flag guards executeMetaTransaction: a call with a bogus signature reaches the signature check and reverts there. 36 tokens exist at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: verify has none (lines 474-494).
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas, so the higher recovery price fixes no gas amount here.
- Ruled out: copies or proxies running this code: none listed for its code family at the block, and the tool found the EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty.
- Ruled out: a balance at risk: the contract holds 0 ETH (its balance reads 0) and 0 of its own tokens (balanceOf of itself is 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
