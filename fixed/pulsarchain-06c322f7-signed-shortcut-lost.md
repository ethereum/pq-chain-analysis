---
id: pulsarchain-06c322f7-signed-shortcut-lost
format: 2
title: Pulsar token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06'
  name: PULSARCHAIN
  code: verified
  code_url: https://etherscan.io/address/0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06#code
  copies: 1
  upgradeable: 'no'
  admin: '0x000dbbca3044faae52a5950f3a621e1ccf722402'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 453
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06'
  file: src/tokens/PULSARCHAIN.sol
  lines:
  - 109
  - 111
  has: function approve(address spender, uint256 amount) public override returns (bool) {
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27 units
  for:
  - what
  - whose
- id: creator-bal
  call: '0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000dbbca3044faae52a5950f3a621e1ccf722402'
  is: '1000000000000000000000000000'
  says: the deployer holds the whole supply
  for:
  - what
  - whose
- id: creator
  call: '0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06'
  fn: creator()(address)
  is: '0x000dbbca3044faae52a5950f3a621e1ccf722402'
  says: this address deployed the token
  for:
  - what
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
- who: r-06c322f7, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open; the deployer holds the whole supply at the block: PQ-19, INFORMATIONAL."
  claims: "264e6c4927d5029d6377f6023ccb9e19b8a4e262bd6ba382601ca66220a1d557"
related: []
---

## What happens

The Pulsar (PLR) token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. Permit accepts only the address recovered from the signature, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Its deployer holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x06c322f7adbdda3bc8f70ea9cac2f6afda6bac06#code) recovers the signer with ecrecover and reverts unless it equals the owner; approve needs no signature.

## Reviewer notes

### Mechanism

PULSARCHAIN inherits Solady's ERC20. permit (ERC20.sol lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 453); there is no ERC-1271 branch. Under EIP-8151 an owner whose account has real code recovers to nothing, so permit reverts for it; a 7702 delegation still recovers. approve (PULSARCHAIN.sol lines 109-111, Solady lines 186-208) sets the caller's allowance without a signature, so the same act stays open by a direct call. Under the amended text the owner's wallet can vouch in the transaction. Not upgradeable; owner() only can renounce ownership, which changes nothing in permit. At block 26,438,999 the creator and owner 0x000dbbca…2402 (an account with no code) holds all 1e27 units of supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile gets gas() (line 448), so the price change alone breaks nothing.
- Ruled out: a signature another party holds and acted on: a permit is used once, at the moment it sets an allowance; the holder can still approve directly.
- Ruled out: Permit2: approve and permit fix the Permit2 allowance at infinity (lines 187-195); Permit2's own signature checks are another contract's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
