---
id: pendleerc4626withadaptersy-122b0b5d-signed-shortcut-lost
format: 2
title: Pendle's SY-sUSP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  name: PendleERC4626WithAdapterSY
  project: pendle
  label: 'Pendle: SY-sUSP Token'
  code: verified
  code_url: https://etherscan.io/address/0x1561dc3c08fee4b84d2d288a1695027e75a9b56c#code
  proxy_of: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  copies: 22
  family: 31f5619d887e4afc6acdf74a5c81799f
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Tell SY-sUSP holders whose accounts will take real code to call approve instead of signing permits; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001561dc3c08fee4b84d2d288a1695027e75a9b56c'
  says: the proxy's EIP-1967 slot holds 0x1561dc3c, the PendleERC4626WithAdapterSY the proxy runs
  for:
  - evidence-3
- id: symbol
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  fn: symbol()(string)
  is: SY-sUSP
  says: the proxy is initialized and its token symbol is SY-sUSP
  for:
  - evidence-3
  - what
- id: supply
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  fn: totalSupply()(uint256)
  is: '382379756946858582767'
  says: 382,379,756,946,858,582,767 base units of SY-sUSP are in supply, about 382.38 tokens
  for:
  - evidence-3
  - what
  - whose
- id: rate
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  fn: exchangeRate()(uint256)
  is: '1140763187365392342'
  says: one share of the yield token converts to 1.140763187365392342 assets
  for:
  - evidence-3
  - what
- id: adapter
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  fn: adapter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no adapter is set: the adapter is the zero address'
  for:
  - evidence-3
  - what
- id: paused
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: permit-src
  source: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and reverts unless it equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, given all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has the permit function
  for:
  - what
- id: sel-approve
  selector: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  fn: approve(address,uint256)
  says: the running implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: permit-live
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  - '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a bogus signature reverts with ERC20Permit: invalid signature through the proxy'
  for:
  - evidence-1
- id: permit-accepts
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  data: '0xd505accf000000000000000000000000e45bb1b2be6fdc7fee0a0c9f35161e10e4a8ae5f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b41d8c363dd661d33f8a6216c769f30bad9aa6448dc8c7e6b823f28c7881f0fe239d3ab4e91263c638e646f915f09b0b7cd1e04b007bcf606acdbfeaef7b1ca0d'
  is: 0x
  says: a permit signed by a fresh key for itself is accepted by the proxy at the block
  for:
  - what
- id: team
  source: '0x1561dc3c08fee4b84d2d288a1695027e75a9b56c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
- id: supply-self
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x122b0b5d0c88840017896381816a8b03bec4806d'
  is: '0'
  says: the contract itself holds none of its own tokens
  for:
  - whose
- id: supply-owner
  call: '0x122b0b5d0c88840017896381816a8b03bec4806d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  is: '0'
  says: the owner holds none of the tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-122b0b5d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: the proxy at this address runs PendleERC4626WithAdapterSY at 0x1561dc3c08fee4b84d2d288a1695027e75a9b56c,
    a live SY-sUSP token (382.38 supply, exchange rate 1.1407, adapter unset, not paused). Its permit is EIP-2612
    with ECDSA only (PendleERC20PermitUpg.sol 51-54; neither ERC-1271 selector in the code; a fresh-key permit sets
    an allowance at the block and a bogus one reverts with the permit error), while approve (PendleERC20Upg.sol
    144-148) sets the caller''s own allowance with no signature, so only the signed shortcut is lost and only by
    a holder moving its own account to real code. State was read through the proxy and source from its implementation.
    The refuter agreed with no objection and checked the state, the two permit paths and  itself. The row stands
    for 22 addresses with the same code; the card is this address alone.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Through the proxy, permit recovers with ECDSA only (PendleERC20PermitUpg.sol 51-54) and approve sets the same allowance directly (PendleERC20Upg.sol 144-148), with the token live at 382.38 supply."
  claims: "546c71ab7bdc5bec5856eef5b11c18712ef842ed18e48e00543230b861ffa2f5"
related: []
---

## What happens

Pendle's SY-sUSP token lets a holder approve a spender by permit, checked only with ECDSA. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve stays open. It is live and not paused: 382.38 SY-sUSP in supply, exchange rate 1.14, no adapter set.

## Evidence

- [permit](https://etherscan.io/address/0x1561dc3c08fee4b84d2d288a1695027e75a9b56c#code) recovers the signer with ecrecover and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x1561dc3c08fee4b84d2d288a1695027e75a9b56c#code) sets the caller's own allowance without a signature.
- [The proxy](https://etherscan.io/address/0x122b0b5d0c88840017896381816a8b03bec4806d#code) runs the verified implementation: SY-sUSP, 382.38 in supply, exchange rate 1.14, no adapter set.

## Reviewer notes

### Mechanism

The proxy 0x122b0b5d0c88840017896381816a8b03bec4806d runs PendleERC4626WithAdapterSY at 0x1561dc3c08fee4b84d2d288a1695027e75a9b56c (EIP-1967 implementation slot). It is initialized as SY-sUSP (SY Pareto staked USP): 382.379756946858582767 shares in supply, an exchange rate of 1.140763187365392342 assets per share, no adapter set, not paused. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile with all gas (ECDSA.sol line 139), requires signer == owner and calls _approve. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance with no signature, so the same act stays open. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the implementation holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 139), so no fixed amount can be too low.
- Ruled out: an unused address: the proxy is initialized (symbol SY-sUSP), holds 382.38 shares in supply at the block and was called in the 90 days before it.
- Ruled out: another copy's state: 22 addresses run this code; this card is this address alone, read through its proxy.
- Ruled out: a signature another party holds and acts on later: a permit is checked in the call that submits it, so the holder loses only the signed shortcut.
- Ruled out: the unset adapter: adapter() is the zero address at the block, so deposits take only the asset and the yield token; it does not touch permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
