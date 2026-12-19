---
id: lfcnft-304633c6-signed-shortcut-lost
format: 2
title: Lucky Foxes Club accounts with real code lose signed meta-transactions
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for an account with real code; it still acts by calling directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  name: LFCNFT
  code: verified
  code_url: https://etherscan.io/address/0x304633c6f92252a7111d18f1cff6b445b7cc7a31#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d50c978d66e9d6f71aa6663271f068a22db6768'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the token directly, not through a signed meta-transaction, from any account that moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 98
  has: ecrecover(
  says: verify requires the ECDSA recovery of the meta-transaction hash to equal the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 60
  has: address(this).call(
  says: after the check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: ctx
  source: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  file: contracts/ERC721Tradable.sol
  line: 123
  has: return ContextMixin.msgSender();
  says: _msgSender() reads the appended user in a relayed call and is msg.sender otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers check _msgSender(), so the holder can also call directly
  for:
  - action
  - justification
  - what
- id: onlyowner
  source: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: require(owner() == _msgSender()
  says: owner functions check _msgSender(), open to the owner's direct call
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: sale
  call: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  fn: isSaleActive()(bool)
  is: 'false'
  says: the sale is off at the block
  for:
  - what
- id: supply
  call: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token is minted
  for:
  - what
- id: holder
  call: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  fn: ownerOf(uint256)(address)
  args:
  - '200'
  is: '0x1d50c978d66e9d6f71aa6663271f068a22db6768'
  says: the owner holds the one token
  for:
  - notes
- id: owner
  call: '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
  fn: owner()(address)
  is: '0x1d50c978d66e9d6f71aa6663271f068a22db6768'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x1d50c978d66e9d6f71aa6663271f068a22db6768'
  is: delegation
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: owner-live
  nonce: '0x1d50c978d66e9d6f71aa6663271f068a22db6768'
  min: 338
  says: the owner has sent transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x304633c6f92252a7111d18f1cff6b445b7cc7a31'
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
- who: r-304633c6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL (was LOW); LFC NFT, executeMetaTransaction recovers the named user,
    every relayed act also callable directly, no ERC-1271; relay live; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: executeMetaTransaction (NativeMetaTransaction.sol:46,97-103) needs ecrecover == user; ERC721Tradable.sol:123 _msgSender() keeps transfers and onlyOwner open by direct call; no 1271, no guard, no duplicate."
  claims: "fda307dc2bbe4e990b736ce8bc2c5b0b7fb13db454973409ebdc752a800f8bb5"
related: []
---

## What happens

This NFT collection runs a call for a user when its ECDSA signature recovers to the address named in it. An account that takes real code can no longer sign these; an EIP-7702 delegation keeps working, and every relayed act stays open by direct call. The sale is off and one token is minted.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x304633c6f92252a7111d18f1cff6b445b7cc7a31#code) requires ecrecover to equal the user, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 32-66) requires verify(userAddress, ...) (line 46): signer != 0 (line 95) and signer == ecrecover of the EIP-712 hash of nonce, from and functionSignature (lines 97-103). It bumps the user's nonce and calls address(this) with the user's address appended (line 60). ERC721Tradable overrides _msgSender() to ContextMixin.msgSender() (line 123), which reads the appended address when msg.sender is the contract (ContentMixin.sol line 10). So transfers, approvals, burns (ERC721.sol 116, 136-139, 158, 183; ERC721Burnable 22) and onlyOwner setters (Ownable.sol 42) can be relayed. Each of these also works when the holder calls directly: _msgSender() is then msg.sender. The relay has no guard besides the signer and its nonce, so it is live. mint and mintReserved use msg.sender, not the relay. At the block the sale is off (isSaleActive false, owner can flip it), one token (id 200) is minted and held by the owner 0x1d50c978d66e9d6f71aa6663271f068a22db6768, which has an EIP-7702 delegation and 338 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify compares ecrecover with the user directly (line 97), and the code holds no isValidSignature selector.
- Ruled out: a fixed gas amount: ecrecover is a Solidity call forwarding all gas.
- Ruled out: a signature re-checked later: the signature is checked in the same call that uses it.
- Ruled out: an unused address: owner is set and live, the name and domain separator are set, one token is minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
