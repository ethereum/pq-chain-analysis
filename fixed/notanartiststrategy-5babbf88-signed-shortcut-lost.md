---
id: notanartiststrategy-5babbf88-signed-shortcut-lost
format: 2
title: NAASTR holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working for holders whose accounts take real code; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  name: NotAnArtistStrategy
  code: verified
  code_url: https://etherscan.io/address/0x976c6b16b2a0fbe01024c4a637ebf796555efe55#code
  proxy_of: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell NAASTR holders whose accounts take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: proxy
  code: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  is: contract
  bytes: 121
  says: the address is a contract with 121 bytes of proxy code
  for:
  - evidence-3
- id: impl-slot
  storage: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  says: the EIP-1967 implementation slot names ImmutableNFTStrategy
  for:
  - evidence-3
- id: name
  call: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  fn: name()(string)
  is: NotAnArtistStrategy
  says: the token name at the block is NotAnArtistStrategy
  for:
  - evidence-3
  - name
- id: symbol
  call: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  fn: symbol()(string)
  is: NAASTR
  says: the token symbol at the block is NAASTR
  for:
  - evidence-3
  - what
- id: supply
  call: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply at the block reads 1e27
  for:
  - notes
- id: impl-inherits
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: src/strategies/ImmutableNFTStrategy.sol
  line: 11
  has: contract ImmutableNFTStrategy is NFTStrategy
  says: the implementation contract ImmutableNFTStrategy inherits NFTStrategy
  for:
  - upgradeable
  - what
- id: nft-inherits
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: src/strategies/NFTStrategy.sol
  line: 24
  has: contract NFTStrategy is BaseStrategy
  says: NFTStrategy inherits BaseStrategy
  for:
  - what
- id: base-erc20
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: src/strategies/BaseStrategy.sol
  lines:
  - 24
  - 30
  has: ReentrancyGuard, ERC20
  says: BaseStrategy inherits Solady ERC20
  for:
  - what
