---
id: l1token-b78b7dac-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb78b7dacf3b02fec0a88f50e51f5bc8478822db9'
  name: L1Token
  code: verified
  code_url: https://etherscan.io/address/0x18fd967ed6ea671c4fba89438116eff92e3d0fcc#code
  proxy_of: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6b252b5df79af72e836d9b9a657ce9411be159b4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with the direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: permit-hdr
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is declared here
  for:
  - what
- id: permit-body
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: ECDSA.recover(hash, v, r, s)
  says: the whole permit function recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit approves the spender
  for:
  - what
- id: approve-hdr
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: src/L1Token.sol
  line: 182
  has: function approve(
  says: L1Token declares its own approve here
  for:
  - action
  - justification
  - what
- id: approve-act
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: src/L1Token.sol
  line: 186
  has: return super.approve(spender_, amount_);
  says: the token's approve calls the base approve
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0xb78b7dacf3b02fec0a88f50e51f5bc8478822db9'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000'
  says: total supply read through the token address
  for:
  - what
- id: paused
  call: '0xb78b7dacf3b02fec0a88f50e51f5bc8478822db9'
  fn: paused()(bool)
  args: []
  is: false
  says: paused() reads false through the token address
  for:
  - what
- id: base-hdr
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value)
  says: the base approve is declared here
  for:
  - what
- id: base-act
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 145
  has: _approve(owner, spender, value);
  says: the base approve sets the allowance for the caller
  for:
  - action
  - justification
  - what
- id: ecrec
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: base-caller
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 144
  has: address owner = _msgSender();
  says: the base approve takes the caller as the owner
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xb78b7dac, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the holder''s direct
    approve call still works.; the refuter was agree, with no objections. The wording the refuter or reviewer remarked
    on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was run.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-body+ecrec (ECDSA.sol:190 ecrecover) and cmp (ERC20PermitUpgradeable.sol:65) back recovery and owner check; approve override (L1Token.sol:182-186) and base-caller back the direct approve."
  claims: "5aa55312320fefefcafb62ad40c014ee4985ce85c63b3c6f2c2f0880fd4c056d"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal the owner, and approves the spender. The holder's direct approve call still works. The token has no ERC-1271 selector in its code. Total supply reads 1000000000000000000000000 and paused() reads false.

## Evidence

- [permit](https://etherscan.io/address/0x18fd967ed6ea671c4fba89438116eff92e3d0fcc#code) recovers the signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

permit-body shows the whole permit function recovering with ECDSA; cmp shows the comparison with the owner; permit-act shows the approval; no1271 shows the selector absent from the implementation code; approve-hdr and approve-act show the token's own approve calling the base approve; base-hdr and base-act show the base approve setting the allowance. ecrec shows the recover call used by permit reaching ecrecover. base-caller shows the base approve taking the caller as owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: permit-body holds no isValidSignature call and no1271 shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
