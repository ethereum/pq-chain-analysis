---
id: barrelx-a7e1ab8e-signed-shortcut-lost
format: 2
title: BarrelX holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay is lost when a holder's account takes real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  name: BarrelX
  code: verified
  code_url: https://etherscan.io/address/0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf55d864462c03cea2230bfb58254d51ee0c3b544'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that signed relayed calls stop once their account takes real code, and to send transfers and
  approvals directly.
evidence_level: source
checks:
- id: recover
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover(
  says: verify accepts a relayed call only when ecrecover returns the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call( abi.encodePacked(functionSignature, userAddress) );
  says: executeMetaTransaction calls the contract itself with the signer's address appended
  for:
  - evidence-1
  - what
- id: mixin-relay
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: contracts/common/ContextMixin.sol
  line: 10
  has: if (msg.sender == address(this)) {
  says: on a call from the contract itself, the sender is taken from the appended address
  for:
  - evidence-1
  - justification
  - what
- id: mixin-direct
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: contracts/common/ContextMixin.sol
  line: 21
  has: sender = payable(msg.sender);
  says: on a direct call, the sender is the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tradable
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: contracts/common/ERC721Tradable.sol
  line: 70
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is the relay-aware sender
  for:
  - evidence-2
  - what
- id: transfer
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for _msgSender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Burnable.sol'
  line: 23
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: burn acts for _msgSender
  for:
  - evidence-2
  - what
- id: pausable
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Pausable.sol'
  line: 31
  has: 'require(!paused(), "ERC721Pausable: token transfer while paused");'
  says: transfers and burns stop while the contract is paused
  for:
  - what
- id: unpause
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: contracts/jupiter/JupiterNFT.sol
  lines:
  - 68
  - 71
  has: function unpause () public { require(operators[msg.sender], "only operators"); _unpause();
  says: operators can unpause
  for:
  - notes
- id: set-operator
  source: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  file: contracts/jupiter/JupiterNFT.sol
  lines:
  - 48
  - 50
  has: function updateOperator(address _operatorAddress, bool _status) public onlyOwner { operators[_operatorAddress]
    = _status;
  says: the owner appoints and removes operators
  for:
  - notes
- id: paused
  call: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  fn: paused()(bool)
  is: false
  says: transfers and burns are not paused at the block
  for:
  - what
- id: supply
  call: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  fn: totalSupply()(uint256)
  is: 119
  says: '119 tokens exist: the collection is in use at this address'
  for:
  - what
- id: no-1271
  bytecode: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7'
  has: 0b135d3f
  absent: true
  says: nor the selector's shifted form
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7e1ab8e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): BarrelX holders whose accounts take real
    code lose signed relayed calls. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:97-104) is ecrecover-only, no 1271 in bytecode; _msgSender falls back to msg.sender (ContextMixin:21) for direct transfers; paused() false"
  claims: "0f67ddbeb9ea04607b62184d4e3cb2fa086fd4959e04c3433c0b6f3d1bbf209c"
related: []
---

## What happens

BarrelX is an NFT whose holders can act by a signed relayed call: it recovers the ECDSA signature and runs the transfer, approval or burn as that holder. A holder whose account takes real code loses this shortcut; direct calls and EIP-7702 delegations keep working. Transfers are not paused.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7#code) runs a call as the named user only if ecrecover returns that user; it never asks ERC-1271.
- [Transfers, approvals and burns](https://etherscan.io/address/0xa7e1ab8ed81f93eac05609c62be3bcd70517ffb7#code) act for the direct caller when not relayed, so a holder can send them itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires userAddress == ecrecover(...) (verify, 89-105), raises the user's nonce and calls the contract itself with userAddress appended (61-63). _msgSender (ERC721Tradable 63-71) returns that appended address when msg.sender is the contract (ContextMixin 10-19), else msg.sender (21). So approve, setApprovalForAll, transferFrom, safeTransferFrom, burn (OpenZeppelin ERC721 and ERC721Burnable) and the owner's onlyOwner functions run for the signer when relayed, and for the caller when called directly. Transfers and burns pass ERC721Pausable's !paused() check (line 31); approvals do not. Operators pause and unpause (JupiterNFT 63-71); the owner appoints operators (48-50). Mint functions use msg.sender, so a relayed mint does not act for the user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: verify (lines 96-104) compares ecrecover's result only; no SignatureChecker is imported, and the bytecode holds neither 0x1626ba7e nor its shifted form.
- Ruled out: A lost act with no direct twin: every relayed act reads _msgSender, which is msg.sender on a direct call, so the holder keeps each act.
- Ruled out: Not in use: the contract was built by its constructor (no proxy, no initializer open to outsiders) and 119 tokens exist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
