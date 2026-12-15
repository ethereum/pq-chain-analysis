---
id: burglarcats-ba0845c4-signed-shortcut-lost
format: 2
title: BurglarCats holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and the same transfers and approvals stay open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  name: BurglarCats
  code: verified
  code_url: https://etherscan.io/address/0xba0845c428cdc54b7afe3a2dd216755738655612#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa5a5f451c8cc4f789f9115b284e45c29fae929d1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to transfer and approve by direct calls once their accounts take real code; signed relayed
  calls stop.
evidence_level: source
checks:
- id: name
  call: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  fn: name()(string)
  is: BurglarCats
  says: the collection's name is BurglarCats
  for:
  - what
- id: selector
  selector: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry is in the deployed code
  for:
  - what
- id: recover
  source: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 106
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended address
  for:
  - what
- id: override
  source: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  file: contracts/ERC721Tradable.sol
  line: 121
  has: return ContextMixin.msgSender();
  says: the token uses that sender for _msgSender
  for:
  - what
- id: direct-sender
  source: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call is attributed to its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Burnable.sol'
  line: 22
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: burn acts for _msgSender
  for:
  - what
- id: no-1271
  bytecode: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: domain
  call: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  fn: getDomainSeperator()(bytes32)
  is: '0x9d35ba7af0cb6f0e65fd0482280f497dbd73cb84a7b3147caf94b6174c511039'
  says: the EIP-712 domain is set, so signatures verify here
  for:
  - what
- id: supply
  call: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  fn: totalSupply()(uint256)
  is: '495'
  says: 495 tokens exist at the block
  for:
  - what
- id: sale
  call: '0xba0845c428cdc54b7afe3a2dd216755738655612'
  fn: isSaleActive()(bool)
  is: 'false'
  says: the public sale is off at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ba0845c4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenSea meta-transaction relay is ECDSA-only; every act has a direct path; no party relies on
    a signed relay: INFORMATIONAL notice, refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: executeMetaTransaction (NativeMetaTransaction.sol:98-106) needs ecrecover == userAddress with no ERC-1271; direct transferFrom/approve act for msg.sender via ContentMixin.sol:22. This is PQ-19."
  claims: "1bdf6661f3c169bbf41e53df5dbc88de2e0cfa64093093e16e8d55ebf1be99cb"
related: []
---

## What happens

BurglarCats is an NFT whose holders can transfer, approve or burn tokens by a relayed call they sign with ECDSA. A holder whose account takes real code loses that call; direct calls keep working, and an EIP-7702 delegation still signs. The path is open: 495 tokens exist. The public sale is off.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xba0845c428cdc54b7afe3a2dd216755738655612#code) runs a call for the address that ecrecover returns from the signature, and has no ERC-1271 path.
- [transferFrom, approve and setApprovalForAll](https://etherscan.io/address/0xba0845c428cdc54b7afe3a2dd216755738655612#code) take the direct caller when the call does not come from the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 35-69) requires verify(userAddress, ...) (91-107: signer != 0 and signer == ecrecover of the EIP-712 hash under the contract's domain separator), bumps nonces[userAddress], then calls the contract itself with functionSignature ++ userAddress. ERC721Tradable overrides _msgSender with ContextMixin.msgSender (line 121), which returns the appended address when msg.sender is the contract (ContentMixin.sol 11) and msg.sender otherwise (line 22). So approve, setApprovalForAll, transferFrom, burn and the onlyOwner functions act for the signer in a relayed call and for the direct caller otherwise. Token transfers have no pause. mint() pays to msg.sender and needs msg.value, so it is not usable through the relay; the sale is off (isSaleActive false), and the owner 0xa5a5f451, an account without code, can turn it on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds no 1626ba7e selector; verify compares only with ecrecover.
- Ruled out: a gas problem: the recovery is a plain ecrecover with all gas forwarded.
- Ruled out: an unused address: the contract is not a proxy, has its own domain separator, and 495 tokens exist at the block.
- Ruled out: a stored operator key: the recovered address is compared only with the userAddress argument, never with a stored signer, so no key rotation applies.
- Ruled out: a signed mint: mint() uses msg.sender and msg.value directly, with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
