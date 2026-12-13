---
id: rocknftcollectionholder-f06b509e-signed-shortcut-lost
format: 2
title: Rock NFT relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop, and only for a user who moves to real code; direct calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  name: RockNFTCollectionHolder
  code: verified
  code_url: https://etherscan.io/address/0xf06b509ebb73c691499a80c26b2f9a0eeadedd90#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25ba272695b064f33b843c32834f847255ff25dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell users who plan to move their accounts to real code to call this contract directly instead of signing
  meta-transactions.
evidence_level: source
checks:
- id: entry
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  line: 31
  has: function executeMetaTransaction(
  says: the relayed entry point is a public function of this contract
  for:
  - evidence-1
- id: verify
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  line: 45
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature to verify for the user named in the call
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 97
  has: ecrecover(
  says: verify compares the user with the address ecrecover returns, with no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  line: 94
  has: require(signer != address(0), "IN_SIGNER");
  says: the user must be non-zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: relay
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  line: 60
  has: abi.encodePacked(functionSignature, userAddress)
  says: on a match the contract calls itself with the user's address appended
  for:
  - what
- id: relayed
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: the appended user is read only when the contract calls itself
  for:
  - evidence-2
  - what
- id: direct
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: on any other call the sender is the caller itself, so the same functions take a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/ERC1155TradableForRock.sol
  line: 312
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender, used by the ERC-1155 functions and the role checks, is msgSender
  for:
  - action
  - evidence-2
- id: domain
  source: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  file: contracts/utils/ERC1155TradableForRock.sol
  line: 100
  has: _initializeEIP712(name);
  says: the signing domain is set in the constructor, so the relayed path needs no initialization
  for:
  - notes
- id: selector
  selector: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed entry point
  for:
  - notes
- id: paused
  call: '0xf06b509ebb73c691499a80c26b2f9a0eeadedd90'
  fn: paused()(bool)
  is: false
  says: ERC-1155 transfers are not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f06b509e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rock NFT collection: meta-transactions run only when ECDSA recovers the named user, and the same
    functions are open to a direct call; not paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice;
    confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction runs only when ECDSA recovers the user (entry, verify, recover); msgSender is the caller on a direct call (direct, override)"
  claims: "809f90319ba517a1f6cc0b5ecf07c989504706c5af926fcf8ba3b984a96243b8"
related: []
---

## What happens

This Rock NFT collection lets a user act through a relayer with an ECDSA-signed meta-transaction, or by calling the same function directly. A user whose account takes real code can no longer sign here; the direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xf06b509ebb73c691499a80c26b2f9a0eeadedd90#code) runs a call for a user only when ECDSA recovers that user's address.
- [msgSender](https://etherscan.io/address/0xf06b509ebb73c691499a80c26b2f9a0eeadedd90#code) takes the caller itself on a direct call, so each relayed function stays open to the user's own call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 31-65) builds the user's message from its nonce, address and call data, and verify (lines 87-103) requires the user address to be non-zero and equal to ecrecover of the EIP-712 hash; the domain separator is set in the constructor (ERC1155TradableForRock.sol, line 100). On a match it bumps the nonce and calls the contract itself with the user's address appended (line 60). msgSender (ContentMixin.sol, lines 6-25), which _msgSender returns (ERC1155TradableForRock.sol, line 312), reads that appended address only when the caller is the contract itself, and otherwise takes msg.sender. So every function that relies on the sender (ERC-1155 transfers and approvals, mintRock, changeZonePrice, changeMetaverseOwner, addZone, the operator and admin functions) can be called directly by the same account. Under EIP-8151, ecrecover returns nothing for an account with real code, which never equals the non-zero user, so only the relayed path stops for that account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify (lines 87-103) has none, and none is needed for the direct path.
- Ruled out: a gas amount fixed in the code: the recovery is Solidity's ecrecover, which forwards the gas it needs; the scan found no fixed gas constant.
- Ruled out: a signature another party already relied on: the meta-transaction is checked in the same call that uses it.
- Ruled out: a replay: the dossier lists no replay and no recovery in the trace window for this code, so the card rests on source.
- Ruled out: the pause flag: it is off at the block, and ERC-1155 transfers check it on both paths alike; a PAUSER_ROLE holder can set it, which does not change the verdict.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
