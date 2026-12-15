---
id: syusd-29dd50b6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; its own approve call still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  name: sYUSD
  code: verified
  code_url: https://etherscan.io/address/0x29dd50b6637b1b117d678c20f01239e7091a9b63#code
  copies: 2
  family: 9ddc079cc9db45a2bd07f243f5a45682
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve directly, not permit, once the holder's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: contracts/sYUSD.sol
  line: 40
  has: contract sYUSD is
  says: the contract is declared sYUSD
  for:
  - name
- id: permit-head
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-rec
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 67
  has: ECDSA.recover(hash, v, r, s)
  says: the whole permit body recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: ecrecover(hash, v, r, s)
  says: the recovery calls ecrecover
  for:
  - what
- id: permit-cmp
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: permit approves the spender
  for:
  - what
- id: no1271
  selector: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 selector 1626ba7e
  for:
  - justification
  - what
- id: appr-head
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 132
  has: function approve(address spender, uint256 value)
  says: the direct approve header
  for:
  - action
  - what
- id: appr-owner
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 133
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  for:
  - what
- id: appr-act
  source: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 134
  has: _approve(owner, spender, value);
  says: approve approves the spender for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x29dd50b6637b1b117d678c20f01239e7091a9b63'
  fn: totalSupply()(uint256)
  is: '1000000000001'
  says: total supply reads 1000000000001
  for:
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
- who: r-0x29dd50b6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; its own approve call
    still does the same act.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (ERC20Permit.sol:44-67, ecrecover at ECDSA.sol:142), requires signer == owner (line 62), approves (66); approve does the same act."
  claims: "58b1012331cc27e2cf5ca7b671118afed4ebee3be4e0c0b26b43f03e2129a9f8"
related: []
---

## What happens

The permit function recovers the signer with ECDSA, requires it to equal the owner, then approves the spender. It has no ERC-1271 branch. The holder's own approve call does the same act. Total supply reads 1000000000001.

## Evidence

- [permit](https://etherscan.io/address/0x29dd50b6637b1b117d678c20f01239e7091a9b63#code) recovers the signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

permit-head, permit-rec, ecrec, permit-cmp and permit-act show the signed path; no1271 shows the selector absent; appr-head, appr-owner and appr-act show the direct path; supply is the read state.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no1271 and permit-rec: no ERC-1271 branch in the whole permit body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
