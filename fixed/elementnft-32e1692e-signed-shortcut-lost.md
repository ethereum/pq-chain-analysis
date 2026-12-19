---
id: elementnft-32e1692e-signed-shortcut-lost
format: 2
title: Element NFT holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; its direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  name: ElementNft
  code: verified
  code_url: https://etherscan.io/address/0x32e1692ee94170be214c1dd4b963ecaa81256c8a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa94bee17fd3ef69c072338e187ba9b49cc02098a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders who use relayed calls to transfer and approve by direct call once their accounts take real
  code.
evidence_level: source
checks:
- id: metatx
  source: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  file: ElementNft.sol
  line: 1525
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to verify for the named user
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  file: ElementNft.sol
  line: 1577
  has: ecrecover(
  says: verify() compares the named user with the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  file: ElementNft.sol
  line: 1574
  has: require(signer != address(0)
  says: an empty recovery never matches the named user
  for:
  - justification
  - what
- id: relay
  source: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  file: ElementNft.sol
  line: 1539
  has: address(this).call(
  says: the signed call is executed by the contract on itself with the user appended
  for:
  - evidence-1
  - what
- id: direct
  source: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  file: ElementNft.sol
  lines:
  - 1368
  - 1379
  has: sender = payable(msg.sender);
  says: for a direct call the acting address is the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  file: ElementNft.sol
  line: 733
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for the caller or the relayed user
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  file: ElementNft.sol
  line: 714
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the caller or the relayed user
  for:
  - action
  - what
- id: paused
  call: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  fn: getPaused()(bool)
  is: false
  says: the paused flag, which gates only minting, is off
  for:
  - what
- id: supply
  call: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  fn: totalSupply()(uint256)
  is: 2500
  says: 2,500 tokens have been minted
  for:
  - whose
- id: owner-bal
  call: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa94bee17fd3ef69c072338e187ba9b49cc02098a'
  is: 2
  says: the contract owner holds 2 tokens
  for:
  - whose
- id: holder
  call: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  fn: ownerOf(uint256)(address)
  args:
  - 100
  is: '0xfee677c249f802ce847e1a4df70739f79db8fde0'
  says: token 100 belongs to an account other than the owner
  for:
  - whose
- id: last-tx
  tx: '0x511cebec1943703ce4f621839061760ac737aabfed12421d33ea3960d99486aa'
  to: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  ok: true
  says: the account's direct call to the contract at block 25,889,340 succeeded
  for:
  - evidence-2
- id: last-log
  logs: '0x32e1692ee94170be214c1dd4b963ecaa81256c8a'
  topic: '0x17307eab39ab6107e8899845ad3d59bd9653f200f220920489ca2b5937696c31'
  from: 25889340
  to: 25889340
  topics:
  - '0x0000000000000000000000003e2f99ceaba4aa101ffb3b6fcf59cadc8fdf4a30'
  count: 1
  says: the account's ApprovalForAll event for that operator at block 25,889,340
  has: 0000000000000000000000001e0049783f008a0085193e00003d00cd54003c71
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32e1692e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Element NFT relayed calls are ECDSA-only, direct calls open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0f985bf6080dd2ce893f5d8d55a4bb0c64fa5936b4bd8994cc36dea65e233f49"
related: []
---

## What happens

Element NFT holders can transfer or approve tokens by a direct call or by an ECDSA-signed call anyone relays; no flag gates the relayed path, so it is live. A holder whose account takes real code loses the relayed path only; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x32e1692ee94170be214c1dd4b963ecaa81256c8a#code) needs ecrecover to return the named user, then calls the contract as that user; direct calls act as the caller.
- An account changed an operator approval by a [direct call](https://etherscan.io/tx/0x511cebec1943703ce4f621839061760ac737aabfed12421d33ea3960d99486aa) at block 25,889,340.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1511-1545) builds a MetaTransaction with the user's nonce, requires verify() (lines 1567-1583), which requires the named user to be non-zero and equal to ecrecover of the EIP-712 hash, bumps the nonce and calls address(this) with the user appended. _msgSender (line 1802) returns ContextMixin.msgSender, which reads the appended user when msg.sender is the contract itself and otherwise returns msg.sender (lines 1368-1379). transferFrom, safeTransferFrom, approve and setApprovalForAll use _msgSender, so each act is open by a direct call from the holder. Under EIP-8151 ecrecover returns nothing for a holder with real code, verify() fails and the relayed call reverts; the direct call is unchanged. The owner's setters also use _msgSender and are open to the owner by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify() compares only the ecrecover result with the user (lines 1567-1583); the contract never asks the user's account.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code hash read at the block equals the dossier's.
- Ruled out: a pause of the relayed path: the paused flag is false at the block and gates only mintNft, which uses msg.sender and so is not reached by a relayed call; the collection is minted out at 2,500 of 2,500.
- Ruled out: a rated issue: nothing is locked and no gas amount is fixed; ecrecover is called inline with all gas.
- Ruled out: when the relayed path was last used: not read; the call found in the 90 days to the block was a direct setApprovalForAll.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
