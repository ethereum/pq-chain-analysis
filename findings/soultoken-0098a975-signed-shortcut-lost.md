---
id: soultoken-0098a975-signed-shortcut-lost
format: 2
title: SOUL holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the holder's own signed shortcut is lost; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0098a975cb994c39477217c213e37931624b2f6e'
  name: SoulToken
  code: verified
  code_url: https://etherscan.io/address/0x0098a975cb994c39477217c213e37931624b2f6e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x0098a975cb994c39477217c213e37931624b2f6e'
  file: ../lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x0098a975cb994c39477217c213e37931624b2f6e'
  file: ../lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner whose tokens are approved
  for:
  - what
  - whose
- id: approve
  source: '0x0098a975cb994c39477217c213e37931624b2f6e'
  file: ../lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deployer-zero
  call: '0x0098a975cb994c39477217c213e37931624b2f6e'
  fn: deployer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: setVeil has run and nobody can change the token's roles
  for:
  - what
- id: no-upgrade
  selector: '0x0098a975cb994c39477217c213e37931624b2f6e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: supply
  call: '0x0098a975cb994c39477217c213e37931624b2f6e'
  fn: totalSupply()(uint256)
  is: '38240000000000000000000'
  says: 38,240 SOUL are held by holders
  for:
  - whose
- id: permit2
  call: '0x0098a975cb994c39477217c213e37931624b2f6e'
  fn: allowance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2 has an unlimited allowance by default
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0098a975, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SoulToken: permit (Solady ERC20) accepts only the holder''s ECDSA signature, no ERC-1271; approve
    stays open directly. Not changeable. Migration notice: INFORMATIONAL (PQ-19), from LOW. Refuter agreed; whose
    (users) backed.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b65640ba727549706960ad570271a7e2b92ff638a0f47646ff86a82728f338f3"
related: []
---

## What happens

SOUL lets a holder approve a spender by ECDSA-signed permit, checked only against the holder's address. Permit has no switch and stays open; nobody can upgrade or reconfigure the token. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x0098a975cb994c39477217c213e37931624b2f6e#code) calls ecrecover and reverts unless the result equals the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x0098a975cb994c39477217c213e37931624b2f6e#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

SoulToken inherits Solady's ERC20. permit (ERC20.sol lines 389-468) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454); there is no ERC-1271 branch. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert. approve (lines 186-209) stores the caller's allowance directly. setVeil has run: deployer() is zero and veil() is set, so no role can change; the code has no upgrade function. The token holds no ETH or priced tokens itself; the money at stake is holders' own balances (total supply 38,240 SOUL).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none (lines 448-456 compare the recovered address with owner only).
- Ruled out: a fixed gas amount: the precompile is called with gas(), so the higher recovery price breaks nothing.
- Ruled out: a rechecked signature: permit consumes the signature at once and bumps the nonce; nothing is checked later.
- Ruled out: Permit2: Solady gives Permit2 an unlimited allowance by default (allowance to Permit2 reads max at the block), a second signed approval path outside this contract.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
