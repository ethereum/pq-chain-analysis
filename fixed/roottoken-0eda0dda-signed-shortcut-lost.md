---
id: roottoken-0eda0dda-signed-shortcut-lost
format: 2
title: KreatorhoodERC721 holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder that moves to real code; direct transfers and approvals keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  name: RootToken
  code: verified
  code_url: https://etherscan.io/address/0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct call; their signed relay stops
  working.
evidence_level: source
checks:
- id: code-here
  code: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  is: contract
  bytes: 17788
  says: the address runs its own code, not a proxy or delegation
  for:
  - notes
- id: no-proxy
  storage: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: relay-fn
  selector: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the runtime code has the meta-transaction relay
  for:
  - evidence-1
  - what
- id: exec
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 1026
  - 1042
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the named user's signature or reverts
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 1082
  - 1098
  has: signer == ecrecover(
  says: verify requires the named user to equal the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 1089
  - 1097
  has: ecrecover(
  says: the relay recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 1054
  - 1056
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - what
- id: sender
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 698
  - 719
  has: if (msg.sender == address(this)) {
  says: a self-call is treated as coming from the appended address
  for:
  - evidence-1
  - evidence-2
  - what
- id: msgsender
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 2183
  - 2185
  has: return ContextMixin.msgSender();
  says: the token takes its sender from ContextMixin
  for:
  - evidence-1
  - evidence-2
  - what
- id: direct-approve
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 1880
  - 1889
  has: require(_msgSender() == owner || ERC721.isApprovedForAll(owner, _msgSender()),
  says: approve takes a direct call from the token's owner with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 1920
  - 1925
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom takes a direct call from the owner or an approved operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  has: 0b135d3f
  absent: true
  says: the runtime code has no shifted ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token has been minted at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: name()(string)
  is: KreatorhoodERC721
  says: the token's on-chain name is KreatorhoodERC721
  for:
  - evidence-3
- id: symbol
  call: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: symbol()(string)
  is: KHD
  says: the token's on-chain symbol is KHD
  for:
  - evidence-3
- id: role-count
  call: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  is: '3'
  says: three addresses hold the mint role at the block
  for:
  - evidence-3
  - what
- id: role-account
  call: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  - '0xb6ec33aFB89fAb24922a93A1d6415f5c4f243759'
  is: true
  says: the account with transactions holds the mint role
  for:
  - evidence-3
  - what
- id: role-predicate
  call: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  - '0x932532aA4c0174b8453839A6E44eE09Cc615F2b7'
  is: true
  says: the contract holds the mint role
  for:
  - evidence-3
  - what
- id: account-nonce
  nonce: '0xb6ec33afb89fab24922a93a1d6415f5c4f243759'
  min: 1
  says: the account holding the mint role has sent transactions
  for:
  - evidence-3
  - what
- id: account-code
  code: '0xb6ec33afb89fab24922a93a1d6415f5c4f243759'
  is: empty
  says: the account holding the mint role has no code
  for:
  - notes
- id: predicate-code
  code: '0x932532aa4c0174b8453839a6e44ee09cc615f2b7'
  is: contract
  bytes: 2949
  says: the other mint role holder is a contract
  for:
  - evidence-3
  - what
- id: mint
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 2190
  - 2192
  has: function mint(address user, uint256 tokenId) external override only(PREDICATE_ROLE)
  says: only a holder of the mint role can mint
  for:
  - evidence-3
  - what
- id: mint-sim
  call: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  fn: mint(address,uint256)()
  args:
  - '0xb6ec33aFB89fAb24922a93A1d6415f5c4f243759'
  - '1'
  from: '0xb6ec33afb89fab24922a93a1d6415f5c4f243759'
  is: null
  reverts: false
  says: the account holding the mint role can mint a token at the block
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - notes
- id: erc721
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  line: 2172
  has: contract RootToken is ERC721,
  says: the contract is an ERC-721 token
  for:
  - what
- id: sender-direct
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 714
  - 716
  has: sender = msg.sender;
  says: a direct call keeps msg.sender as the sender
  for:
  - evidence-2
  - what
- id: direct-approval-all
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 1903
  - 1908
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the caller's own operator approval directly
  for:
  - evidence-2
  - what
- id: direct-safe-transfer
  source: '0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6'
  file: RootToken.sol
  lines:
  - 1937
  - 1940
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: safeTransferFrom takes a direct call from the owner or an approved operator
  for:
  - evidence-2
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
- who: r-0eda0dda, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: RootToken (on-chain KreatorhoodERC721/KHD) meta-transaction relay
    reverts for holder with real code while direct approve/transferFrom stay open; totalSupply 0 at block but PREDICATE_ROLE
    held by live account and MintableERC721PredicateProxy so minting is open'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the code and the node: executeMetaTransaction recovers the named user with ecrecover and has no ERC-1271 path; direct approve/transferFrom act for msg.sender; totalSupply is 0 and three accounts hold PREDICATE_ROLE, two of which can act (one live account, one contract). All 30 checks pass."
  claims: "d0f5b763edccb848bce96087b71fadf2b1ded8a89f5fe89071ab1be6fc2b6c74"
related: []
---

## What happens

A relayer runs a holder's NFT transfer or approval when ECDSA recovers the holder from the signed call. A holder whose account takes real code loses the relay; an EIP-7702 delegation and direct calls keep working. No token exists at the block; a live account and a contract hold the mint role.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6#code) requires that ECDSA recovers the named user, then calls the contract as that user; no ERC-1271 path exists.
- [approve](https://etherscan.io/address/0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6#code) and [transferFrom](https://etherscan.io/address/0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6#code) take a direct call from the token's owner or an approved operator, with no signature.
- [The token](https://etherscan.io/address/0x0eda0dda3ec81da2bcaa1e69158f9b5d53815fd6#readContract) is KreatorhoodERC721 (KHD); no token exists at the block, and a live account and a contract hold the mint role and can mint.

## Reviewer notes

### Mechanism

RootToken is an ERC-721 token with NativeMetaTransaction. executeMetaTransaction (RootToken.sol, lines 1026-1060) hashes (nonce, from, functionSignature) with EIP-712, requires in verify (lines 1082-1098) that userAddress is nonzero and that ecrecover of the typed hash equals userAddress, increments the user's nonce, then calls address(this) with functionSignature followed by userAddress (lines 1054-1056). RootToken._msgSender (lines 2183-2185) returns ContextMixin.msgSender, which reads the last 20 bytes of calldata as the sender when msg.sender is the contract itself and msg.sender otherwise (lines 698-719). So approve (1880-1889), setApprovalForAll (1903-1908), transferFrom (1920-1925), safeTransferFrom (1937-1940), the role functions and the PREDICATE_ROLE mints (2190-2192, 2217-2221) act for that sender; each can also be called directly by the account itself. Neither ERC-1271 selector is in the runtime code. Under EIP-8151 ecrecover returns nothing for a user whose account has real code, so the require fails and the relay reverts; a 7702 delegation still recovers. At the block totalSupply() is 0; PREDICATE_ROLE has three holders: 0xb6ec33aFB89fAb24922a93A1d6415f5c4f243759 (an account with nonce 21, also DEFAULT_ADMIN_ROLE), 0x932532aA4c0174b8453839A6E44eE09Cc615F2b7 (a 2,949-byte contract) and 0x26F29dF8bd720302FAc7E8Bf95356465D3cAD026 (no code, nonce 0), so minting is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: verify compares only the ecrecover result (RootToken.sol, lines 1082-1098), and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a failure with nobody migrating: ecrecover is the Solidity builtin with no fixed gas amount, the relay forwards all gas to the self-call, and the dossier lists no replays or recoveries on record.
- Ruled out: a signature another party relies on later: the signature is checked in the same call that uses it, with a per-user nonce (lines 1039-1045).
- Ruled out: an upgrade or proxy path: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector.
- Ruled out: an unused copy: this address is the only address running this code (no proxy, clone, delegate or 7702 account runs it); totalSupply is 0 at the block, but the mint role is held by a live account and a contract, so tokens can still be minted.
- Ruled out: a second signed path: executeMetaTransaction is the only ecrecover in the source; there is no permit or other signed function.
- Ruled out: a direct call left out: approve, setApprovalForAll, transferFrom and safeTransferFrom all use _msgSender, which is msg.sender for a direct call, so the same acts stay open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
