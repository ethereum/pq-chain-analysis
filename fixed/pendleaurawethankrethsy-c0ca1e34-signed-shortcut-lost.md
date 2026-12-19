---
id: pendleaurawethankrethsy-c0ca1e34-signed-shortcut-lost
format: 2
title: Aura ankrETH-WETH SY permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  name: PendleAuraWethAnkrethSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 53
  - 54
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery behind permit is a call to the ecrecover precompile
  for:
  - what
- id: approve-direct
  source: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 135
  - 137
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the allowance of the caller, msg.sender, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 43
  - 58
  has: _mint(receiver, amountSharesOut);
  says: a deposit takes the caller's tokens and mints shares to the receiver it names
  for:
  - whose
- id: pause-gate
  source: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 196
  - 200
  has: function _beforeTokenTransfer( address, address, uint256 ) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve or permit
  for:
  - notes
- id: yield-token
  call: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  fn: yieldToken()(address)
  is: '0x8a34b5ad76f528bfec06c80d85ef3b53da7fc300'
  says: the token wraps the Balancer ankrETH-WETH pool LP
  for:
  - what
- id: supply
  call: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  fn: totalSupply()(uint256)
  is: '399052094005040981'
  says: 0.399 shares are outstanding at the block
  for:
  - evidence-2
  - whose
- id: backing
  call: '0x9c1d839ff75ac60e7c507f78607f006c021b9baf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  is: '399052094005040981'
  says: the contract's staked balance in the pool's Aura staking contract equals its shares outstanding
  for:
  - evidence-2
  - whose
- id: not-paused
  call: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: name
  call: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  fn: name()(string)
  is: SY ankrETH-WETH_BalancerLP Aura
  says: the token's name at the block
  for:
  - what
- id: permit-sel
  selector: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: approve-sel
  selector: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - what
- id: no-1271
  bytecode: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: team
  ref: https://github.com/pendle-finance/Pendle-SY-Public/blob/c3151a1737376bacba94a0298484b55953d8bc37/deployments/1-markets/deprecated/BALANCER-LP-AURA-ANKRETH-WETH-MARCH-28-2024.json
  says: Pendle's own repository lists this address as the SY of its ankrETH-WETH Aura market
  for:
  - project
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change''s spec: recovery returns the address only for empty code or a 7702 delegation indicator'
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0ca1e34, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY token for the ankrETH-WETH Aura market: its permit recovers with ECDSA and requires the
    signer to equal the owner named in the call, with no ERC-1271 path in the 23,281-byte runtime code, while approve
    stays open. INFORMATIONAL PQ-19 migration notice (fix: approve directly or keep an EIP-7702 delegation); no
    permit transaction is cited and permit is proven present by source, selector and bytecode checks. whose=users
    rests on the staked Aura position (0.399) equaling the share supply exactly; value.usd is 0 only because that
    LP token is unpriced - the card does not say it holds nothing. project=pendle is backed by a ref to Pendle''s
    own deployment file naming this address (pinned commit). No corrections: the refuter re-checked the staking
    balance, non-proxy status and direct path, and agreed.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit recovers with OpenZeppelin ECDSA.recover and requires the signer to equal the owner named in the call with no ERC-1271 path, approve sets the caller's allowance unsigned, and the staked Aura balance equals the 0.399 shares outstanding so holders' funds back the token. The empty whose is allowed: value.usd is 0 because the backing LP token is unpriced. project=pendle rests on the team's own pinned deployment file."
  claims: "6b3d28ebb73e854fcefaac0ab72c633ed53fb7ddb3fd6bd9b701ff99f73060c4"
related: []
---

## What happens

This Pendle token wraps the Balancer ankrETH-WETH pool LP and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc0ca1e345be44ea2c83202222e5084ae3a01e9dc#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.
- The [pool tokens staked in Aura](https://etherscan.io/address/0x9c1d839ff75ac60e7c507f78607f006c021b9baf) for this contract equal its 0.399 shares outstanding.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-57) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile, ECDSA.sol line 157; a zero result reverts) and requires it to equal the owner named in the call, then sets the owner's allowance (line 56). Under EIP-8151 the precompile returns nothing when the recovered account holds real code, so permit reverts for an owner whose account takes real code; a 7702 delegation still recovers (the change's spec). approve (PendleERC20.sol lines 135-138) sets msg.sender's allowance with no signature, so the same act stays open by a direct call. The token is SY ankrETH-WETH_BalancerLP Aura (PendleAuraWethAnkrethSY over SYBase): deposit (SYBase.sol lines 43-59) takes the caller's tokens and mints shares to the receiver it names, and the Aura SY's _deposit (PendleAuraBalancerStableLPSY.sol line 81) stakes the pool tokens through the Aura Booster, so the staked position backs the shares; at the block 0.399 shares are outstanding and the staked balance equals them. The owner can pause (onlyOwner, SYBase.sol lines 188-194); the pause sits in _beforeTokenTransfer (SYBase.sol lines 196-200), which approve and permit do not call, and paused() is false at the block. No other function recovers a signer: permit's is the only ecrecover-like call in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all remaining gas; this is not a fixed-gas case.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: a proxy or upgrade: the tool reads no proxy behind this address and reads it not upgradeable; it is a constructor-deployed token with its own state (0.399 shares outstanding).
- Ruled out: another signed path or a second recovery: the only signature check in the verified source is permit's recovery, compared with the owner named in the call.
- Ruled out: the address being implementation code that nothing uses: it is a live token with its own supply and staked position, and one call in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
