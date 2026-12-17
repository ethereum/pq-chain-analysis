---
id: creature-a99b64c8-signed-shortcut-lost
format: 2
title: Creature NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed path, and only by moving its account to real code; a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  name: Creature
  code: verified
  code_url: https://etherscan.io/address/0xa99b64c8b1b157055a03af2b41d4d73074c8e56e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell Creature holders whose accounts will take real code to approve and transfer with a direct call; the
  relayed path stops.
evidence_level: source
checks:
- id: recover
  source: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  file: browser/Creature.sol
  lines:
  - 1596
  - 1604
  has: signer == ecrecover(
  says: verify recovers the signer of the relayed call with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: user
  source: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  file: browser/Creature.sol
  lines:
  - 1546
  - 1549
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: executeMetaTransaction requires the signature to verify for the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  file: browser/Creature.sol
  lines:
  - 1561
  - 1563
  has: address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: the call runs the user's chosen function on this contract with the user's address appended
  for:
  - what
- id: sender
  source: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  file: browser/Creature.sol
  lines:
  - 1391
  - 1403
  has: if (msg.sender == address(this))
  says: a self-call takes its sender from the appended address; a direct call uses msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  file: browser/Creature.sol
  lines:
  - 634
  - 643
  has: require(_msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve checks the caller against the token owner with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  file: browser/Creature.sol
  lines:
  - 674
  - 679
  has: require(_isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom lets the token owner or an approved operator move the token with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  fn: totalSupply()(uint256)
  is: 3
  says: three tokens exist at the block
  for:
  - evidence-3
  - what
- id: domain
  call: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  fn: getDomainSeperator()(bytes32)
  is: '0x6dc3ebb51190eec6c8799861e023a999e61d9ee142c1f79a3c5ca9d56860f85d'
  says: the EIP-712 domain separator is set, so the relayed path is initialized
  for:
  - notes
- id: owner
  call: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  fn: owner()(address)
  is: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  says: owner() is the contract itself at the block
  for:
  - notes
- id: code
  code: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  is: contract
  bytes: 11897
  says: the address holds 11,897 bytes of contract code
  for:
  - notes
- id: no-upgrade
  selector: '0xa99b64c8b1b157055a03af2b41d4d73074c8e56e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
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
- who: r-a99b64c8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Creature is an ERC-721 collection whose executeMetaTransaction runs a function chosen by the holder
    on the contract after verify() requires ecrecover of the holder''s signature to equal the userAddress named
    in the call; approve and transferFrom check the caller directly, so a holder whose account takes real code loses
    the relayed path while the direct calls keep working (an EIP-7702 delegation keeps working). Migration notice,
    PQ-19, INFORMATIONAL: nothing is locked, three tokens exist, the contract holds $0. Neither ERC-1271 selector
    is in the code, the EIP-712 domain separator is set and a valid relayed call executed at the block, owner()
    is the contract itself and there is no upgradeTo. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Creature's relayed call recovers the user named in the call with ecrecover, while approve and transferFrom check the caller directly; no ERC-1271 selector is in the code."
  claims: "7a72c7d1cbd57754bc5d71e7e3083f622d94babd3b0b86da4890aa433672bf86"
related: []
---

## What happens

The Creature NFT collection lets a holder approve or transfer tokens by a direct call, or through a relayed call the holder signs with ECDSA. A holder whose account takes real code loses the relayed path; an EIP-7702 delegation keeps working, and a direct call still works. Three tokens exist.

## Evidence

- [The verified source](https://etherscan.io/address/0xa99b64c8b1b157055a03af2b41d4d73074c8e56e#code) recovers the signer of a relayed call with ecrecover and requires the recovered address to equal the user named in the call.
- [approve](https://etherscan.io/address/0xa99b64c8b1b157055a03af2b41d4d73074c8e56e#code) and [transferFrom](https://etherscan.io/address/0xa99b64c8b1b157055a03af2b41d4d73074c8e56e#code) check the caller directly with no signature, so the holder can do the same act without a relayer.
- [The contract](https://etherscan.io/address/0xa99b64c8b1b157055a03af2b41d4d73074c8e56e#readContract) has three tokens in existence at the block.

## Reviewer notes

### Mechanism

executeMetaTransaction (browser/Creature.sol, lines 1533-1567) builds a MetaTransaction from nonces[userAddress] and functionSignature, requires verify(userAddress, ...) and then calls address(this).call(abi.encodePacked(functionSignature, userAddress)). verify (lines 1589-1605) returns signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS), with signer the userAddress named in the call. ContextMixin.msgSender (lines 1386-1405) returns the last 20 bytes of msg.data when msg.sender == address(this), otherwise msg.sender, and ERC721Tradable._msgSender (lines 1697-1704) uses it; approve, setApprovalForAll and transferFrom therefore check the recovered user on a relayed call and the caller on a direct call. Under EIP-8151 ecrecover returns no address once userAddress has real code, so executeMetaTransaction reverts with "Signer and signature do not match"; a direct call is unchanged, and an EIP-7702 delegation still recovers. No ERC-1271 branch exists and the comparison is with userAddress, not stored state. At the block owner() is the contract itself, the EIP-712 domain separator is set and totalSupply() is 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and verify has no such branch.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, not a fixed amount; the code gives no fixed gas to the precompile.
- Ruled out: a stored signer or owner key: the recovered address is compared with userAddress, the user named in the call, not with stored state or a constant.
- Ruled out: a signature another party relied on earlier: the signature is checked in the same call that executes the relayed function.
- Ruled out: implementation code unused on its own: not a proxy, and totalSupply() is 3 at the block.
- Ruled out: the owner can change the contract: owner() returns the contract's own address at the block and the runtime code has no upgradeTo selector.
- Ruled out: a second signed path: read the full verified source, executeMetaTransaction is the only entry point that calls verify and verify is the only caller of ecrecover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
