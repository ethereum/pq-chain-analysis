---
id: csdt-210f2c0e-signed-shortcut-lost
format: 2
title: Signed meta-transactions stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed call recovers with ecrecover and has no ERC-1271 selector; direct calls need no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  name: CSDT
  code: verified
  code_url: https://etherscan.io/address/0x210f2c0e38f010fd6438ff66a3fb2e7027036573#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send approve and transferFrom calls directly from the account instead of by signed meta-transaction before
  moving it to real code.
evidence_level: source
checks:
- id: exec
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: the whole executeMetaTransaction function
  has: function executeMetaTransaction(
  lines:
  - 1103
  - 1137
  for:
  - evidence-1
  - what
- id: rec
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: verify recovers the signer with ecrecover
  has: ecrecover(
  lines:
  - 1159
  - 1176
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: the signer argument is compared with the recovered address
  has: signer ==
  line: 1168
  for:
  - evidence-1
  - what
- id: req
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: executeMetaTransaction requires verify to pass for the user address
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  line: 1117
  for:
  - what
- id: self
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: the signed call is made by the contract on itself with the user address appended
  has: address(this).call(
  lines:
  - 1131
  - 1133
  for:
  - action
  - what
- id: app
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: the call data ends with the user address
  has: abi.encodePacked(functionSignature, userAddress)
  line: 1132
  for:
  - what
- id: ctx
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: a call from the contract itself takes the appended address as sender
  has: msg.sender == address(this)
  line: 1190
  for:
  - what
- id: ctx2
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: the contract's _msgSender override reads that appended sender
  has: return ContextMixin.msgSender();
  line: 1648
  for:
  - what
- id: apph
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: the direct approve function
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  line: 1419
  for:
  - action
  - what
- id: appa
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: approve sets the allowance for the message sender
  has: _approve(_msgSender(), spender, amount);
  line: 1420
  for:
  - action
  - justification
  - what
- id: tfh
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: the direct transferFrom function
  has: function transferFrom(address sender, address recipient, uint256 amount) public virtual override returns
    (bool) {
  line: 1437
  for:
  - action
  - what
- id: tfa
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: transferFrom moves the tokens
  has: _transfer(sender, recipient, amount);
  line: 1438
  for:
  - action
  - what
- id: nm
  source: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  file: csdt_evm/flattened-csdt.sol
  says: the contract's declared name
  has: contract CSDT is
  line: 1615
  for:
  - name
- id: noerc
  bytecode: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
- id: supply
  call: '0x210f2c0e38f010fd6438ff66a3fb2e7027036573'
  fn: totalSupply()(uint256)
  says: total supply reads 20000000000000
  is: 20000000000000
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
- who: r-0x210f2c0e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed call recovers with ecrecover and has no ERC-1271 selector; direct
    calls need no signature.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (flattened-csdt.sol:1103-1137) requires ecrecover==user (1159-1176, 1168) then self-calls with user appended; approve/transferFrom direct; no 1626ba7e"
  claims: "22ce784c6006edb67e4a67905e2a4e88304113e4b9015c5b74c15cc6c8c57209"
related: []
---

## What happens

executeMetaTransaction recovers the signer with ecrecover and requires it to equal the user address. The signed call runs any function of this contract as the signer; the holder's own direct approve and transferFrom calls do the same acts. Total supply reads 20000000000000.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x210f2c0e38f010fd6438ff66a3fb2e7027036573#code) recovers with ecrecover and compares the result with the user address.

## Reviewer notes

### Mechanism

exec requires verify to pass (req); rec and cmp show the recovery and the comparison; self, app, ctx and ctx2 show the call runs with the user as sender; apph, appa, tfh, tfa show the direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: noerc: the runtime code has no 1626ba7e sequence.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
