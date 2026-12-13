---
id: hunter-9d1b5993-signed-shortcut-lost
format: 2
title: 0xHunter holders lose relayed transfers if they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed call stops for a holder with real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  name: Hunter
  code: verified
  code_url: https://etherscan.io/address/0x9d1b599397490c31b988cb1a057e5591367b8f9d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56c179a9bd025166e106609f778c423d83febeee'
value:
  usd: 79
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders to approve and transfer by direct calls once their accounts take real code; relayed signed
  calls stop.
evidence_level: source
checks:
- id: recover
  source: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  file: contracts/NativeMetaTransaction.sol
  lines:
  - 97
  - 105
  has: ecrecover(
  says: verify() requires the recovered ECDSA signer to equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-guard
  source: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  file: contracts/NativeMetaTransaction.sol
  lines:
  - 41
  - 53
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature over the user's current nonce, then increments the nonce
  for:
  - evidence-1
  - what
- id: relay-call
  source: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  file: contracts/NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
- id: relay-sender
  source: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  file: contracts/Hunter.sol
  lines:
  - 239
  - 241
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user in a relayed call, else the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  file: contracts/ERC721.sol
  line: 152
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder as caller
  for:
  - action
  - evidence-2
  - what
- id: transfer-direct
  source: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  file: contracts/ERC721.sol
  line: 214
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved operator as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sweep
  source: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  file: contracts/Hunter.sol
  lines:
  - 243
  - 245
  has: payable(owner()).transfer(address(this).balance);
  says: the owner can withdraw all the ETH the contract holds
  for:
  - whose
- id: owner
  call: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  fn: owner()(address)
  is: '0x56c179a9bd025166e106609f778c423d83febeee'
  says: the owner at the block
  for:
  - whose
- id: owner-nonce
  nonce: '0x56c179a9bd025166e106609f778c423d83febeee'
  is: 148
  says: the owner is a live account that sends transactions
  for:
  - notes
- id: owner-code
  code: '0x56c179a9bd025166e106609f778c423d83febeee'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  is: '43649802553889966'
  says: the contract holds about 0.0436 ETH
  for:
  - whose
- id: self-nft
  call: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  is: '0'
  says: the contract holds none of its own NFTs
  for:
  - notes
- id: supply
  call: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  fn: totalSupply()(uint256)
  is: '1942'
  says: 1,942 NFTs exist, held by their owners
  for:
  - notes
- id: pledge-time
  call: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  fn: pledgeTime()(uint256)
  is: '1635778800'
  says: the pledge window started on 2021-11-01, so the sale ended in 2021
  for:
  - notes
- id: sale-sender
  source: '0x9d1b599397490c31b988cb1a057e5591367b8f9d'
  file: contracts/Hunter.sol
  lines:
  - 107
  - 115
  has: _mintList(pledgeNumOfPlayer[msg.sender]);
  says: claim mints to msg.sender, not to the relayed user
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d1b5993, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-19; relay live, direct twins via _msgSender, ETH is the operator''s.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed call lost, direct kept: verify needs ecrecover==user, no 1271 (NativeMetaTransaction.sol:90-106); approve/transferFrom use _msgSender (ERC721.sol:152,214)"
  claims: "21281b39811aa17bf0a46295123a043062747fe9b0633c299231e102011fde0a"
related: []
---

## What happens

0xHunter is an NFT whose holders approve and transfer by direct calls, or by a relayed call they sign with ECDSA; the relay checks only that signature and a per-user nonce. A holder whose account takes real code loses the relayed call only; an EIP-7702 delegation keeps it working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x9d1b599397490c31b988cb1a057e5591367b8f9d#code) runs a call as the user only if ecrecover returns that user.
- [transferFrom and approve](https://etherscan.io/address/0x9d1b599397490c31b988cb1a057e5591367b8f9d#code) accept the direct caller as the holder, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds a MetaTransaction from the user's nonce, requires verify() (lines 90-106: user != 0 and user == ecrecover of the EIP-712 hash, no ERC-1271), increments the nonce and calls the contract itself with the user's address appended. It has no pause, window or role: the signature and the nonce are its only guards. _msgSender (Hunter.sol, lines 239-241) returns ContextMixin.msgSender, the appended address when msg.sender is the contract itself, else msg.sender. approve, setApprovalForAll, transferFrom and safeTransferFrom (ERC721.sol, lines 147-245) and onlyOwner (Ownable.sol, line 45) authorise _msgSender, so each relayed act is also open to a direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for that user only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify has none (lines 90-106).
- Ruled out: the sale: presale, summon, claim and getAirdrop check msg.sender, not _msgSender, so they never went through the relay; their windows (presaleTime, pledgeTime at the block, 2021) ended, and setAllTime (owner only) could reopen them, which does not touch the relay.
- Ruled out: the owner: owner() is an account without code (nonce 148); it calls onlyOwner functions directly or by relay, one more user of the same shortcut. recoverGodhead sends the 0.0437 ETH held to the owner with a 2,300-gas transfer; an owner that moves to real code that refuses such a transfer could not withdraw it, a separate owner notice not folded into this card.
- Ruled out: anything breaking with nobody migrating: the recovery forwards all gas, and the scan lists no replay.
- Ruled out: tokens held: the contract holds none of its own NFTs (balanceOf 0); Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfers to it, a lead only, so the card makes no holdings claim beyond ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
