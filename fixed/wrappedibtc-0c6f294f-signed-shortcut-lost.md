---
id: wrappedibtc-0c6f294f-signed-shortcut-lost
format: 2
title: Wrapped iBTC vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  name: WrappedIBTC
  code: verified
  code_url: https://etherscan.io/address/0x0c6f294f441661503c237c2317712a0ecd8d2da1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x207d1bb4e1162fa97e8117552fefb250653aaee7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set share allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: token-name
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: contracts/IBTC4626.sol
  line: 31
  has: ERC20("Wrapped iBTC", "wiBTC")
  says: the token is named Wrapped iBTC, symbol wiBTC
  for:
  - what
- id: inherit
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: contracts/IBTC4626.sol
  lines:
  - 16
  - 21
  has: ERC20Permit,
  says: the vault inherits ERC4626 and ERC20Permit
  for:
  - what
- id: recover
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's first guard is the deadline given in the call
  for:
  - what
- id: nonce
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: _useNonce(owner)
  says: the other guard is the holder's own nonce, consumed by the signed message
  for:
  - what
- id: approve
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: redeem
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol'
  lines:
  - 187
  - 191
  has: _withdraw(_msgSender(), receiver, owner, assets, shares);
  says: redeem burns a holder's shares and pays out the matching assets
  for:
  - notes
- id: withdraw-pays
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol'
  lines:
  - 247
  - 248
  has: SafeERC20.safeTransfer(_asset, receiver, assets);
  says: withdrawals send the vault's asset token to the receiver
  for:
  - notes
- id: rescue-not-asset
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: contracts/IBTC4626.sol
  line: 55
  has: if (address(token) == asset()) revert InvalidToken();
  says: the admin's rescue function cannot move the asset token
  for:
  - notes
- id: code
  code: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  is: contract
  says: the vault's code is deployed at the block
  for:
  - what
- id: no-proxy
  storage: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address runs its own code
  for:
  - notes
- id: permit-selector
  selector: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: no-1271
  selector: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: no-pause
  selector: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  fn: paused()
  absent: true
  says: the code has no pause switch
  for:
  - what
- id: supply
  call: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  fn: totalSupply()(uint256)
  is: '10002'
  says: wiBTC shares in supply at the block
  for:
  - evidence-3
- id: total-assets
  call: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  fn: totalAssets()(uint256)
  is: '10002'
  says: the vault's balance of its asset token at the block
  for:
  - evidence-3
- id: decimals
  source: '0x0c6f294f441661503c237c2317712a0ecd8d2da1'
  file: contracts/IBTC4626.sol
  lines:
  - 37
  - 38
  has: return 8;
  says: shares have 8 decimals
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
- who: r-0c6f294f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrappedIBTC vault (10,002 shares at the block): permit accepts only an ECDSA signature equal
    to the holder, approve the direct twin, no pause, not a proxy. PQ-19 migration notice, INFORMATIONAL (was LOW),
    impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder, approve direct; deadline and nonce only; no paused selector; 10,002 shares read"
  claims: "7a740e0f6c695ae47cdb49ee49c99cd2b6cff778ae941a9f0c50fae6f587de7b"
related: []
---

## What happens

The Wrapped iBTC vault sets an allowance on its shares through approve, or through permit when an ECDSA signature recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Permit has no pause and is open at the block.

## Evidence

- [permit](https://etherscan.io/address/0x0c6f294f441661503c237c2317712a0ecd8d2da1#code) sets the allowance only when ECDSA recovers the holder named in the call, with no ERC-1271 branch.
- [approve](https://etherscan.io/address/0x0c6f294f441661503c237c2317712a0ecd8d2da1#code) sets the caller's own allowance directly, with no signature.
- [The vault](https://etherscan.io/address/0x0c6f294f441661503c237c2317712a0ecd8d2da1#readContract) has 10,002 share units (0.00010002 wiBTC) in supply and holds 10,002 units of its asset token.

## Reviewer notes

### Mechanism

WrappedIBTC (contracts/IBTC4626.sol) inherits OpenZeppelin ERC4626, ERC20Permit, ReentrancyGuard and AccessControlDefaultAdminRules and overrides neither permit nor approve. permit (ERC20Permit.sol lines 49-68) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 139), requires the signer to equal the owner argument and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol lines 136-140) sets the caller's own allowance with no signature. An allowance lets a spender move shares or redeem them for the holder (ERC4626.sol lines 237-238). redeem and withdraw (lines 177-194) burn shares and pay the asset to the receiver; rescueTokens (IBTC4626.sol lines 50-57) is admin-only and cannot move the asset token. No pause, window or cap sits on permit: its only guards are the deadline and the holder's nonce, both taken from the call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 49-68) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 139), no fixed gas amount.
- Ruled out: implementation code unused on its own: the address is not a proxy, the constructor sets the asset and admin at this address, and 10,002 share units are in supply at the block.
- Ruled out: a second signed path: permit is the only recovery in the source; deposit, mint, withdraw, redeem and the role functions act for the caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
