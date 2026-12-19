---
id: okaydognft-954b2d8e-signed-shortcut-lost
format: 2
title: Okay Dog NFT users whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the relayed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  name: OkaydogNft
  code: verified
  code_url: https://etherscan.io/address/0x954b2d8e33251a234926a705f68e5e4c9355d7df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01ce1d8f7ad99815c3d231826008c98276562ec5'
value:
  usd: 27
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell users that relayed calls stop once their account takes real code; calling the same function directly
  keeps working.
evidence_level: source
checks:
- id: exec-fn
  source: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  file: OkaydogNft.sol
  line: 385
  has: function executeMetaTransaction(
  says: the relayed-call entry point
  for:
  - evidence-1
  - what
- id: recover
  source: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  file: OkaydogNft.sol
  lines:
  - 448
  - 456
  has: signer ==
  says: verify requires the named user to equal the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  file: OkaydogNft.sol
  line: 413
  has: address(this).call(
  says: the relayed call is a call of the contract to itself with the user appended
  for:
  - what
- id: ctx-direct
  source: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  file: OkaydogNft.sol
  lines:
  - 13
  - 24
  has: sender = payable(msg.sender);
  says: the sender is the direct caller unless the contract calls itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctx-override
  source: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  file: OkaydogNft.sol
  line: 1714
  has: return ContextMixin.msgSender();
  says: _msgSender used by the ERC-721 functions is that sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  file: OkaydogNft.sol
  line: 1324
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the caller as _msgSender
  for:
  - action
  - evidence-2
  - what
- id: mint-sender
  source: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  file: OkaydogNft.sol
  line: 1754
  has: address sender = msgSender();
  says: mint takes the sender from the same context
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  file: OkaydogNft.sol
  lines:
  - 1817
  - 1818
  has: 'msg.sender.call{value : address(this).balance}'
  says: withdraw sends the whole balance to the owner
  for:
  - whose
- id: owner
  call: '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  fn: owner()(address)
  is: '0x01CE1D8F7Ad99815c3D231826008C98276562ec5'
  says: the owner at the block
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x954b2d8e33251a234926a705f68e5e4c9355d7df'
  is: '15000000000000000'
  says: the contract holds 0.015 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-954b2d8e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OkayDog NFT (verified): executeMetaTransaction checks the user''s ECDSA signature (ecrecover
    only, no ERC-1271) and calls the contract with the user''s address appended, which msgSender() reads (lines
    13-24, 413-415) for transfer, approve and mint; the same acts stay open by direct call. LOW -> INFORMATIONAL
    PQ-19. Mint open (367 of 10,000); the 0.015 ETH is the operator''s (withdraw pays the owner). The refuter agrees;
    no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the relay ECDSA check with no ERC-1271 path, msgSender reading the appended user for transfer, approve and mint, and the direct calls. PQ-19 INFORMATIONAL fits."
  claims: "ed4156ac2c50da0e67d4d0918214e230c487971753675d3bb1d744f7e87ea4d0"
related: []
---

## What happens

Okay Dog NFT lets a user transfer, approve or mint through a relayed call signed with ECDSA, or by calling the same function directly. A user whose account moves to real code loses only the relayed way; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x954b2d8e33251a234926a705f68e5e4c9355d7df#code) requires the ECDSA-recovered address to equal the user named in the call; it never asks the account's code.
- [The sender](https://etherscan.io/address/0x954b2d8e33251a234926a705f68e5e4c9355d7df#code) is the direct caller unless the contract calls itself, so transfers, approvals and mint stay open by a direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 385-419) builds a MetaTransaction with the user's nonce, requires verify (lines 441-460): signer non-zero and equal to ecrecover of the EIP-712 hash, then calls the contract itself with the user's address appended (line 413). ContextMixin.msgSender (lines 8-27) reads that appended address only when msg.sender is the contract itself, else returns msg.sender; ERC721Tradable overrides _msgSender with it (line 1714), and approve, setApprovalForAll, transferFrom, safeTransferFrom and onlyOwner use _msgSender, while mint reads msgSender (line 1754). Every relayed act is therefore also a direct call of the user. At the block the owner is an EOA (nonce 251), 367 of 10,000 tokens are minted, the price is 0.003 ETH and the contract holds 0.015 ETH of mint proceeds, which withdraw sends to the owner (lines 1817-1818).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 441-460) and the bytecode holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a gas amount fixed in code: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a signature another party holds and acts on later: a relayed call executes at once and the user can always call directly, so nothing is rechecked later.
- Ruled out: whether the relayed path was ever used: MetaTransactionExecuted logs over the contract's life could not be read (the node allows 2,000-block ranges); the notice does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
