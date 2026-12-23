---
id: error-237ef894-signed-shortcut-lost
format: 2
title: ERROR token holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; approve by a direct call
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  name: ERROR
  code: verified
  code_url: https://etherscan.io/address/0x237ef894f6d185cad267a6067417bdd4cf980824#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8233873ee35547097ccb9098adbab955d7120ee8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code; permit stops
  for them.
evidence_level: source
checks:
- id: permitfn
  source: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  file: ERROR.sol
  line: 1401
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - what
- id: recover
  source: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  file: ERROR.sol
  line: 1425
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  file: ERROR.sol
  line: 1449
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  file: ERROR.sol
  line: 1453
  has: allowance[recoveredAddress][spender_] = value_;
  says: a valid permit sets the holder's own allowance
  for:
  - what
  - whose
- id: approve
  source: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  file: ERROR.sol
  line: 1241
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permittx
  tx: '0x991a2835f61dbb4c729fd002073f0ee0ca33baf004f2f18397ae25dcc6ca105f'
  to: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  ok: true
  says: a permit call to this token succeeded
  for:
  - evidence-3
- id: pairbal
  call: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  fn: balanceOf(address)(uint256)
  args:
  - '0xD2aCF6423BF19F920087329c87a9F4d86c1E0611'
  is: '10645727969297100167'
  says: the token is held by parties other than the team, such as its Uniswap pair
  for:
  - whose
- id: enabled
  call: '0x237ef894f6d185cad267a6067417bdd4cf980824'
  fn: transfersEnable()(bool)
  is: 'true'
  says: transfers are enabled at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-237ef894, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERROR token: permit (line 1449) accepts only an ecrecover result equal to the holder, with no
    ERC-1271 path; a holder whose account takes real code loses permit, while erc20Approve (line 1241) sets the
    caller''s allowance directly with no guard. Re-rated LOW to INFORMATIONAL PQ-19. Refuter agreed with no objections;
    no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: source lines show permit's ecrecover must equal the holder and erc20Approve sets the caller's allowance directly; no ERC-1271 path. INFORMATIONAL PQ-19 fits."
  claims: "eb8544c860f71f7bcba7bc935fa770be5e8241684674b1f2dc02935a0cd1574a"
related: []
---

## What happens

The ERROR token lets a holder grant an allowance by a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x237ef894f6d185cad267a6067417bdd4cf980824#code) recovers the signer with ecrecover and requires it to equal the holder, with no other way to sign.
- [erc20Approve](https://etherscan.io/address/0x237ef894f6d185cad267a6067417bdd4cf980824#code) sets the caller's allowance directly, without a signature.
- A [permit](https://etherscan.io/tx/0x991a2835f61dbb4c729fd002073f0ee0ca33baf004f2f18397ae25dcc6ca105f) signed by a holder succeeded on this token.

## Reviewer notes

### Mechanism

permit (ERC404 base, lines 1401-1457) checks the deadline, refuses ERC-721 ids and the zero spender, then recovers the EIP-712 Permit digest with ecrecover (line 1425), reverts unless the recovered address equals owner_ (line 1449), and sets allowance[owner_][spender_] (line 1453). There is no ERC-1271 branch. erc20Approve (lines 1232-1246) sets allowance[msg.sender][spender_] for the caller with no signature, and approve routes to it for amounts that are not ERC-721 ids. Under EIP-8151 a holder whose account has real code no longer recovers, so its permits revert; it keeps the direct approve and transfer. Transfers are enabled at the block and the token has a supply of 404 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1401-1457), so this is a notice, not a disproof.
- Ruled out: a fixed gas amount: permit calls ecrecover through Solidity with all gas, no constant.
- Ruled out: a signature held and acted on by another party: a permit is consumed when submitted; nothing re-checks it later.
- Ruled out: dormancy: transfersEnable() is true and the owner key 0x8233873ee35547097ccb9098adbab955d7120ee8 has no code and nonce 27 at the block; the token is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
