---
id: liquiditygaugev6-e059699a-signed-shortcut-lost
format: 2
title: Curve litfxSAVE gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed approval breaks once a holder's account takes real code; approve still works, and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe059699aa2baf7a4bc862f85bb36535cf2872e51#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the allowance only when the recovered signer equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: a holder's deposit comes back by a direct call, so nothing is locked
  for:
  - justification
- id: erc1271-attempt
  call: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000999'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 9999999999
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  override:
    '0x0000000000000000000000000000000000000999':
      code: '0x631626ba7e6000526004601cf3'
  says: 'executed: with the owner given code that answers the ERC-1271 magic, permit still reverts, so it does not
    ask the owner''s contract'
  for:
  - evidence-1
- id: magic-absent
  bytecode: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  has: 1626ba7e
  absent: true
  says: the deployed code never contains the final ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: lp
  call: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  fn: name()(string)
  is: Curve.fi litfxSAVE Gauge Deposit
  says: the gauge's token is the Curve.fi litfxSAVE gauge deposit, so the address is initialized and in use
  for:
  - what
- id: supply
  call: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0x32f41a1e6781bcd00a0af83e83d3bc4c7de498dd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - notes
- id: killed
  call: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block; its deposit path is open
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns nothing from the recovery when the account's raw code is real, so an EIP-7702 delegation
    still recovers
  for:
  - evidence-2
  - what
- id: vouch
  ref: https://github.com/ethereum/EIPs/blob/78597b809ff30dec636687e60885710b3d227972/EIPS/eip-8151.md
  says: a later revision of the change, merged after the block, lets an account with code vouch for single signatures
    from its own code
  for:
  - notes
- id: deposit
  source: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposits credit gauge tokens to the depositing user
  for:
  - whose
- id: team
  source: '0xe059699aa2baf7a4bc862f85bb36535cf2872e51'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e059699a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve litfxSAVE gauge (litUSD/fxSAVE pool): permit is ECDSA-only
    (assert ecrecover(...) == _owner, line 573) with approve (line 527) and withdraw (line 459) as ungated direct
    calls, so a holder whose account takes real code loses only the signed path; an executed eth_call with the owner
    overridden to magic-returning code still reverts, and the ERC-1271 selector is absent from the 10,725-byte code
    despite the docstring''s claim; the gauge is live but empty at block 26438999 (totalSupply 0, is_killed false,
    0 LP, 0 ETH) and not a proxy; a later EIP-8151 revision (PR 12862, after the pinned spec commit) adding an account-controlled
    vouch is disclosed in the Reviewer notes only; confirmed INFORMATIONAL PQ-19 migration notice. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: every claim is backed by a check re-run at the block (permit's assert at line 573, approve at 527, withdraw at 459, supply/LP/ETH/killed zero at the block, the real ERC-1271 selector absent from bytecode, and an executed eth_call with the owner overridden to magic-returning code that still reverts), whose is backed by the deposit check, and the later vouch revision is disclosed in the Reviewer notes with a pinned ref rather than claimed on the card. A migration notice is INFORMATIONAL."
  claims: "bb417c9c4f1c385ea539b77e65ef4bc31bd71625c10543c3b5a4dfddc4061526"
related: []
---

## What happens

This Curve gauge for litUSD/fxSAVE deposits lets a holder approve a spender by permit signature or by a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps working. Nobody holds its token at the block.

## Evidence

- [permit](https://etherscan.io/address/0xe059699aa2baf7a4bc862f85bb36535cf2872e51#code) requires the ECDSA signer to equal the named owner and has no ERC-1271 path; approve sets the allowance for the caller.
- [The change](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) makes the recovery return nothing for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the nonce (line 576). The assert rejects the empty recovery too: _owner must be non-zero (line 558). Under the change the precompile returns nothing when the recovered account's raw code is real, so the assert fails for a holder that has migrated; a delegation indicator still recovers. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (line 527), and withdraw returns the holder's deposit directly (line 459), so nothing is locked. The docstring (line 547) and the declared interface (lines 27-28) suggest ERC-1271 support, but the deployed code contains neither ERC-1271 selector and, with the owner replaced by a contract that answers the magic value 0x1626ba7e, permit still reverts. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token, killing is not set and its ETH balance is 0. The study's scan counts one recovery site in this code, at permit. A later revision of the change lets an account with code vouch for single signatures from its own code, which a holder's new wallet could use to keep the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring (line 547) says permit supports ERC-1271 wallets, but the deployed code contains neither ERC-1271 selector, and with the owner given code that answers the magic value permit still reverts.
- Ruled out: a fixed gas amount beside this notice: the code gives the recovery no fixed gas amount (the study's scan records no constant), and the dossier lists no replayed transaction for this gauge.
- Ruled out: an uninitialized or unused address: the gauge's name and lp_token are set on chain at the block.
- Ruled out: a stored-signer shape: permit compares the recovered address with the user named in the call, and approve does the same act directly, so this is the lost-shortcut shape, not a stored or fixed signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