- id: permit
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 397
  has: function permit(
  says: the token exposes an EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile at address 1 and forwards all gas
  for:
  - evidence-1
  - what
- id: compare
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit requires the recovered address to equal the owner argument
  for:
  - evidence-1
  - what
- id: store
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: lib/solady/src/tokens/ERC20.sol
  line: 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: permit stores the allowance after the signature check
  for:
  - what
- id: approve
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve stores the allowance for msg.sender without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: approve on the proxy returns true for a direct call from a holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-reverts
  call: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '9999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xddafbaef'
  says: permit exists on the proxy and rejects a bad signature with InvalidPermit
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 at the pinned commit returns nothing from ecrecover for an account with real code
  for:
  - justification
  - what
- id: upgrade-disabled
  source: '0x976c6b16b2a0fbe01024c4a637ebf796555efe55'
  file: src/strategies/ImmutableNFTStrategy.sol
  lines:
  - 15
  - 16
  has: revert UpgradesDisabled();
  says: the implementation's upgradeToAndCall always reverts UpgradesDisabled
  for:
  - upgradeable
- id: upgrade-call
  call: '0x5babbf88369081dd2a5b67a9cbb87bab4f534c72'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  reverts_with: '0x0e5daa94'
  says: upgradeToAndCall on the proxy reverts with UpgradesDisabled
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5babbf88, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NotAnArtistStrategy (NAASTR) at 0x5babbf88, an EIP-1967 proxy of the verified ImmutableNFTStrategy
    0x976c6b16: its Solady ERC20 permit (lib/solady/src/tokens/ERC20.sol lines 389-469) builds the EIP-712 digest
    and calls ecrecover with all gas (line 448), requiring the result to equal the owner argument (line 454); a
    holder whose account takes real code stops passing that check and loses permit, while approve (lines 186-203)
    stores the same allowance for msg.sender directly, so nothing is locked. PQ-19, INFORMATIONAL (the row was LOW):
    a migration notice; an EIP-7702 delegation keeps recovering. In use at the block: totalSupply 1e27, name NotAnArtistStrategy,
    symbol NAASTR, owner zero; the implementation is fixed (ImmutableNFTStrategy overrides upgradeToAndCall to revert
    UpgradesDisabled, so upgradeable is stated no, not the tool''s yes from BaseStrategy._authorizeUpgrade). The
    refuter agreed with no objections; no correction to the draft. Added in review for the NAASTR copy hunt (#3094).'
- who: "reader-91"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit recovers via ecrecover and requires owner (ERC20.sol:448,454); approve (186-203) sets the same allowance, so only permit is lost for accounts with code."
  claims: "13ba9ecb71ec9827220b44d194aa6bffceb817c05fc3980fdbe716d9010799b7"
related: []
---

## What happens

NAASTR is an ERC20 token; its permit lets a holder approve a spender with an off-chain ECDSA signature. A holder whose account takes real code cannot use permit: the recovered signer has real code, so ecrecover returns nothing. Calling approve directly still sets the same allowance.

## Evidence

- The [verified source](https://etherscan.io/address/0x976c6b16b2a0fbe01024c4a637ebf796555efe55#code) shows `permit` calling `ecrecover` at address 1 and requiring the result to equal `owner`.
- [`approve`](https://etherscan.io/address/0x976c6b16b2a0fbe01024c4a637ebf796555efe55#code) stores the same allowance for `msg.sender` with no signature, so the direct call stays open.
- The proxy [0x5bab...4c72](https://etherscan.io/address/0x5babbf88369081dd2a5b67a9cbb87bab4f534c72) runs that implementation; `name()` is NotAnArtistStrategy and `symbol()` is NAASTR.

## Reviewer notes

### Mechanism

ImmutableNFTStrategy (0x976c6b16b2a0fbe01024c4a637ebf796555efe55) inherits NFTStrategy, which inherits BaseStrategy, which inherits Solady ERC20 (ImmutableNFTStrategy.sol line 11; NFTStrategy.sol line 24; BaseStrategy.sol lines 24-30). The proxy at 0x5babbf88369081dd2a5b67a9cbb87bab4f534c72 points to it in the EIP-1967 slot. Solady ERC20 exposes EIP-2612 permit (ERC20.sol lines 389-469): it builds the EIP-712 digest for owner, spender, value, nonce and deadline, calls the ecrecover precompile at address 1 with staticcall(gas(), 1, ...) (line 448), requires the returned address to equal the owner argument (line 454, reverting InvalidPermit otherwise), and stores the allowance on success (line 463). Under EIP-8151 ecrecover returns empty output when the recovered address has real code, so a holder whose account takes real code fails this check and cannot use permit; an EIP-7702 delegation still recovers. approve (ERC20.sol lines 186-203) stores the same allowance for msg.sender without a signature, so the act stays open by a direct call. No other recovery call exists in the strategy source. ImmutableNFTStrategy overrides upgradeToAndCall to revert UpgradesDisabled (lines 15-16), so the implementation is fixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: permit has no call to the account; it only compares the ecrecover result with owner (ERC20.sol lines 444-457).
- Ruled out: direct path: approve (ERC20.sol lines 186-203) sets the same allowance for msg.sender without a signature, and a direct call on the proxy returns true, so nothing is locked.
- Ruled out: path closed: permit is live; a call on the proxy with a dummy signature reverts InvalidPermit (0xddafbaef), so the function is reachable and checks the signature.
- Ruled out: wrong code: the proxy's EIP-1967 slot names 0x976c6b16b2a0fbe01024c4a637ebf796555efe55, whose verified source is ImmutableNFTStrategy; the token answers name() NotAnArtistStrategy and symbol() NAASTR.
- Ruled out: upgrade path: ImmutableNFTStrategy overrides upgradeToAndCall to revert UpgradesDisabled, so the tool's upgradeable=yes (read from BaseStrategy._authorizeUpgrade) does not make this proxy upgradeable; upgradeable is stated as no with the override and a call check.
- Ruled out: EIP-8151 still recovers an EIP-7702 delegation; only accounts that take real code lose permit.
- Ruled out: gas: permit forwards all gas to the precompile (staticcall(gas(), 1, ...)), so no fixed-gas failure applies; the dossier has no replay and none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
