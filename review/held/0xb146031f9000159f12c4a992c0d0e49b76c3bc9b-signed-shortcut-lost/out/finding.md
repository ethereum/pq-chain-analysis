---
id: immutablenftstrategy-b146031f-signed-shortcut-lost
format: 2
title: NAASTR holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call still does the same act,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  name: ImmutableNFTStrategy
  project: tokenworks
  code: verified
  code_url: https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code
  proxy_of: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders by direct calls before moving a holder's account to real code; permit stops working for
  accounts with real code.
evidence_level: source
checks:
- id: implslot
  storage: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  says: the implementation slot names 0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683, the verified ImmutableNFTStrategy
  for:
  - notes
- id: symbol
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: symbol()(string)
  is: NAASTR
  says: the token's symbol is NAASTR
  for:
  - what
- id: name
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: name()(string)
  is: NotAnArtistStrategy
  says: the token's name is NotAnArtistStrategy; the permit domain is built from it
  for:
  - notes
- id: tsupply
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the full one-billion supply (18 decimals) exists; the token is live
  for:
  - whose
- id: factory
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: factory()(address)
  is: '0x49A5237F2fc2ECc6a245364c5b6E3dE0F3b8423A'
  says: the launch factory is 0x49a5237f2fc2ecc6a245364c5b6e3de0f3b8423a, the only caller of updateName
  for:
  - notes
- id: supplyleft
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x49A5237F2fc2ECc6a245364c5b6E3dE0F3b8423A'
  is: 21584
  says: the launch factory holds only 21,584 wei of its minted 1e27, so the supply sits with holders
  for:
  - whose
- id: ownerzero
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: owner()(address)
  is: 0
  says: ownership is renounced, so no owner-only function can run
  for:
  - admin
  - evidence-3
- id: managerzero
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: manager()(address)
  is: 0
  says: no manager is set, so the owner-or-manager functions are unreachable too
  for:
  - notes
- id: ds
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x516b83175b87a15c268a0525c502b2610e9e7ef87e4b3d85e98bc61a9623be88'
  says: the permit domain separator computes at the block, so the signed path is live
  for:
  - notes
- id: permitfn
  selector: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed bytecode carries the permit function
  for:
  - what
- id: nopause
  selector: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  fn: pause()
  absent: true
  says: the deployed bytecode has no pause function; no switch can stop permit
  for:
  - notes
- id: permitpre
  source: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  file: ERC20.sol
  lines:
  - 448
  - 449
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signature with the ecrecover precompile
  for:
  - evidence-1
- id: permiteq
  source: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  file: ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner))
  says: a permit is accepted only when the recovered address equals the holder; it reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvecall
  source: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  file: ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: the direct approve call does the same act without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: domainfly
  source: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  file: ERC20.sol
  lines:
  - 472
  - 486
  has: mstore(add(m, 0x80), address())
  says: the domain separator is computed from the token's name, version hash, chain id and its own address on every
    call, nothing is stored
  for:
  - notes
- id: updname
  source: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  file: BaseStrategy.sol
  lines:
  - 279
  - 281
  has: function updateName(string memory _tokenName) external onlyFactory
  says: after init only the factory can change the token's name, the one live input to the permit domain
  for:
  - notes
- id: upgdis
  source: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  file: ImmutableNFTStrategy.sol
  lines:
  - 15
  - 16
  has: revert UpgradesDisabled();
  says: the only upgrade entrypoint reverts unconditionally, so the permit code can never change
  for:
  - evidence-3
  - upgradeable
- id: lastbuy
  call: '0xb146031f9000159f12c4a992c0d0e49b76c3bc9b'
  fn: lastBuyBlock()(uint256)
  is: 26146202
  says: the buy-cap clock last reset at block 26,146,202 (launch or an NFT purchase), 292,797 blocks before the
    read block
  for:
  - notes
