---
id: pendleerc4626noredeemwithadaptersy-4d654f25-signed-shortcut-lost
format: 2
title: SY-superUSDC permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d654f255d54637112844bd8802b716170904fee'
  name: PendleERC4626NoRedeemWithAdapterSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xb9cdea29f7f976ce1a50944f3b6d0569ee88d9c4#code
  proxy_of: '0xb9cdea29f7f976ce1a50944f3b6d0569ee88d9c4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code; permit then
  fails for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb9cdea29f7f976ce1a50944f3b6d0569ee88d9c4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb9cdea29f7f976ce1a50944f3b6d0569ee88d9c4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pendle
  source: '0xb9cdea29f7f976ce1a50944f3b6d0569ee88d9c4'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Adapter/extensions/PendleERC4626NoRedeemWithAdapterSY.sol
  line: 10
  has: contract PendleERC4626NoRedeemWithAdapterSY is
  says: the verified implementation is Pendle's SY contract
  for:
  - project
  - what
- id: mint
  source: '0xb9cdea29f7f976ce1a50944f3b6d0569ee88d9c4'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints the token to the depositor's receiver
  for:
  - whose
- id: supply
  call: '0x4d654f255d54637112844bd8802b716170904fee'
  fn: totalSupply()(uint256)
  is: '1073230031871'
  says: holders hold 1,073,230 SY tokens at the block
  for:
  - whose
- id: held
  call: '0xf6ebea08a0dfd44825f67fa9963911c81be2a947'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4d654f255d54637112844bd8802b716170904fee'
  is: '1073230031871'
  says: the token holds vault shares equal to its supply, backing the holders' tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4d654f25, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle''s SY-superUSDC proxy (verified PendleERC4626NoRedeemWithAdapterSY, backed by holders''
    superUSDC vault shares equal to its supply): permit checks one ECDSA signature against the owner, with no ERC-1271
    path; approve stays open and pause does not block it. A PQ-19 migration notice, INFORMATIONAL (added at LOW).
    The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit only accepts ECDSA.recover == owner (PendleERC20PermitUpg.sol:51-52, no ERC-1271); approve (PendleERC20Upg.sol:144-146) stays direct; symbol SY-superUSDC, unpaused at block"
  claims: "8bf39cd7601b25edf64e7cd60df1d578144046a9d9067bcea8b7601d06f465e1"
related: []
---

## What happens

This Pendle wrapper token lets a holder approve a spender by a signed permit, checked only with ECDSA. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve call works for everyone.

## Evidence

- [permit](https://etherscan.io/address/0xb9cdea29f7f976ce1a50944f3b6d0569ee88d9c4#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The proxy runs PendleERC4626NoRedeemWithAdapterSY. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 hash, calls ECDSA.recover and requires the result to equal owner, then sets the allowance. There is no ERC-1271 branch. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's allowance directly. At the block the token is not paused, holds 1,073,230.031871 superUSDC vault shares equal to its total supply, and deposit mints shares to the depositor's receiver, so the shares are users'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none (lines 36-55 only call ECDSA.recover).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a pause blocking the direct path: paused() is false at the block, and _approve does not run the transfer hook.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
