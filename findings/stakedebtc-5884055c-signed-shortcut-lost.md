---
id: stakedebtc-5884055c-signed-shortcut-lost
format: 2
title: Staked eBTC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  name: StakedEbtc
  code: verified
  code_url: https://etherscan.io/address/0x5884055ca6cacf53a39da4ea76dd88956bafaee0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell steBTC holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the EIP-712 permit with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 154
  - 156
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - evidence-1
- id: no-1271
  selector: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: name
  call: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  fn: name()(string)
  is: Staked eBTC Token
  says: the token calls itself Staked eBTC Token
  for:
  - what
- id: asset
  call: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  fn: asset()(address)
  is: '0x661c70333AA1850CcDBAe82776Bb436A0fCfeEfB'
  says: the vault's asset is the token at 0x661c…EfB
  for:
  - what
- id: asset-name
  call: '0x661c70333aa1850ccdbae82776bb436a0fcfeefb'
  fn: symbol()(string)
  is: EBTC
  says: the vault's asset calls itself EBTC
  for:
  - evidence-3
- id: held
  call: '0x661c70333aa1850ccdbae82776bb436a0fcfeefb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  is: '61507897575601970'
  says: the vault holds 0.0615 eBTC (18 decimals)
  for:
  - evidence-3
  - whose
- id: supply
  call: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  fn: totalSupply()(uint256)
  is: '60239042509930259'
  says: 0.0602 vault shares (18 decimals) exist at the block
  for:
  - evidence-3
  - whose
- id: mint
  source: '0x5884055ca6cacf53a39da4ea76dd88956bafaee0'
  file: lib/solmate/src/tokens/ERC4626.sol
  lines:
  - 46
  - 53
  has: _mint(receiver, shares);
  says: deposit takes the depositor's asset and mints vault shares to the receiver
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5884055c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: staked eBTC vault share permit (solmate) ECDSA-only, approve open; whose users
    (0.0615 eBTC equals totalBalance owed to depositors). LOW -> INFORMATIONAL. Refuter agrees. Lead: eBTC token
    0x661c7033 permit used by depositWithSignature.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stakedebtc-5884055c-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "4d45a838ba035e706eb478c5cf5c224efec47c85078900ab90b671a13784d1a2"
related: []
---

## What happens

Staked eBTC is a vault share token whose permit sets a holder's allowance from the holder's ECDSA signature. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0x5884055ca6cacf53a39da4ea76dd88956bafaee0#code) recovers the signer with ecrecover and requires it to be the holder named in the call.
- [approve](https://etherscan.io/address/0x5884055ca6cacf53a39da4ea76dd88956bafaee0#code) sets the caller's own allowance with no signature.
- The [vault](https://etherscan.io/address/0x5884055ca6cacf53a39da4ea76dd88956bafaee0#readContract) holds 0.0615 eBTC against 0.0602 shares issued to depositors.

## Reviewer notes

### Mechanism

StakedEbtc inherits LinearRewardsErc4626, which inherits solmate ERC4626 and solmate ERC20. permit (solmate ERC20.sol, lines 116-160) checks only the deadline (line 125), recovers the EIP-712 Permit signer with the ecrecover precompile, forwarding all gas (line 130), requires it to be non-zero and equal to the owner argument (line 154), and sets allowance[owner][spender]. No ERC-1271 path exists. approve (lines 68-69) sets allowance[msg.sender][spender] with no guard, so a holder whose account takes real code keeps the same right by calling approve. The vault's eBTC (asset() at the block) backs shares minted to depositors by deposit (ERC4626.sol, line 53).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the runtime code.
- Ruled out: a fixed gas amount: permit calls ecrecover through Solidity's builtin, which forwards all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: depositWithSignature (LinearRewardsErc4626.sol, lines 342-367) calls the eBTC token's own permit inside try/catch, then deposits; that signature is checked by the eBTC token, not here, and a depositor can approve eBTC directly instead.
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL, and the requiresAuth functions (donate, sweep, setMaxDistributionPerSecondPerAsset, setMintingFee) do not touch permit or allowances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
