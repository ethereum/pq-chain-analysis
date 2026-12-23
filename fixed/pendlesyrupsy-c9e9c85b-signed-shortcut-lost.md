---
id: pendlesyrupsy-c9e9c85b-signed-shortcut-lost
format: 2
title: SY Syrup USDC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  name: PendleSyrupSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xc9e9c85b33e87fde85c44dbf72b4b842a071551d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Tell holders and integrators to use approve instead of permit for accounts that move to real code.
evidence_level: source
checks:
- id: name
  source: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Syrup/PendleSyrupSY.sol
  line: 6
  has: contract PendleSyrupSY is PendleERC4626NotRedeemableToAssetSY
  says: the verified contract is PendleSyrupSY, Pendle's SY wrapper
  for:
  - name
  - project
  - what
- id: recover
  source: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner and then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitfn
  source: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 34
  - 43
  has: require(block.timestamp <= deadline
  says: permit's only guard before the signature is the deadline; it has no pause modifier
  for:
  - what
- id: approve
  source: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pausehook
  source: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates token transfers only
  for:
  - what
- id: paused
  call: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: transfer
  source: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 106
  - 108
  has: _transfer(owner, to, amount);
  says: holders move their own SY balances
  for:
  - whose
- id: supply
  call: '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  fn: totalSupply()(uint256)
  is: '119237427912'
  says: 119,237 SY are held by holders at the block
  for:
  - whose
- id: held
  call: '0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9e9c85b33e87fde85c44dbf72b4b842a071551d'
  is: '119237427912'
  says: the SY holds syrupUSDC equal to its supply, backing holders' shares
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9e9c85b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleSyrupSY: permit ECDSA-only and live, not paused; approve works; project pendle from the
    verified source. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PendleSyrupSY: permit ECDSA-only, live, not paused; approve works; project from verified source. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "35b75cac8427253738c89746892d7d71d1f1ccc37de1255066a46360d6665ce1"
related: []
---

## What happens

Pendle's SY Syrup USDC token lets holders approve a spender by an ECDSA-signed permit or by calling approve. Permit is live: it has no pause check and transfers are not paused. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc9e9c85b33e87fde85c44dbf72b4b842a071551d#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0xc9e9c85b33e87fde85c44dbf72b4b842a071551d#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile, no ERC-1271 branch) and requires signer == owner, then calls _approve. approve (PendleERC20.sol, lines 129-133) calls _approve for msg.sender. Pause (SYBase.sol, lines 162-170) gates only token transfers through _beforeTokenTransfer; neither permit nor approve checks it, and paused() is false at the block. The signing key is each holder's own: no stored key exists, and the owner (0x2ad631f7...) can pause transfers but cannot sign or approve for a holder. The SY holds 119,237.427912 syrupUSDC, equal to its total supply, which belongs to SY holders who redeem or transfer their own balances.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (PendleERC20Permit.sol, lines 34-53).
- Ruled out: a stored or replaceable signer: the recovered address is compared with the owner argument only.
- Ruled out: a rated issue under EIP-8151 alone: ECDSA.recover calls ecrecover with all remaining gas; no fixed gas amount and no replays are listed for this code.
- Ruled out: an implementation used only by proxies: the address is the token itself (not a proxy, supply 119,237 SY and 49 calls in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
