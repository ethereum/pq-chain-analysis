---
id: liquiditygaugev6-bdbc2e72-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and the direct approve call keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-def
  source: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 579
  has: def permit(
  says: the verified source has the EIP-2612 permit taking owner, spender, value, deadline and a v, r, s signature
  for:
  - what
- id: permit-match
  source: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder named in the call; a zero recovery
    fails
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: permit sets that holder's own allowance
  for:
  - evidence-1
  - what
  - whose
- id: approve-direct
  source: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 531
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance from msg.sender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-custody
  source: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit moves the depositor's pool tokens into the gauge, so balances are depositors' own funds
  for:
  - whose
- id: permit-fn
  selector: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: version-fn
  call: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  fn: version()(string)
  is: v6.1.0
  says: the running code is the v6.1.0 gauge the verified source describes
  for:
  - notes
- id: no-1271
  bytecode: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the gauge''s total supply is zero at the block: no deposits are held'
  for:
  - evidence-3
  - what
- id: lp-balance
  call: '0x88830ead8a5c4506b8fd874a7234ae8628c7130f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  is: 0
  says: the gauge's pool-token (SPANKME) balance is zero at the block
  for:
  - evidence-3
  - what
- id: killed-fn
  call: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
- id: no-proxy
  storage: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: factory-fn
  call: '0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf'
  fn: factory()(address)
  is: '0x98EE851a00abeE0d95D08cF4CA2BdCE32aeaAF7F'
  says: the gauge names this factory as its creator
  for:
  - project
- id: team-ref
  ref: https://github.com/curvefi/twocrypto-ng/blob/abc3d308fbcf474857f31b41a90bdccfee0b7389/deployments.yaml#L46
  says: Curve's own twocrypto-ng repository names that factory as its ethereum mainnet factory
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdbc2e72, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve LiquidityGaugeV6 (SPANKME gauge): permit asserts ecrecover(digest) == _owner (line 573) with
    no ERC-1271 fallback while approve sets the caller''s own allowance unsigned; the gauge is live, not killed,
    and empty at block 26438999 (totalSupply 0, LP balance 0), so no depositor''s allowance is at stake today. INFORMATIONAL
    PQ-19 migration notice (fix: use approve directly or keep an EIP-7702 delegation). Kept as a candidate: the
    author''s open question (which contract made the single call in the 90 days to the block, and did it reach permit)
    cannot be answered with the reads a lane may make (no traces), and it does not affect any claim the card makes
    - the mechanism, rating and empty state are all checked. No corrections: the refuter agreed on every part.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit asserts ecrecover == the owner named in the call (line 573) with both ERC-1271 selectors absent from the runtime code, approve sets the caller's allowance unsigned, and the gauge is live, not killed, and empty (totalSupply 0, LP balance 0). The card stays honestly a candidate: its one open question (who made the single 90-day-old call) cannot be answered without traces and affects no claim the card makes."
  claims: "146ee5f0b69ade6f32a74148f8877922b9fee8df3d1ab0570280815742092f47"
related: []
---

## What happens

The Curve gauge holds no deposits at the block; a holder approves a spender by signed permit or a direct approve call. permit requires ecrecover to return the holder named in the call, with no ERC-1271 fallback. A holder whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf#code) requires ecrecover(digest, v, r, s) to equal the holder named in the call; no ERC-1271 selector is in the code, and an EIP-7702 delegation still recovers.
- [approve](https://etherscan.io/address/0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf#code) sets the caller's own allowance with no signature.
- The [gauge](https://etherscan.io/address/0xbdbc2e72fbad709d231da84bf7c0f4a3ef18eccf) is live and not killed; its total supply and pool-token balance are zero at the block.

## Reviewer notes

### Mechanism

permit (lines 534-579) checks the deadline, builds the EIP-712 digest from the gauge's stored domain separator and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573) before setting allowance[_owner][_spender] and the nonce (lines 575-576). Under EIP-8151 the recovery returns nothing when the recovered account holds real code, so permit reverts for owners whose accounts take real code; an account with an EIP-7702 delegation still recovers. approve (lines 514-531) sets allowance[msg.sender][_spender] (line 527) with no signature, and increaseAllowance and decreaseAllowance also act from msg.sender, so the act stays open to the account itself. The ERC-1271 interface (lines 27-28) is declared but never called, though the permit docstring claims smart-wallet support; neither isValidSignature selector is in the runtime code. deposit moves the depositor's pool tokens into the gauge (line 430), so a permit allowance reaches depositors' own balances. At the block the gauge is not killed, totalSupply() and its pool-token balance are 0, and version() reads the source's v6.1.0. Permit holds the only ecrecover in the verified source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-check path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code and permit's source has no branch asking the owner's contract; the declared interface is never used.
- Ruled out: A proxy or an unused implementation: the EIP-1967 implementation and beacon slots are empty, the twocrypto factory created the gauge directly (tx 0x7136b2a454e870499abd5ee95de094b601a31e6a5a5def09b2d9bab50b1f6a95), the dossier counts one address running this code, and version() matches the source.
- Ruled out: PQ-15, PQ-16, PQ-17, PQ-20 and PQ-21 do not fit: permit checks the signature in the same call that grants the allowance and compares the recovery with the owner named in the call; no key is stored and this is not account logic.
- Ruled out: PQ-14 does not fit: the recovery at line 573 is a plain ecrecover call with no fixed gas stipend, and the scan records no gas constant.
- Ruled out: A failure with nobody migrating: permit reverts only when the recovered account itself has real code; no replay of this family's transactions is on record.
- Ruled out: Depositor money at stake today: totalSupply() and the gauge's pool-token balance are 0 at the block, so the notice is for holders who deposit later.

### Questions

- What called this gauge in the 90 days to the block (one call, the last at block 26,302,230), and did it reach permit? No transaction in that block targets the gauge directly, so the call came from another contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