- id: team
  source: '0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683'
  file: NFTStrategy.sol
  line: 20
  has: /// @author TokenWorks (https://token.works/)
  says: the verified source names TokenWorks as the team behind this contract
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b146031f-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ImmutableNFTStrategy proxy (verified source), the copy in use of the removed implementation 0x8bf040fa
    and the family''s PQ-19 permit card: the live NAASTR proxy''s permit recovers with the ecrecover precompile
    and accepts only when the recovered address equals the holder (ERC20.sol 448, 454-456), so a holder whose account
    takes real code loses permit while direct approve (line 186) keeps working — a migration notice, INFORMATIONAL/liveness.
    State at the block, all check-backed: supply 1e27 (18 decimals, not the row note''s 1e24) sits with holders
    (the launch factory holds 21,584 wei), owner renounced, manager unset, no pause() selector, and upgradeToAndCall
    reverts unconditionally — the permit code can never change; the only live domain input is the name, changeable
    only by the factory 0x49a5237f... via updateName (which would void outstanding signatures). The row was unclaimable
    by the author''s name (its addition commit was local, not yet on main, so the adders table lacked it) — the
    author recorded the take step for its adder lane reader-80 in the local work database, matching every sibling
    row; a sync probe''s file exports were reverted and the registry tree is clean. No replays exist in the dossier
    for this family, so the card rests on verified source and live node reads only; whose = users (the supply is
    holders''), project tokenworks from the verified @author line. Refuters: both agreed with no objections (the
    first re-reading the implementation slot, DOMAIN_SEPARATOR, owner, manager, balances, bytecode selectors and
    the cited source lines; the second verifying the ecrecover-only permit, the stock approve, the reverting UUPS
    entrypoint, the bare ERC-1967 shell, the zero owner and the absent ERC-1271 selector); reader settled from the
    sheet.'
- who: "reader-80"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless the precompile-1 recovery equals the holder (ERC20.sol 448-456); approve (line 186) does the same act directly; no pause/owner guard and DS computes at the block, so the signed path is live."
  claims: "3e367893909707e761a49775ec7ee73f5481b6b57cff00d0955381047287379c"
related: []
---

## What happens

The NAASTR token lets a holder approve a spender by signature (permit) or by a direct approve call. Permit accepts a signature only when the recovered signer equals the holder. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) recovers each signature with the ecrecover precompile and reverts unless the recovered address equals the holder.
- [approve](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) does the same act by a direct call from the holder, so a holder that loses permit keeps a path.
- The token's [code](https://etherscan.io/address/0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683#code) can never change: its only upgrade entrypoint reverts, and ownership is renounced.

## Reviewer notes

### Mechanism

The token is an ERC1967 proxy; its implementation slot names 0x8bf040fa760b83f7f15a24cc6e23fec4f33d6683, the verified ImmutableNFTStrategy (solady's ERC20). permit() (ERC20.sol lines 389-468) builds the EIP-712 domain from the token's name hash, a fixed version hash, the chain id and the proxy's own address, computed fresh on every call (lines 408-435; DOMAIN_SEPARATOR() at 472-486 is the same), then recovers the signature with a staticcall to precompile 1 (line 448) and accepts it only when the recovered address equals the holder; otherwise it reverts InvalidPermit (lines 454-456) and writes the allowance like approve() (line 186). Under EIP-8151 the precompile returns nothing for an account with real code, so every permit of that holder reverts; an EIP-7702 delegation still recovers, and approve() never needed a signature. State at the block: the full 1e27 supply sits with holders (the launch factory holds 21,584 wei); ownership is renounced (owner() = 0x0) and no manager is set, so the owner and owner-or-manager functions are unreachable. The only live input to the domain that can still change is the token's name, read fresh on each call: after init only updateName writes it (BaseStrategy.sol lines 279-281), and only the factory 0x49a5237f… can call it, so a name change would void outstanding permit signatures. The sole upgrade entrypoint upgradeToAndCall reverts unconditionally (ImmutableNFTStrategy.sol lines 15-16), so this permit code cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: permit has none; it calls precompile 1 directly and compares the raw result (ERC20.sol lines 448-456), so the settled family shape applies as is.
- Ruled out: A pause or kill switch on the signed path: the token's bytecode has no pause() selector, ownership is renounced (owner() = 0x0) and no manager is set, so no admin function can block permit; the one live input to the domain that can change is the name, which only the factory can change (updateName, BaseStrategy.sol lines 279-281).
- Ruled out: An implementation change that would alter or fix the path: the sole UUPS entrypoint upgradeToAndCall reverts unconditionally (ImmutableNFTStrategy.sol lines 15-16), closing the dossier's lead that the implementation 'can upgrade'; the proxy's admin slot is empty.
- Ruled out: Not in use: the full 1e27 supply left the launch factory, which now holds 21,584 wei, and the strategy's buy-cap clock last reset at block 26,146,202, 292,797 blocks before the read block; the dossier lists no other copies of this code, and this is the copy in use.
- Ruled out: A real-transaction replay: the dossier's scan lists no replays for this family, so the card rests on the verified source and live state reads; no permit transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
