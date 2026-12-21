---
id: pendlemarket-34280882-signed-shortcut-lost
format: 2
title: Pendle market LP holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34280882267ffa6383b363e278b027be083bbe3b'
  name: PendleMarket
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x34280882267ffa6383b363e278b027be083bbe3b#code
  copies: 38
  family: 17e77bf52d9e88d17d7dc6181212e91c
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 224
impact: liveness
action: Tell LP holders whose accounts take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x34280882267ffa6383b363e278b027be083bbe3b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the Permit message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x34280882267ffa6383b363e278b027be083bbe3b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 54
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner, and only then is the allowance set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x34280882267ffa6383b363e278b027be083bbe3b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 159
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature, so permit reverts
  for:
  - what
- id: approve
  source: '0x34280882267ffa6383b363e278b027be083bbe3b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 145
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x34280882267ffa6383b363e278b027be083bbe3b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
- id: no-1271
  selector: '0x34280882267ffa6383b363e278b027be083bbe3b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - notes
- id: lp-mint
  source: '0x34280882267ffa6383b363e278b027be083bbe3b'
  file: contracts/pendle/contracts/core/Market/PendleMarket.sol
  line: 122
  has: _mint(receiver, netLpOut);
  says: LP tokens are minted to the liquidity providers who add liquidity
  for:
  - whose
- id: supply
  call: '0x34280882267ffa6383b363e278b027be083bbe3b'
  fn: totalSupply()(uint256)
  is: '955639599658746480071'
  says: LP tokens exist at the block
  for:
  - what
  - whose
- id: not-expired
  call: '0x34280882267ffa6383b363e278b027be083bbe3b'
  fn: isExpired()(bool)
  is: false
  says: the market has not expired at the block
  for:
  - what
- id: team
  source: '0x34280882267ffa6383b363e278b027be083bbe3b'
  file: contracts/pendle/contracts/core/Market/PendleMarket.sol
  line: 18
  has: contract PendleMarket is PendleERC20Permit, PendleGauge, IPMarket {
  says: the verified source names Pendle as the code's team
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34280882, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle market LP token: permit accepts only an ECDSA signature recovered to the owner, no ERC-1271;
    approve stays direct. A holder whose account takes real code loses only permit. A migration notice: INFORMATIONAL
    PQ-19 (was LOW). Market unexpired, LP supply about 955.6. The 37 other copies are not covered. No corrections
    by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ECDSA.recover == owner (PendleERC20Permit.sol:53-56, no 1271 selector) while approve stays direct (PendleERC20.sol:145-147); supply > 0, not expired"
  claims: "3adc4767b378154c31d4406f567209239d4e67b9e6eadf6b32c71773fd5c9635"
related: []
---

## What happens

This Pendle market's LP token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code fails the permit check; an EIP-7702 delegation keeps working, and approve still works. LP tokens are held and the market has not expired.

## Evidence

- [permit](https://etherscan.io/address/0x34280882267ffa6383b363e278b027be083bbe3b#code) recovers the signer with ECDSA and requires it to equal the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0x34280882267ffa6383b363e278b027be083bbe3b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

PendleMarket inherits PendleERC20Permit. permit (PendleERC20Permit, lines 36-57) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal owner, then calls _approve(owner, spender, value). ECDSA.recover reverts when ecrecover returns zero (lines 157-159), which is what EIP-8151 returns for an account with real code, so permit reverts for such an owner. There is no ERC-1271 path. approve (PendleERC20, lines 145-149) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. PendleMarket overrides neither permit nor approve. LP tokens are minted to liquidity providers in mint (PendleMarket line 122). At block 26,438,999 the address is not a proxy, totalSupply is above zero and isExpired() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and permit has no code-size branch (lines 36-57).
- Ruled out: a gas amount fixed in the code: ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards the gas left; the scanner found no fixed gas constant.
- Ruled out: a dormant or closed path: totalSupply is above zero and the market is not expired at the block; permit has no pause guard.
- Ruled out: a signature another party holds and acts on later: the permit is checked and used in the same call.
- Ruled out: the 37 other addresses running this code: each is its own row and was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
