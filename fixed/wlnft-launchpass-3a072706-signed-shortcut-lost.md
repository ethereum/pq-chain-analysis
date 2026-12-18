---
id: wlnft-launchpass-3a072706-signed-shortcut-lost
format: 2
title: WLNFT LaunchPass relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay is lost for an account with real code; the same functions stay open by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  name: WLNFT_LaunchPass
  code: verified
  code_url: https://etherscan.io/address/0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7dbf304559293bdccac7cb18cb69375719b5e1cc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the contract directly, not by signed meta-transaction, once your account takes real code.
evidence_level: source
checks:
- id: relay
  source: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 67
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction checks the signature then calls the contract itself with the user's address appended
  for:
  - action
  - evidence-1
  - what
- id: ecdsa
  source: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify requires the named user to equal the ECDSA-recovered signer, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: the appended user is taken as sender only when the contract calls itself
  for:
  - evidence-2
  - justification
  - what
- id: direct
  source: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  file: contracts/ERC721Tradable.sol
  line: 99
  has: return ContextMixin.msgSender();
  says: _msgSender is the direct caller unless relayed, so every function also takes a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flip
  source: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  file: contracts/WLNFT_LaunchPass.sol
  lines:
  - 51
  - 53
  has: saleIsActive = !saleIsActive;
  says: the owner can switch the sale on or off
  for:
  - what
- id: supply
  call: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token has been minted at the block
  for:
  - what
- id: sale
  call: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  fn: saleIsActive()(bool)
  args: []
  is: 'false'
  says: the public sale is off at the block
  for:
  - what
- id: owner
  call: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  fn: owner()(address)
  args: []
  is: '0x7dbf304559293bdccac7cb18cb69375719b5e1cc'
  says: the owner is set at the block
  for:
  - what
- id: owner-eoa
  code: '0x7dbf304559293bdccac7cb18cb69375719b5e1cc'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-live
  nonce: '0x7dbf304559293bdccac7cb18cb69375719b5e1cc'
  is: 273
  says: the owner account has sent 273 transactions
  for:
  - what
- id: no-proxy
  storage: '0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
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
- who: r-3a0727061, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WLNFT launch pass: executeMetaTransaction accepts only an ECDSA signature, every function still accepts
    a direct call: PQ-19 INFORMATIONAL notice (re-rated from the study''s LOW, as a migration notice). Dormant:
    nothing minted, sale off, the owner can turn it on. Refuter agreed; it noted mint() reads msg.sender, which
    does not change the notice. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires userAddress == ecrecover with no ERC-1271 branch (NativeMetaTransaction.sol:89-105); _msgSender falls back to msg.sender (ContentMixin.sol:11, ERC721Tradable.sol:99)"
  claims: "0ec1260381e80836889d4f09df583084caae21bd388882b8310803b0c6a13994"
related: []
---

## What happens

This NFT contract lets anyone relay a call for a user who signed it with ECDSA, and runs it as that user. An account that takes real code loses this relay; direct calls keep working, as does an EIP-7702 delegation. No token is minted and the sale is off; the owner can turn it on.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf#code) requires the user named in the call to equal the ECDSA-recovered signer.
- [Owner and token functions](https://etherscan.io/address/0x3a07270606e1f410e9cff1ca7eaa0b16eb58efbf#code) read the caller through _msgSender, which is the direct sender unless the call is relayed.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol lines 33-67) builds a MetaTransaction with the user's nonce, requires verify(): the user is nonzero and equals ecrecover of the EIP-712 hash (lines 89-105), bumps the nonce and calls the contract itself with the user's address appended. ContextMixin.msgSender (line 11) takes that appended address when the caller is the contract itself, else msg.sender; ERC721Tradable overrides _msgSender with it (line 99), so Ownable's onlyOwner and ERC721 transfer and approval checks accept either a relayed or a direct call. mint uses msg.sender and msg.value, so it is reached directly in practice. At the block totalSupply is 0, saleIsActive is false, and the owner is an account without code (273 transactions) that can call flipSaleState.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify (lines 89-105) only compares with ecrecover, there is no code branch.
- Ruled out: a proxy or copies: the EIP-1967 implementation slot is empty, and the study's tables list no address running this code at the block.
- Ruled out: a closed path: the relay has no pause or flag; the sale flag is off, but the owner can flip it and setApprovalForAll is reachable by relay today.
- Ruled out: a rated issue: no fixed gas is given to the precompile (Solidity ecrecover forwards all gas), and no signature is rechecked later on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
