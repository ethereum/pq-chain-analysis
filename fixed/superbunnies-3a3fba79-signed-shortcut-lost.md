---
id: superbunnies-3a3fba79-signed-shortcut-lost
format: 2
title: SuperBunnies meta-transactions stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signer that moves its account to real code loses meta-transactions; it can still call directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  name: SuperBunnies
  code: verified
  code_url: https://etherscan.io/address/0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd40135df587ab99282a52b17f5d73269e650942f'
value:
  usd: 512961
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders whose accounts take real code to send transfers and approvals directly; an EIP-7702 delegation
  keeps meta-transactions.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 103
  has: ecrecover(
  says: verify recovers the signer with ecrecover and asks nothing else
  for:
  - evidence-1
  - justification
  - what
- id: named
  source: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 45
  - 48
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the recovered address must be the user named in the call
  for:
  - evidence-1
  - what
- id: relay
  source: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 61
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs the user's chosen function on the contract with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  file: contracts/ERC721Tradable.sol
  line: 123
  has: return ContextMixin.msgSender();
  says: functions take the appended user as the caller when the relay calls them, else the real caller
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom lets the token's owner or an approved caller move it directly
  for:
  - action
  - evidence-2
- id: direct
  call: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address calls setApprovalForAll directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  fn: totalSupply()(uint256)
  is: '4412'
  says: 4,412 tokens exist at the block
  for:
  - notes
- id: approve-tx
  tx: '0xbb2ecb669b4369b6506e37ae485444255991e4d174763b7f69e5aa340de31a34'
  to: '0xff4df2e12104e6932acf48f428241f83dbeecf42'
  ok: true
  says: a holder's own account sent the transaction that set an approval on this contract
  for:
  - notes
- id: deleg
  code: '0xff4df2e12104e6932acf48f428241f83dbeecf42'
  is: delegation
  says: that holder's account has an EIP-7702 delegation
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  is: '284258000000000000000'
  says: the contract holds 284.258 ETH
  for:
  - notes
- id: no-withdraw
  selector: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  fn: withdraw()
  absent: true
  says: the code has no withdraw() function
  for:
  - notes
- id: owner
  call: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  fn: owner()(address)
  is: '0xd40135df587ab99282a52b17f5d73269e650942f'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0xd40135df587ab99282a52b17f5d73269e650942f'
  is: empty
  says: the owner is a plain address
  for:
  - notes
- id: owner-nonce
  nonce: '0xd40135df587ab99282a52b17f5d73269e650942f'
  is: 414
  says: the owner has nonce 414
  for:
  - notes
- id: sale
  call: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  fn: isSaleActive()(bool)
  is: false
  says: the sale is inactive at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: mint-sender
  source: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  file: contracts/SuperBunnies.sol
  line: 119
  has: _safeMintGeneric(msg.sender, _tokenIdCounter);
  says: paid mints go to msg.sender, the contract itself on a relayed call
  for:
  - notes
- id: mint-price
  source: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  file: contracts/SuperBunnies.sol
  line: 116
  has: require(CURRENT_NFT_PRICE.mul(numberOfTokens) == msg.value
  says: the ETH the contract holds came in as the exact mint price
  for:
  - whose
- id: approve-direct-src
  source: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll keys on the caller, direct or relayed
  for:
  - what
- id: revoke-log
  logs: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  topic: '0x17307eab39ab6107e8899845ad3d59bd9653f200f220920489ca2b5937696c31'
  from: 26227343
  to: 26227343
  topics:
  - '0x000000000000000000000000ff4df2e12104e6932acf48f428241f83dbeecf42'
  - '0x0000000000000000000000001e0049783f008a0085193e00003d00cd54003c71'
  count: 1
  says: the batch emitted one ApprovalForAll from SuperBunnies for this owner and operator (its data is approved
    = false)
  for:
  - evidence-3
- id: revoked-now
  call: '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xff4df2e12104e6932acf48f428241f83dbeecf42'
  - '0x1e0049783f008a0085193e00003d00cd54003c71'
  is: false
  says: 'that operator is not approved at the block: the transaction revoked it'
  for:
  - evidence-3
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d'
  is: '284258000000000000000'
  says: the $512,961 is this 284.258 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3a3fba79, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $512,961 is the contract''s own 284.258 ETH of mint proceeds (price == msg.value),
    not users'' funds; whose should be operator, and the card (or its notes) should say this ETH has no exit in
    the code today, so EIP-8151 changes nothing for it; evidence-3: tx 0xbb2ecb66… revoked an approval (ApprovalForAll
    to 0x1e0049…3c71 with approved = false), it did not set one; say ''revoked an approval directly'' (sent through
    its own EIP-7702 batch); what-1: the relay acts as the user only for functi (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SuperBunnies NFT (4,412 tokens; owner 0xd401...942f, EOA; sale inactive). executeMetaTransaction
    requires ecrecover == the named user, no ERC-1271, and calls the contract as that user; transfers, approvals,
    burn and owner settings can all be called directly. Re-rated LOW -> INFORMATIONAL PQ-19 notice, impact liveness.
    Refuter disagreed on three points, all corrected by the reader: whose is operator (the 284.258 ETH is mint proceeds,
    stuck today since nothing sends ETH out; EIP-8151 changes nothing for it); evidence-3 now says the delegated
    holder revoked an approval directly (log and current state checked); what-1 now limits the relay to transfers,
    approvals and burn (relayed calls carry no ETH; mints and levelUp use msg.sender). Resubmitted ACCEPTED.'
related: []
---

## What happens

The SuperBunnies NFT lets a relayer act as a user in transfers, approvals and burn on that user's ECDSA signature, or the user calls them directly. A user whose account takes real code loses only the relayed path; an EIP-7702 delegation keeps it.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d#code) requires ecrecover to return the named user, with no ERC-1271 branch, then calls the contract as that user.
- [setApprovalForAll](https://etherscan.io/address/0x3a3fba79302144f06f49ffde69ce4b7f6ad4dd3d#code) and the transfers take the caller as the user; a plain address can call setApprovalForAll directly.
- A holder with an EIP-7702 delegation revoked an approval [directly](https://etherscan.io/tx/0xbb2ecb669b4369b6506e37ae485444255991e4d174763b7f69e5aa340de31a34) on 2026-10-19.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction, lines 32-66) builds an EIP-712 digest over the user's nonce, the user's address and the call data, and verify (lines 88-104) requires ecrecover of that digest to equal userAddress; there is no ERC-1271 branch. On success it calls the contract itself with userAddress appended (lines 60-61), and _msgSender (ERC721Tradable, line 123; ContentMixin, line 10) reads that appended address when the caller is the contract. The functions that use _msgSender (approve, setApprovalForAll, transferFrom, safeTransferFrom, burn, and the owner-only functions through onlyOwner) are all public, so the same user can call each directly. A user whose account has real code makes ecrecover return nothing for its signature, so only the relayed path fails; nothing it holds is locked. mint and levelUp read msg.sender, not _msgSender, so they are not reachable as that user through the relay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify compares ecrecover's result with userAddress and asks nothing else (NativeMetaTransaction, lines 97-103).
- Ruled out: no direct path: setApprovalForAll from a plain address succeeds at the block, and transfers, approve and burn check the caller through _msgSender.
- Ruled out: a break with nobody migrating: ecrecover gets all remaining gas and the dossier lists no replay for this code.
- Ruled out: the contract's 284.258 ETH (mint payments): the verified source has no function that sends ETH and the code has no withdraw() selector; that lock exists today and EIP-8151 does not change it.
- Ruled out: an unused contract: 4,412 tokens exist at the block and a holder set an approval in a transaction at block 26,227,343.
- Ruled out: the owner 0xd40135df587ab99282a52b17f5d73269e650942f is a plain address with nonce 414; it can use the relay for owner-only functions, and calls them directly as well. The sale is inactive at the block (isSaleActive false), which the owner can flip.
- Ruled out: the old card for this address (LOW) is this row; the rating becomes INFORMATIONAL under the migration-notice rule.
- Ruled out: whose and the relay's reach (refuter, reader's correction): the 284.258 ETH is mint proceeds (each mint pays the exact price), the seller's; nothing sends ETH out, a lock that exists today. Relayed calls carry no ETH, and mints and levelUp use msg.sender, so the relay acts as a user only in transfers, approvals, burn and owner settings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
