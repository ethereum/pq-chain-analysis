---
id: flowerpeople-f20796df-signed-shortcut-lost
format: 2
title: Flower People holders lose relayed transfers if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed relay by moving to real code; direct transfers and approvals stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  name: FlowerPeople
  code: verified
  code_url: https://etherscan.io/address/0xf20796dfef019c77bef4909715d4e5a90d470cee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfc4c44be66b326f9318b5fa30b56681b22f25eb7'
value:
  usd: 238
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders who plan to give their account real code to transfer and approve by direct call, not by signed
  relay.
evidence_level: source
checks:
- id: meta
  source: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to match the user named in the call
  for:
  - evidence-1
  - what
- id: verify
  source: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify compares the named signer with the ecrecover result and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signed call data and the signer's address appended
  for:
  - what
- id: sender
  source: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: msgSender is the appended signer for a relayed self-call and msg.sender otherwise
  for:
  - action
  - evidence-2
  - what
- id: override
  source: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  file: contracts/ERC721Tradable.sol
  line: 55
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is ContextMixin.msgSender
  for:
  - what
- id: transfer
  source: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the holder or an approved account move a token, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 116
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the holder approve by its own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  file: contracts/FlowerPeople.sol
  lines:
  - 116
  - 119
  has: _withdraw(daoAddress, balance);
  says: the ETH the contract holds goes only to daoAddress, by the owner
  for:
  - whose
- id: supply
  call: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  fn: totalSupply()(uint256)
  args: []
  is: '5105'
  says: 5,105 tokens are minted at the block
  for:
  - what
- id: domain
  call: '0xf20796dfef019c77bef4909715d4e5a90d470cee'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x4cc8b8a26895c7cf0321ac79e279b25f74eba6cb83a4dc7ffac526c71ec811f5'
  says: the EIP-712 domain is set, equal to the separator recomputed for 'Flower People', version 1, this address
    and chain 1, so the relay is live
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f20796df, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Flower People NFT: a relayed call runs only if ecrecover returns the named user, with no ERC-1271
    path; transferFrom and approve accept the holder''s own call. Re-rated from LOW to INFORMATIONAL PQ-19 on the
    same root issue: a holder whose account takes real code loses only the relayed path. The 0.132 ETH is the operator''s
    (only the owner withdraws it, to daoAddress). The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed calls hinge on ecrecover == userAddress (NativeMetaTransaction.sol:89-105, no ERC-1271) while transferFrom/approve take the holder's direct call (ERC721.sol:116,158)"
  claims: "933affefb22ef16ed61ac5a3f73d72aa36737b76c499dff38da6826c9d2a1194"
related: []
---

## What happens

Flower People, an NFT collection of 5,105 tokens, runs any call, such as a transfer or an approval, for a holder who signs it with ECDSA and lets anyone relay it. A holder whose account takes real code loses this relayed path but can still call directly; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xf20796dfef019c77bef4909715d4e5a90d470cee#code) runs a call only if ecrecover returns the user named in it; nothing asks ERC-1271.
- [transferFrom and approve](https://etherscan.io/address/0xf20796dfef019c77bef4909715d4e5a90d470cee#code) also accept a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, address and call data, hashes it under the EIP-712 domain set in the constructor (getDomainSeperator equals the recomputed separator for name 'Flower People', version 1, this address, chain 1), and requires ecrecover of (v, r, s) to equal the named userAddress (lines 89-105). It then calls itself with the call data and userAddress appended (lines 61-63). ContextMixin.msgSender (lines 6-24 of ContentMixin.sol) reads that appended address when msg.sender is the contract itself; ERC721Tradable overrides _msgSender with it (line 55), so ERC721 transferFrom, safeTransferFrom, approve and setApprovalForAll and the owner-only functions act for the signer. The same functions take a direct call, where _msgSender is msg.sender. Mint functions use msg.sender and are not relayed usefully; both sales are off at the block. The contract owner is a Safe (a contract), so it cannot use the ECDSA relay today and acts by direct call. The 0.132 ETH held is sale proceeds that only the owner can withdraw, to daoAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify (lines 89-105) compares the ecrecover result only.
- Ruled out: a fixed gas amount for the recovery: Solidity's ecrecover forwards all gas, and the dossier lists no replay of this code that fails under EIP-8151 alone.
- Ruled out: a dormant signed path: the domain separator is set and matches the recomputed value at the block; the relay has no pause or flag.
- Ruled out: a rechecked signature: the signature is checked in the same call that uses it, so no other party relies on it later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
