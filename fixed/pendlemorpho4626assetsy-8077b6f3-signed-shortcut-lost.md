---
id: pendlemorpho4626assetsy-8077b6f3-signed-shortcut-lost
format: 2
title: SY-csUSDL holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code can still call approve itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  name: PendleMorpho4626AssetSY
  code: verified
  code_url: https://etherscan.io/address/0x8077b6f34e9193d5bbb0ef06a73119060534d130#code
  copies: 1
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Tell holders who plan to move their accounts to real code to approve spenders with approve instead of a
  signed permit.
evidence_level: source
checks:
- id: name
  source: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Morpho/PendleMorpho4626AssetSY.sol
  line: 7
  has: contract PendleMorpho4626AssetSY is PendleMorphoMetaVaultSY {
  says: the verified contract is PendleMorpho4626AssetSY
  for:
  - name
  - what
- id: symbol
  call: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  fn: symbol()(string)
  is: SY-csUSDL
  says: the token at this address is SY-csUSDL
  for:
  - what
- id: permit-recover
  source: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 50
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner, then the owner's allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain call to the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: not-paused
  call: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  fn: totalSupply()(uint256)
  is: '14038063821617293695516'
  says: the token has holders at the block
  for:
  - evidence-2
  - whose
- id: backing
  call: '0xbeefc011e94f43b8b7b455ebab290c7ab4e216f1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  is: '14038063821617293695516'
  says: this address holds csUSDL vault shares equal to the SY supply, which its holders redeem
  for:
  - whose
- id: recent
  logs: '0x8077b6f34e9193d5bbb0ef06a73119060534d130'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26330589
  to: 26330589
  min: 1
  says: the token emitted a Transfer at block 26,330,589, about 15 days before the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8077b6f3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-csUSDL: permit ECDSA-only and live; approve works; holders'' money. PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pendle SY-csUSDL: permit ECDSA-only and live (pause gates transfers only); approve works; holders' money. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "da321349b6ae098ab8da32c794eb217cd0fad14a3e765dd90164a3dd7d926de5"
related: []
---

## What happens

Pendle's SY-csUSDL token lets a holder approve a spender with an ECDSA-signed permit. The path is live: the token is not paused and moved recently. Permits fail once the holder's account takes real code; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x8077b6f34e9193d5bbb0ef06a73119060534d130#code) recovers the signer with ECDSA and requires it to equal the owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x8077b6f34e9193d5bbb0ef06a73119060534d130#code) sets the caller's own allowance with no signature; the token is not paused and has holders.

## Reviewer notes

### Mechanism

PendleMorpho4626AssetSY inherits PendleMorphoMetaVaultSY -> PendleERC4626SYV2 -> SYBase -> PendleERC20Permit. permit (PendleERC20Permit.sol lines 34-53) builds the EIP-712 hash, calls OZ ECDSA.recover (plain ecrecover forwarding all gas, ECDSA.sol line 139), requires signer == owner and calls _approve(owner, spender, value). approve (PendleERC20.sol lines 129-133) sets msg.sender's allowance with no signature, so the holder itself can always route around the signed path. The key is each holder's own; nobody else can replace it. The owner (0x2ad631f7..., a proxy contract) can only pause, which blocks transfers through _beforeTokenTransfer (SYBase.sol line 170) but not permit or approve; at the block paused() is false. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts with 'invalid signature' for that holder. At the block the token has 14,038.06 SY-csUSDL in supply, backed one to one by the same amount of csUSDL vault shares held by this address, and a Transfer was emitted at block 26,330,589, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares the recovered address with owner only (PendleERC20Permit.sol lines 49-50); no isValidSignature anywhere in the source.
- Ruled out: a fixed gas amount for the recovery: OZ ECDSA uses the ecrecover builtin, which forwards the gas left (ECDSA.sol line 139).
- Ruled out: an unused address or implementation: the address is not a proxy target, is not paused, has supply and recent transfers; the dossier lists no copies.
- Ruled out: a signature checked again after others relied on it: permit only sets an allowance once.
- Ruled out: replays: the dossier has none for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
