---
id: xy-3ca53be2-signed-shortcut-lost
format: 2
title: X,Y Coordinates NFT relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay path stops for a holder whose account takes real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  name: XY
  code: verified
  code_url: https://etherscan.io/address/0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3ca71f5d505937959893cdefd2704f062e14833'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Tell holders that relayed calls fail once their accounts take real code, and that direct transfers and approvals
  still work.
evidence_level: source
checks:
- id: exec
  source: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the contract has a relay entry point for signed calls
  for:
  - evidence-1
  - what
- id: verify
  source: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify requires the named user to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender-self
  source: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended user
  for:
  - justification
  - what
- id: sender-direct
  source: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call is attributed to its direct sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the caller, so the holder can transfer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  fn: totalSupply()(uint256)
  is: '16384'
  says: all 128 x 128 coordinates are minted, so claim can mint nothing more
  for:
  - what
- id: grid
  source: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  file: contracts/XY.sol
  line: 60
  has: require(tokenId > 0 && tokenId <= SafeMath.mul(WIDTH, HEIGHT)
  says: claim accepts token ids only up to WIDTH x HEIGHT (128 x 128 = 16,384)
  for:
  - what
- id: dims
  source: '0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413'
  file: contracts/XY.sol
  lines:
  - 11
  - 12
  has: uint256 constant HEIGHT = 128;
  says: the grid is 128 by 128
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-3ca53be2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: X,Y Coordinates NFT: executeMetaTransaction checks the user with ECDSA only, so a holder whose
    account takes real code loses the relay while direct calls do the same transfers and approvals. PQ-19, INFORMATIONAL
    from LOW. All 16,384 tokens are claimed; the owner can only change the contract URI; not upgradeable. Refuter
    agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction verifies ecrecover==user then appends it; _msgSender is overridden by ContextMixin; transfers and approvals work directly"
  claims: "44ec9c16af305ad5daaafc01aab1c9d8d2a5a0e0d95dea5a82a0ccc976c27e0c"
related: []
---

## What happens

This X,Y Coordinates NFT lets a relayer run its functions for a holder whose ECDSA signature names them. All 16,384 tokens are claimed, so the relay now serves transfers and approvals. A holder whose account takes real code loses the relay; direct calls still work, as does an EIP-7702 delegation.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413#code) accepts a call only when ecrecover returns the user it names, then runs it as that user.
- [transferFrom](https://etherscan.io/address/0x3ca53be299c765cdc66cc1723f8b3eefb3aaa413#code) checks the caller, which is the direct sender when the call does not come through the relay.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction with the user's nonce, requires verify(), which compares ecrecover of the EIP-712 hash with userAddress (lines 89-105), then calls address(this) with the function data and userAddress appended. ContextMixin.msgSender (lines 11-22) returns the appended address when msg.sender is the contract itself, else msg.sender; ERC721Tradable overrides _msgSender with it (line 66). ERC721 transferFrom, safeTransferFrom, approve and setApprovalForAll check _msgSender, so a holder calling directly does the same act. claim mints to _msgSender, but totalSupply is 16,384 = 128 x 128, so every token is claimed. Under EIP-8151 a holder whose account has real code makes ecrecover return zero, verify fails, and only the relay is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the verified source has no isValidSignature.
- Ruled out: a gas limit on the recovery: verify calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a signature that another party holds and acts on later: the relay executes at once and consumes the nonce, so nothing is rechecked.
- Ruled out: the 0.01 WETH the address holds: no function moves tokens out; it is not tied to this path, and whose it is was not established.
- Ruled out: the owner (0xe3ca71f5d505937959893cdefd2704f062e14833) can only change the contract URI; it has no power over holders' tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
