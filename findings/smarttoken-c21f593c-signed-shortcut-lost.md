---
id: smarttoken-c21f593c-signed-shortcut-lost
format: 2
title: Signed transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed transfer recovers its signer with ecrecover; the flag that enables it reads false.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  name: SmartToken
  code: verified
  code_url: https://etherscan.io/address/0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  file: SmartToken.sol
  line: 519
  has: contract SmartToken is
  says: the contract is declared SmartToken
  for:
  - name
- id: fn
  source: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  file: SmartToken.sol
  line: 347
  has: function delegateTransferAndCall(
  says: the signed transfer function header
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  file: SmartToken.sol
  line: 364
  has: address signer = ecrecover(
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  file: SmartToken.sol
  line: 212
  has: function transfer(address to, uint256 value) public liquid returns (bool) {
  says: the holder's direct transfer function header
  for:
  - what
- id: flagdecl
  source: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  file: SmartToken.sol
  line: 195
  has: bool public isDelegateEnable;
  says: the enable flag is declared
  for:
  - what
- id: gate
  source: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  file: SmartToken.sol
  line: 361
  has: require(isDelegateEnable);
  says: the signed transfer requires the flag
  for:
  - notes
- id: flag
  call: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  fn: isDelegateEnable()(bool)
  is: false
  says: the enable flag reads false
  for:
  - justification
  - what
- id: setter
  source: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  file: SmartToken.sol
  line: 551
  has: function setDelegate(bool delegate) public onlyIssuer {
  says: setDelegate is guarded by onlyIssuer
  for:
  - what
- id: guard
  source: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  file: SmartToken.sol
  line: 504
  has: require(issuer == msg.sender);
  says: onlyIssuer requires the caller to be the issuer
  for:
  - what
- id: issuer
  call: '0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559'
  fn: issuer()(address)
  is: '0x11ef4e91607766a19e544a2f8d0ca68837cad012'
  says: the issuer address
  for:
  - what
- id: issuercode
  code: '0x11ef4e91607766a19e544a2f8d0ca68837cad012'
  is: empty
  says: the issuer account has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc21f593c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed transfer recovers its signer with ecrecover; the flag that enables
    it reads false.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateTransferAndCall (SmartToken.sol:347-364) recovers the signer with ecrecover behind require(isDelegateEnable), which reads false; setDelegate is onlyIssuer and the issuer has no code."
  claims: "711588a33d873b25b7b87569871d6bbd35ada5b4302e020df6df81ede1df85fd"
related: []
---

## What happens

The delegated transfer recovers its signer with ecrecover, so a holder whose account takes real code can no longer sign it. The holder's direct transfer call still works. The delegate flag reads false; the issuer, an account without code, can set it.

## Evidence

- [delegateTransferAndCall](https://etherscan.io/address/0xc21f593c55f3e6a7f96e7c3f103c4d6bff8e5559#code) recovers the signer with ecrecover.

## Reviewer notes

### Mechanism

fn and recover show the signed transfer and its ecrecover; direct shows the holder's own transfer; flag reads the enable flag and flagdecl and gate its declaration and its require; setter, guard and issuer show who may set it; issuercode reads that account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No claim is made about an ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
