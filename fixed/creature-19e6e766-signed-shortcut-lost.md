---
id: creature-19e6e766-signed-shortcut-lost
format: 2
title: Creature holders lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code; the relayed path stops and a direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19e6e766c192607e6c93afe04c4885353742585b'
  name: Creature
  code: verified
  code_url: https://etherscan.io/address/0x19e6e766c192607e6c93afe04c4885353742585b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79888857ca0c1b9b52f23ea444e8c8f5079c9868'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell Creature holders whose accounts will take real code to transfer and approve directly; the relayed path
  stops.
evidence_level: source
checks:
- id: erc721
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: contracts/Creature.sol
  line: 11
  has: contract Creature is ERC721Tradable {
  says: Creature is an ERC-721 token contract
  for:
  - what
- id: supply
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: totalSupply()(uint256)
  is: 12
  says: 12 tokens exist at the block
  for:
  - evidence-3
- id: recover
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover(
  says: verify compares the recovered address with the named signer through ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires a valid signature from the named userAddress
  for:
  - evidence-1
  - what
- id: relay
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the meta-transaction calls this contract with the holder's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 20
  has: if (msg.sender == address(this))
  says: on a self-call the sender is read from the last 20 bytes of calldata
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: contracts/ERC721Tradable.sol
  lines:
  - 91
  - 98
  has: return ContextMixin.msgSender();
  says: _msgSender returns the appended holder on a self-call and msg.sender otherwise
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 151
  - 155
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom is public and takes the caller through _msgSender()
  for:
  - action
  - evidence-2
  - what
- id: approve
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 111
  - 121
  has: require(_msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve is public and checks the caller through _msgSender()
  for:
  - action
  - evidence-2
  - what
- id: direct-transfer
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0xF296178d553C8Ec21A2fBD2c5dDa8CA9ac905A00'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xF296178d553C8Ec21A2fBD2c5dDa8CA9ac905A00'
  is: 0x
  says: token 1's holder transfers it from its own address with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: approve(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xF296178d553C8Ec21A2fBD2c5dDa8CA9ac905A00'
  is: 0x
  says: token 1's holder approves an operator from its own address with no signature
  for:
  - evidence-2
  - what
- id: other-reverts
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0xF296178d553C8Ec21A2fBD2c5dDa8CA9ac905A00'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'ERC721: transfer caller is not owner nor approved'
  says: another account cannot transfer token 1 directly
  for:
  - evidence-2
- id: meta-reverts
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)()
  args:
  - '0xF296178d553C8Ec21A2fBD2c5dDa8CA9ac905A00'
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: Signer and signature do not match
  says: a relayed call with an invalid signature reverts
  for:
  - notes
- id: meta-runs
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x0dD9746810dD840baa944d52C4c1606Ad94A5Fae'
  - '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  - '0x9274ed18fc5463ce5679cc653da406bda1054e6e2f2296824a01acfe07933dbb'
  - '0x26d252c5a186e9578a1a9cb9ee4345f0de1e497196247ce7fe00a08c943d1917'
  - 27
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0x19e6e766c192607e6c93afe04c4885353742585b':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000dd9746810dd840baa944d52c4c1606ad94a5fae'
  is: 0x
  says: with the owner slot set to the signer, a relayer's valid meta-transaction runs transferOwnership as the
    signer
  for:
  - action
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: no-proxy
  storage: '0x19e6e766c192607e6c93afe04c4885353742585b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-upgrade2
  selector: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
- id: owner
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: owner()(address)
  is: '0x79888857ca0c1b9b52f23ea444e8c8f5079c9868'
  says: the contract's owner at the block is this account
  for:
  - notes
- id: owner-code
  code: '0x79888857ca0c1b9b52f23ea444e8c8f5079c9868'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: mintonly
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: contracts/ERC721Tradable.sol
  line: 43
  has: function mintTo(address _to) public onlyOwner
  says: mintTo is the contract's owner-only function
  for:
  - notes
- id: ownable
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: openzeppelin-solidity/contracts/access/Ownable.sol
  lines:
  - 54
  - 66
  has: function renounceOwnership() public virtual onlyOwner
  says: the owner can renounce ownership
  for:
  - notes
- id: ownable2
  source: '0x19e6e766c192607e6c93afe04c4885353742585b'
  file: openzeppelin-solidity/contracts/access/Ownable.sol
  line: 63
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can transfer ownership
  for:
  - notes
- id: token-1
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xF296178d553C8Ec21A2fBD2c5dDa8CA9ac905A00'
  says: token 1 is held by 0xF296178d553C8Ec21A2fBD2c5dDa8CA9ac905A00 at the block
  for:
  - evidence-3
- id: token-2
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x8aF8aA860c0EB95aACBb0B1489B40Ae50885D1c3'
  says: token 2 is held by 0x8aF8aA860c0EB95aACBb0B1489B40Ae50885D1c3 at the block
  for:
  - evidence-3
- id: token-3
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 3
  is: '0x23324ed44904260fE555B18E5Ba95C6030B9227d'
  says: token 3 is held by 0x23324ed44904260fE555B18E5Ba95C6030B9227d at the block
  for:
  - evidence-3
- id: token-4
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 4
  is: '0x2e5e227280B1d5ee28500a9000296C112DC8efc5'
  says: token 4 is held by 0x2e5e227280B1d5ee28500a9000296C112DC8efc5 at the block
  for:
  - evidence-3
- id: token-5
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 5
  is: '0x06Ac1F9f86520225b73EFCe4982c9d9505753251'
  says: token 5 is held by 0x06Ac1F9f86520225b73EFCe4982c9d9505753251 at the block
  for:
  - evidence-3
- id: token-6
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 6
  is: '0xdCf809BBa1d9ee75c6991f1E2974163cF2555418'
  says: token 6 is held by 0xdCf809BBa1d9ee75c6991f1E2974163cF2555418 at the block
  for:
  - evidence-3
- id: token-7
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 7
  is: '0xc8cDe7Eb1a9eE36f8f760dD308cA94f6c6Fb88aB'
  says: token 7 is held by 0xc8cDe7Eb1a9eE36f8f760dD308cA94f6c6Fb88aB at the block
  for:
  - evidence-3
- id: token-8
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 8
  is: '0x9da1F81dE0Cd6D25657714270a29BAB9A34905Ff'
  says: token 8 is held by 0x9da1F81dE0Cd6D25657714270a29BAB9A34905Ff at the block
  for:
  - evidence-3
- id: token-9
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 9
  is: '0xdCf809BBa1d9ee75c6991f1E2974163cF2555418'
  says: token 9 is held by 0xdCf809BBa1d9ee75c6991f1E2974163cF2555418 at the block
  for:
  - evidence-3
- id: token-10
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 10
  is: '0xA5d223c176daAB154a3134369D1C0478c5e6FecF'
  says: token 10 is held by 0xA5d223c176daAB154a3134369D1C0478c5e6FecF at the block
  for:
  - evidence-3
- id: token-11
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 11
  is: '0x1Eeb82A8CD3BCec675eBBF29EE8192106a59C6AF'
  says: token 11 is held by 0x1Eeb82A8CD3BCec675eBBF29EE8192106a59C6AF at the block
  for:
  - evidence-3
- id: token-12
  call: '0x19e6e766c192607e6c93afe04c4885353742585b'
  fn: ownerOf(uint256)(address)
  args:
  - 12
  is: '0x6C89E3A9df0d4be20CE685281C0096b05617fD8a'
  says: token 12 is held by 0x6C89E3A9df0d4be20CE685281C0096b05617fD8a at the block
  for:
  - evidence-3
- id: holder-f296
  code: '0xf296178d553c8ec21a2fbd2c5dda8ca9ac905a00'
  is: empty
  says: holder 0xf296178d553c8ec21a2fbd2c5dda8ca9ac905a00 has no code at the block
  for:
  - evidence-3
- id: holder-8af8
  code: '0x8af8aa860c0eb95aacbb0b1489b40ae50885d1c3'
  is: empty
  says: holder 0x8af8aa860c0eb95aacbb0b1489b40ae50885d1c3 has no code at the block
  for:
  - evidence-3
- id: holder-2332
  code: '0x23324ed44904260fe555b18e5ba95c6030b9227d'
  is: delegation
  says: holder 0x23324ed44904260fe555b18e5ba95c6030b9227d is an EIP-7702 delegation at the block
  for:
  - evidence-3
- id: holder-2e5e
  code: '0x2e5e227280b1d5ee28500a9000296c112dc8efc5'
  is: empty
  says: holder 0x2e5e227280b1d5ee28500a9000296c112dc8efc5 has no code at the block
  for:
  - evidence-3
- id: holder-06ac
  code: '0x06ac1f9f86520225b73efce4982c9d9505753251'
  is: delegation
  says: holder 0x06ac1f9f86520225b73efce4982c9d9505753251 is an EIP-7702 delegation at the block
  for:
  - evidence-3
- id: holder-dcf8
  code: '0xdcf809bba1d9ee75c6991f1e2974163cf2555418'
  is: contract
  says: holder 0xdcf809bba1d9ee75c6991f1e2974163cf2555418 is a contract at the block
  for:
  - evidence-3
- id: holder-c8cd
  code: '0xc8cde7eb1a9ee36f8f760dd308ca94f6c6fb88ab'
  is: delegation
  says: holder 0xc8cde7eb1a9ee36f8f760dd308ca94f6c6fb88ab is an EIP-7702 delegation at the block
  for:
  - evidence-3
- id: holder-9da1
  code: '0x9da1f81de0cd6d25657714270a29bab9a34905ff'
  is: empty
  says: holder 0x9da1f81de0cd6d25657714270a29bab9a34905ff has no code at the block
  for:
  - evidence-3
- id: holder-a5d2
  code: '0xa5d223c176daab154a3134369d1c0478c5e6fecf'
  is: delegation
  says: holder 0xa5d223c176daab154a3134369d1c0478c5e6fecf is an EIP-7702 delegation at the block
  for:
  - evidence-3
- id: holder-1eeb
  code: '0x1eeb82a8cd3bcec675ebbf29ee8192106a59c6af'
  is: empty
  says: holder 0x1eeb82a8cd3bcec675ebbf29ee8192106a59c6af has no code at the block
  for:
  - evidence-3
- id: holder-6c89
  code: '0x6c89e3a9df0d4be20ce685281c0096b05617fd8a'
  is: empty
  says: holder 0x6c89e3a9df0d4be20ce685281c0096b05617fd8a has no code at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-19e6e766, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Creature ERC-721: executeMetaTransaction recovers the named user with ecrecover (NativeMetaTransaction.sol
    lines 97-104) and runs the call with the user appended, which _msgSender reads (ContentMixin.sol 11-25, ERC721Tradable.sol
    91-98). LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses only the relayed
    path; direct transferFrom and approve still work. 12 tokens, 11 holders (4 EIP-7702 delegations, one contract,
    6 no code); no ERC-1271, no fixed gas. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NativeMetaTransaction.executeMetaTransaction recovers the EIP-712 signer with ecrecover and requires it to equal userAddress; _msgSender returns the appended holder on a self-call so the relayed call acts as that holder; ERC721 transferFrom and approve take the holder from _msgSender so direct calls still work; no ERC-1271 branch and no fixed gas. The PQ-19 migration notice holds."
  claims: "8474e758e6fca0e9b3c38d8fecdb6a5cc7aa37c98bf851ee4bac3aefb7ce76bd"
related: []
---

## What happens

Creature is an ERC-721 collection. A relayer can run a holder's transfer or approval with an ECDSA signature checked against the holder named in the call. If a holder's account takes real code, the relayed path stops; the holder can still call it directly, and an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0x19e6e766c192607e6c93afe04c4885353742585b#code) checks a meta-transaction signature with ecrecover against the named user, then runs the call as that user.
- [Transfer and approval](https://etherscan.io/address/0x19e6e766c192607e6c93afe04c4885353742585b#code) take the holder from the caller, so a holder can call them directly without a signature.
- [The collection](https://etherscan.io/address/0x19e6e766c192607e6c93afe04c4885353742585b#readContract) has 12 tokens; 6 holders have no code, 4 have EIP-7702 delegations and one is a contract.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, the named user address and the caller's functionSignature, requires verify(userAddress, ...) (lines 46-49) and increments the nonce. verify (lines 89-105) requires a non-zero signer and returns whether ecrecover of the EIP-712 typed hash equals that signer. executeMetaTransaction then calls this contract with the functionSignature and the user address appended (lines 61-63). ERC721Tradable._msgSender() returns ContextMixin.msgSender() (ERC721Tradable.sol, lines 91-98), which reads the last 20 bytes of calldata when msg.sender is the contract itself and msg.sender otherwise (ContentMixin.sol, lines 11-25); so the relayed call acts as the named user. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so verify fails for that user. ERC-721 transferFrom and approve are public and take the holder from _msgSender() (ERC721.sol, lines 111-121 and 151-155), so a direct call from the holder's account still works; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not an implementation or retired copy: the collection itself, with 12 tokens held by 11 accounts (supply, token-1 to token-12, holder-* checks).
- Ruled out: Not a stored-key or fixed-signer pattern: the recovered address is compared with the userAddress argument the caller names, not a stored key (require, recover).
- Ruled out: Not an exit that needs the signature: transferFrom and approve are public and take the holder from _msgSender(); direct calls from token 1's holder succeed and another account's call reverts (transfer, approve, direct-transfer, direct-approve, other-reverts).
- Ruled out: No ERC-1271 path: verify calls only ecrecover and never calls the signer (recover).
- Ruled out: No fixed gas limit: the source uses Solidity's ecrecover builtin, not a fixed-gas call; nothing breaks at activation for accounts with no code (recover).
- Ruled out: No fault usable today: executeMetaTransaction requires a valid signature from the named user; an invalid one reverts and a valid one runs as the signer (require, meta-reverts, meta-runs).
- Ruled out: An EIP-7702 delegation still recovers under EIP-8151: 4 of the 11 current holders hold delegations (eip, holder-2332, holder-06ac, holder-c8cd, holder-a5d2).
- Ruled out: No change path: not a proxy, no upgrade function, and the owner (no code) has only mintTo, renounceOwnership and transferOwnership (no-proxy, no-upgrade, no-upgrade2, owner, owner-code, mintonly, ownable, ownable2).
- Ruled out: Re-rated from the study's LOW to INFORMATIONAL: a migration notice, a signed path beside a direct call, with nothing locked (eip, direct-transfer).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
