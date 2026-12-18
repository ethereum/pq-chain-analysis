---
id: okaydognft-1272a84d-signed-shortcut-lost
format: 2
title: Okay Dog NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relayed path is lost; holders still mint, transfer and approve by calling the contract
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  name: OkaydogNft
  label: 'Okay Dog: Okay Dog Token'
  code: verified
  code_url: https://etherscan.io/address/0x1272a84da0f7f89e9323cc9d6139f5dcec60171a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01ce1d8f7ad99815c3d231826008c98276562ec5'
value:
  usd: 682
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call the contract directly, not through a signed relayed call, once your account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  file: https://github.com/ProjectOpenSea/opensea-creatures/blob/master/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 100
  has: ecrecover(
  says: the signed call counts only when ecrecover returns the user named in it
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  file: https://github.com/ProjectOpenSea/opensea-creatures/blob/master/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract then calls itself with the signed call and the user appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  file: https://github.com/ProjectOpenSea/opensea-creatures/blob/master/contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: the acting user is the appended address only on the relayed self-call, otherwise the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  file: https://github.com/ProjectOpenSea/opensea-creatures/blob/master/contracts/ERC721Tradable.sol
  line: 101
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is that acting user
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the acting user, which for a direct call is the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-mint
  source: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  file: contracts/nftDog/OkaydogNft.sol
  line: 76
  has: address sender = msgSender();
  says: mint gives the tokens to the acting user, the caller of a direct call
  for:
  - action
  - what
- id: notstop
  source: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  file: contracts/nftDog/OkaydogNft.sol
  line: 68
  has: require(state_mint != state_mint_stop, "mint stop");
  says: minting stops only in state 2
  for:
  - what
- id: state
  call: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  fn: state_mint()(uint256)
  args: []
  is: '0'
  says: minting is not stopped at the block
  for:
  - what
- id: withdraw
  source: '0x1272a84da0f7f89e9323cc9d6139f5dcec60171a'
  file: contracts/nftDog/OkaydogNft.sol
  lines:
  - 40
  - 43
  has: function withdrawTo(address payable to) external onlyOwner
  says: the ETH the contract holds (mint payments) goes out only to the owner's choice
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1272a84d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Okay Dog NFT (verified): executeMetaTransaction runs any of its functions for a holder whose
    ECDSA signature recovers the named user (no ERC-1271), and every function reads the caller through msgSender,
    so the holder can mint, transfer and approve directly. A holder whose account takes real code loses only the
    relayed path: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. Minting is open (2,418
    of 10,000); the 0.378 ETH is mint income only the owner withdraws (operator). The refuter agreed. Read by the
    reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover == userAddress (NativeMetaTransaction.sol:97-100); direct calls act for msg.sender; state_mint 0, supply 2418 of 10000"
  claims: "d1a6e38b0b12cf501f96d46bd60d17bd42908372cef87ca4c3351d651cf43f80"
related: []
---

## What happens

Okay Dog NFT runs any of its functions for a holder when a relayer submits a call the holder signed with ECDSA. A holder whose account takes real code loses that relayed path; an EIP-7702 delegation keeps it. Calling the same functions directly still works, and minting is open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x1272a84da0f7f89e9323cc9d6139f5dcec60171a#code) requires ecrecover to return the user named in the call, then runs the call as that user.
- [The contract's code](https://etherscan.io/address/0x1272a84da0f7f89e9323cc9d6139f5dcec60171a#code) takes the caller as the acting user for any direct call, so transfers, approvals and mints need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction, lines 33-67) builds a MetaTransaction from the user's nonce, the userAddress argument and the call data, and verify (lines 89-105) requires ecrecover over the EIP-712 hash to equal userAddress. It then calls the contract itself with userAddress appended (lines 61-63). ContextMixin.msgSender (lines 11-22) reads the appended address when the caller is the contract itself, else returns msg.sender; ERC721Tradable overrides _msgSender with it (line 101), so ERC721 transfers and approvals, Ownable's onlyOwner and OkaydogNft.mint act for the signed user. A direct call acts for msg.sender, so every relayed act is also open without a signature. The relayed call forwards no ETH, so through it a holder can mint only a free first token. state_mint is 0 at the block (mint open; only switchState stops it, for good). The 0.378 ETH held are mint payments that only the owner withdraws (withdrawTo, lines 40-43).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify (lines 89-105) compares the ecrecover result only.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; the scan found no constant.
- Ruled out: a signature checked later on chain: each signed call is checked and run in the same transaction.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
