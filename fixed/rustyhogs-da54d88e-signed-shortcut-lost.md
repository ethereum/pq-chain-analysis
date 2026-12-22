---
id: rustyhogs-da54d88e-signed-shortcut-lost
format: 2
title: RustyHogs meta-transactions stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder moves its account to real code, and it can still call directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  name: RustyHogs
  code: verified
  code_url: https://etherscan.io/address/0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9#code
  copies: 2
  family: 62994073ee91fff0388aaaa31623dce2
  upgradeable: 'no'
  admin: '0x2e1f3e424c37aeebeece674e5f198367134c2f92'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to send transfers and approvals directly; an EIP-7702
  delegation keeps the relay.
evidence_level: source
checks:
- id: ecdsa
  source: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 105
  has: signer == ecrecover(
  says: verify recovers the signer with ecrecover and asks nothing else
  for:
  - evidence-1
  - justification
  - what
- id: named
  source: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relayed call must carry a signature whose recovery is the holder the call names
  for:
  - evidence-1
  - what
- id: relay
  source: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs the user's chosen function on the contract with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  file: contracts/ERC721Tradable.sol
  line: 101
  has: return ContextMixin.msgSender();
  says: functions take the appended address as the caller on a relayed call, else the real caller
  for:
  - evidence-2
- id: transfer
  source: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token on the caller's own ownership or approval, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  call: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - true
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a plain address calls setApprovalForAll directly, with no signature
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  fn: totalSupply()(uint256)
  is: '100'
  says: 100 tokens of the collection exist at the block
  for:
  - evidence-3
  - what
- id: own-balance
  call: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  is: '0'
  says: the contract holds none of its own tokens; the 100 belong to their owners
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  is: '0'
  says: the contract holds no ether
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  fn: owner()(address)
  is: '0x2e1f3e424c37aeebeece674e5f198367134c2f92'
  says: the owner that can mint more tokens
  for:
  - notes
- id: owner-code
  code: '0x2e1f3e424c37aeebeece674e5f198367134c2f92'
  is: contract
  says: the owner is a contract, not a key that signs
  for:
  - notes
- id: registry
  storage: '0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9'
  slot: '0xb'
  is: '0xa5409ec958c83c3f309868babaca7c86dcb077c1'
  says: the constructor pinned this proxy registry, whose listed proxies may trade without a signature
  for:
  - notes
- id: owner-root
  call: '0x2e1f3e424c37aeebeece674e5f198367134c2f92'
  fn: owner()(address)
  is: '0x8e8b284e2a582ca3b49eccfc7b548436ce9bccca'
  says: the owner contract has its own owner
  for:
  - notes
- id: root-code
  code: '0x8e8b284e2a582ca3b49eccfc7b548436ce9bccca'
  is: empty
  says: that owner is a plain address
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
- who: r-da54d88e-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RustyHogs, an ERC721 collection with a NativeMetaTransaction relay: the relay recovers the signature
    with the ecrecover precompile and requires it to return the holder the call names, with no ERC-1271 branch in
    the 7,723-byte runtime code, so a holder whose account takes real code loses the relay while transferFrom, approve
    and setApprovalForAll still work by direct call (both refuters simulated the direct path at the block). PQ-19
    INFORMATIONAL, impact liveness: the contract holds no ether and none of its 100 tokens, which belong to their
    owners, so nothing breaks until a holder migrates unprepared; a contract owner (whose own owner is a plain address)
    can only mint directly, and the pinned proxy registry gives a signature-free approval path. Action: holders
    who move their accounts to real code send transfers and approvals directly; an EIP-7702 delegation keeps the
    relay. No corrections: author and both refuters agreed unchanged; verify accepted.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: verify recovers the relayed signature with the ecrecover precompile and requires it to equal the named holder (ecdsa, named), the relayed call runs as that holder through the appended address (relay, sender), and the same transfers and approvals go through by direct call (transfer, direct). The no-ERC-1271 absence was confirmed by both refuters against the 7,723-byte runtime code. Holdings are exact: 100 tokens owned by their holders, none held by the contract, no ether (supply, own-balance, eth). The owner chain (a contract whose own owner is a plain address) and the pinned proxy registry are read on chain (owner, owner-code, registry, owner-root, root-code). INFORMATIONAL PQ-19, impact liveness, fits: nothing breaks until a holder itself moves its account to real code, and the direct calls stay."
  claims: "709908e77c8850b2350d949e06dcf55253ddd8611c5ade34abf681b88bc0672d"
related: []
---

## What happens

An NFT collection holding no ether; its 100 tokens belong to their owners. Its relay acts for a holder on their signature. A holder's account with real code stops verifying, so the relay reverts; an EIP-7702 delegation keeps working. The same acts can be sent directly, so nothing is locked.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9#code) requires ecrecover to return the holder named, and calls the contract as that holder.
- [transferFrom](https://etherscan.io/address/0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9#code) checks only the caller's ownership or approval; the same call can be sent directly, with no signature.
- [The contract](https://etherscan.io/address/0xda54d88ecb506cba5fb3e9bc8314bcccc62ea0e9) holds no ether and none of its 100 tokens; they belong to their owners.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-66) hashes the user's nonce, their address and the call data under the contract's EIP-712 domain, and verify (lines 89-105) requires the recovered address to equal the userAddress argument; there is no ERC-1271 branch. On success it calls the contract itself with userAddress appended (lines 61-63), and _msgSender (ERC721Tradable.sol, lines 95-102, via ContentMixin) reads that appended address when the caller is the contract, else the real caller. transferFrom, safeTransferFrom, approve and setApprovalForAll (ERC721.sol) and the owner check behind mintTo (Ownable.sol, lines 42-45) go through _msgSender, and each is public, so the same user can call each directly, where _msgSender falls back to msg.sender. isApprovedForAll (ERC721Tradable.sol, lines 77-90) also returns true for the proxy that the registry pinned at construction lists for the owner (storage slot 0xb: 0xa5409ec958c83c3f309868babaca7c86dcb077c1), an approval path without any signature. Under EIP-8151 ecrecover returns nothing when the recovered account holds real code, so verify returns false and executeMetaTransaction reverts with 'Signer and signature do not match'; an EIP-7702 delegation still recovers. The owner is a contract whose own owner() is a plain address; a contract owner has no key to sign a relayed call with, so it can only mint directly. The relay carries no value and the contract holds no ether.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verify compares ecrecover's result with the named holder and asks nothing else (lines 96-105).
- Ruled out: no use at all: 100 tokens exist at the block and none is held by the contract itself; the study's activity read shows no transaction called the contract in the 90 days to it, so the notice is quiet, not the path closed - the owner can still mint.
- Ruled out: a break with nobody migrating: the recovery is a plain ecrecover call with all remaining gas, and the dossier lists no replay for this code.
- Ruled out: value at stake: the contract holds no ether and none of its own tokens; the tool read no priced tokens either, so the notice is about the holders' tokens, not funds the contract holds.
- Ruled out: a fixed-gas recovery: the precompile is called from Solidity with no gas constant beside it, so this is not a fixed-gas row.
- Ruled out: an owner-side loss: the owner is a contract with no signing key, so it never had the relayed path; mintTo by direct call is untouched.
- Ruled out: the second address that runs this code: the dossier's leads name no copy, so this card is this address alone, its own owner, registry and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
