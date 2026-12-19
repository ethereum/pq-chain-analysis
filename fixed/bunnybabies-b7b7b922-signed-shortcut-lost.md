---
id: bunnybabies-b7b7b922-signed-shortcut-lost
format: 2
title: BunnyBabies holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves its own account to real code; it then loses the relayed call, not
  the token.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  name: BunnyBabies
  code: verified
  code_url: https://etherscan.io/address/0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73d7dd5832726fd24af1c18f2002852bd677fa5f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders to transfer by a direct call before their accounts take real code, or add an ERC-1271 check
  to the relay.
evidence_level: source
checks:
- id: code
  code: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  is: contract
  bytes: 8645
  says: the address holds 8,645 bytes of its own runtime code
  for:
  - notes
- id: impl
  storage: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: erc721
  source: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  file: contracts/ERC721Tradable.sol
  line: 27
  has: abstract contract ERC721Tradable is ERC721, ContextMixin, NativeMetaTransaction, Ownable {
  says: the collection is an ERC-721 token with the meta-transaction mixin
  for:
  - what
- id: sel-relay
  selector: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the meta-transaction relay entry
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: return signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
  says: the relay recovers the signer with ecrecover and compares it with the signer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require-verify
  source: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction refuses the call unless the signature verifies for userAddress
  for:
  - evidence-1
  - what
- id: relay
  source: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call is made by the contract itself, with the user's address appended
  for:
  - what
- id: nonce
  source: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 52
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: each accepted meta-transaction uses up one nonce of the user
  for:
  - notes
- id: msgsender
  source: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: if (msg.sender == address(this)) {
  says: a relayed call reads the user from the end of calldata, a direct call reads msg.sender
  for:
  - what
- id: direct
  source: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom moves the caller's own token, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 117
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve and setApprovalForAll also act for the caller, directly or through the relay
  for:
  - notes
- id: no-1271
  selector: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature entry
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  selector: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature entry
  for:
  - evidence-3
  - what
- id: name
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  fn: name()(string)
  is: Bunny Babies
  says: the token answers name() as Bunny Babies
  for:
  - notes
- id: supply
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  fn: totalSupply()(uint256)
  is: '1109'
  says: 1,109 tokens exist at the block
  for:
  - what
- id: owner
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  fn: owner()(address)
  is: '0x73d7dd5832726fd24af1c18f2002852bd677fa5f'
  says: the owner is one address
  for:
  - notes
- id: domain
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  fn: getDomainSeperator()(bytes32)
  is: '0x33606e734e5e13a7366637e90e6fd5b7b57004c4af5f17d377841ecc9fe5a6f9'
  says: the EIP-712 domain separator is set at the block
  for:
  - notes
- id: nonce-zero
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  fn: getNonce(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: '0'
  says: the test signer's meta-transaction nonce is 0 at the block
  for:
  - notes
- id: relay-ok
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  data: '0x0c53c51c0000000000000000000000007E5F4552091A69125d5DfCb7b8C2659029395Bdf00000000000000000000000000000000000000000000000000000000000000a0c43fa2a087c1da19208378ce6ed83db1fbe6c7ff1e36f439c3de1ef4cef2fa865d62df68ac0aba28a5d7a16b29a709c014f16e9ea37c93eee0c110d06b619225000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000006423b872dd00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Function call not successful
  says: a transfer signed by the user and relayed by another account passes the signature check and runs
  for:
  - evidence-1
- id: relay-wrong
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  data: '0x0c53c51c000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a0c43fa2a087c1da19208378ce6ed83db1fbe6c7ff1e36f439c3de1ef4cef2fa865d62df68ac0aba28a5d7a16b29a709c014f16e9ea37c93eee0c110d06b619225000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000006423b872dd00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Signer and signature do not match
  says: the same signature under another user is refused
  for:
  - evidence-1
  - what
- id: relay-badsig
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  data: '0x0c53c51c0000000000000000000000007E5F4552091A69125d5DfCb7b8C2659029395Bdf00000000000000000000000000000000000000000000000000000000000000a011111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000006423b872dd00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Signer and signature do not match
  says: a signature that does not recover the user is refused
  for:
  - notes
- id: direct-owner
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  data: '0x23b872dd000000000000000000000000E3e38bd3e1DB1BC531a7dA614d6Ea2bb5c810000000000000000000000000000000000000000000000000000000000000000dEaD0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xE3e38bd3e1DB1BC531a7dA614d6Ea2bb5c810000'
  is: 0x
  says: the token's owner moves it by calling transferFrom directly, with no signature
  for:
  - evidence-2
  - what
- id: direct-stranger
  call: '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  data: '0x23b872dd000000000000000000000000E3e38bd3e1DB1BC531a7dA614d6Ea2bb5c810000000000000000000000000000000000000000000000000000000000000000dEaD0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'ERC721: transfer caller is not owner nor approved'
  says: another account cannot move the token
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de'
  is: '0'
  says: the collection holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BunnyBabies is an ERC-721 collection with OpenSea''s NativeMetaTransaction relay: a holder moves
    a token by signing a meta-transaction that anyone relays, or by calling transferFrom directly. The relay recovers
    the user named in the call with ecrecover and makes the inner call as that user, with neither ERC-1271 selector
    in the code, so a holder whose account takes real code loses the relayed path and an EIP-7702 delegation keeps
    it; the direct call still works and nothing is locked. A migration notice, INFORMATIONAL under PQ-19. The refuter
    agreed and proved a relayed transfer of the user''s own token end to end; its one note was that the card''s
    relay check shows the signature passing rather than the transfer running, so the Evidence bullet now says that.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The corrected card holds at block 26,438,999: BunnyBabies runs OpenSea's NativeMetaTransaction relay on an ERC-721, where executeMetaTransaction recovers the user named in the call over the EIP-712 digest and makes the inner call as that user, with neither ERC-1271 selector in the code; the direct transferFrom works for the owner and is refused to a stranger."
  claims: "28317bba5d7092fc9e5713bc64b51dd5ebee5f4dc2632843013178a5b36578b2"
related: []
---

## What happens

BunnyBabies is an ERC-721 collection: a holder moves a token by signing a meta-transaction that anyone relays, or by calling directly. A holder whose account takes real code loses the relayed path; an EIP-7702 delegation keeps working. The direct call still works and nothing is locked.

## Evidence

- [The relay](https://etherscan.io/address/0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de#code) recovers the user named in the call; a transfer relayed for that user passes its signature check, and another user's name is refused.
- [transferFrom](https://etherscan.io/address/0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de#code) moves the caller's own token with no signature, and a stranger's call is refused.
- [The collection](https://etherscan.io/address/0xb7b7b9227ed0ad609ea4d02d2c6b333b60dab0de#code) has no ERC-1271 entry, so a holder whose account takes real code is never asked another way.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol lines 33-67) builds MetaTransaction(nonces[userAddress], userAddress, functionSignature) and requires verify(userAddress, ...) (lines 46-49); verify (lines 89-105) recovers ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS) and returns whether it equals the signer, which is the userAddress named in the call. The nonce is then incremented (line 52) and the contract calls itself with abi.encodePacked(functionSignature, userAddress) (lines 61-63); ContextMixin.msgSender() (ContentMixin.sol lines 6-25) returns the appended userAddress when msg.sender is the contract, and msg.sender otherwise. So transferFrom (ERC721.sol line 156), approve (line 117) and setApprovalForAll (line 137) act for the same user whether the call is relayed or direct. The domain separator is set in the constructor through _initializeEIP712(_name) and reads back nonzero at the block. Neither isValidSignature selector is in the code. The address is not a proxy; the study's family holds this one address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the runtime code, so a holder whose account takes real code is never asked another way.
- Ruled out: A fixed gas amount: the recovery is the ecrecover builtin inside verify, not a low-level call given a constant amount of gas.
- Ruled out: A signature another party relied on earlier: the meta-transaction signature is checked in the same call that uses it, so no party acted on it before.
- Ruled out: A closed path: the relay runs at the block, as the accepted-signature check shows, and the code has no pause entry (paused() reverts).
- Ruled out: A proxy or an implementation used alone: the EIP-1967 implementation slot is empty and the address holds its own 8,645 bytes of runtime code.
- Ruled out: Another address running this code: the study's family holds this one address.
- Ruled out: A token permit: this is an ERC-721 collection with no permit, and the signed path here is the meta-transaction relay.
- Ruled out: The owner's mint: mintTo is onlyOwner, so it is not a holder's act and is not this card's subject.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
