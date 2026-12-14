---
id: ximx-363b2dea-signed-shortcut-lost
format: 2
title: xIMX holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  name: xIMX
  project: impermax
  code: verified
  code_url: https://etherscan.io/address/0x363b2deac84f0100d63c7427335f8350f596bf59#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell xIMX holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  file: xIMX.sol
  lines:
  - 284
  - 285
  has: 'recoveredAddress == owner, "Impermax: INVALID_SIGNATURE"'
  says: permit recovers the signer with ecrecover and reverts unless it is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  source: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  file: xIMX.sol
  lines:
  - 290
  - 292
  has: _approve(owner, spender, value);
  says: permit checks the signature, then sets the named holder's allowance
  for:
  - notes
- id: approve
  source: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  file: xIMX.sol
  lines:
  - 257
  - 259
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: project
  source: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  file: xIMX.sol
  line: 285
  has: 'Impermax: INVALID_SIGNATURE'
  says: the verified source names Impermax
  for:
  - project
- id: no-1271
  selector: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: underlying
  call: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  fn: underlying()(address)
  is: '0x7b35Ce522CB72e4077BaeB96Cb923A5529764a00'
  says: the staked token is 0x7b35...4a00
  for:
  - what
- id: underlying-name
  call: '0x7b35ce522cb72e4077baeb96cb923a5529764a00'
  fn: symbol()(string)
  is: IMX
  says: the staked token is IMX
  for:
  - notes
- id: imx-held
  call: '0x7b35ce522cb72e4077baeb96cb923a5529764a00'
  fn: balanceOf(address)(uint256)
  args:
  - '0x363b2deac84f0100d63c7427335f8350f596bf59'
  is: '8744520337922640559742604'
  says: the contract holds about 8.74 million IMX staked by xIMX holders
  for:
  - what
  - whose
- id: supply
  call: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  fn: totalSupply()(uint256)
  is: '6140730663712033518066862'
  says: about 6.14 million xIMX exist
  for:
  - notes
- id: holder-1
  call: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16c19dcc764767909059b29cccd0448f4c8819df'
  is: '328221178565385088342'
  says: a user account holds about 328 xIMX
  for:
  - whose
- id: holder-2
  call: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
  is: '474903255355218244'
  says: another user account holds about 0.47 xIMX
  for:
  - whose
- id: holder-1-code
  code: '0x16c19dcc764767909059b29cccd0448f4c8819df'
  is: delegation
  says: that holder's account has an EIP-7702 delegation, not real code
  for:
  - notes
- id: nonce-used
  call: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  fn: nonces(address)(uint256)
  args:
  - '0x16c19dcc764767909059b29cccd0448f4c8819df'
  is: '1'
  says: this holder has used permit once
  for:
  - evidence-3
  - what
- id: permit-tx
  tx: '0xfac919915c99d68d1f87204f6f48ef1501242d98ea55963fd49db18dd3a04072'
  to: '0x363b2deac84f0100d63c7427335f8350f596bf59'
  ok: true
  says: a permit call to this token succeeded at block 17,283,573 (2023-05-18)
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-363b2dea, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "501db347302e47065bc0ad2f164decbe230a0f69a39e90b14308f8e3d4e5c14a"
related: []
---

## What happens

Impermax's xIMX holds staked IMX and sets an allowance by approve, or when an ECDSA signature to permit recovers the holder. Permit is open; a holder used it in May 2023. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x363b2deac84f0100d63c7427335f8350f596bf59#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x363b2deac84f0100d63c7427335f8350f596bf59#code) sets the caller's own allowance directly, with no signature.
- [A permit](https://etherscan.io/tx/0xfac919915c99d68d1f87204f6f48ef1501242d98ea55963fd49db18dd3a04072) sent by a holder succeeded in May 2023.

## Reviewer notes

### Mechanism

xIMX (a PoolToken over ImpermaxERC20, a UniswapV2ERC20 copy) has permit (lines 290-293), which calls _checkSignature (lines 275-286): it checks the deadline, hashes the EIP-712 permit with the owner's next nonce, calls ecrecover with all remaining gas, and requires the recovered address to be nonzero and equal to the owner argument, then sets that owner's allowance. There is no ERC-1271 branch. approve (lines 257-260) sets the caller's own allowance with no signature, so a holder whose account takes real code sets the same allowance by a direct call. At block 26,438,999 the contract holds 8,744,520 IMX (its underlying, Impermax) equal to totalBalance, against 6,140,730 xIMX in supply; holders redeem IMX through redeem. The factory recorded at construction has no powers over permit or approve: the contract has no owner or admin functions and is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: _checkSignature has none (lines 275-286) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: implementation code unused on its own: not a proxy, the constructor set its state, it holds 8.7 million IMX and holders hold xIMX at the block.
- Ruled out: a path closed for good: permit has no pause or switch, and a holder used it (nonce 1).
- Ruled out: a second signed path: the source has no other recovery than permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
