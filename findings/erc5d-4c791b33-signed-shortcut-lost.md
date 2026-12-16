---
id: erc5d-4c791b33-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit sets an allowance for the recovered address (lines 414, 418); approve is declared at line
  188.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  name: ERC5D
  code: verified
  code_url: https://etherscan.io/address/0x4c791b333ecd2bdd574dd5cfcd5785dce3228526#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/ERC5D.sol
  has: contract ERC5D is Ownable, ERC4D {
  says: the contract is declared ERC5D
  line: 23
  for:
  - name
- id: permit-hdr
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: function permit(
  says: header of permit
  line: 368
  for:
  - what
- id: permit-body
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: ecrecover(
  says: the whole permit body recovers with ecrecover
  lines:
  - 368
  - 422
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: recoveredAddress != owner_
  says: line 414 compares the recovered address with owner_
  line: 414
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: allowance[recoveredAddress][spender_] = value_;
  says: permit sets the allowance of the recovered address
  line: 418
  for:
  - justification
  - what
- id: deadline
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: if (deadline_ < block.timestamp) {
  says: permit reverts when the deadline is before the block time
  line: 377
  for:
  - what
- id: tokenid
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: if (_isValidTokenId(value_)) {
  says: permit reverts for a value that is a valid token id
  line: 381
  for:
  - notes
- id: approve-hdr
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: function approve(address spender_, uint256 valueOrId_)
  says: header of approve
  line: 188
  for:
  - evidence-2
  - justification
  - what
- id: approve-call
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: return erc20Approve(spender_, valueOrId_);
  says: approve calls erc20Approve for a value at or above the id prefix
  line: 192
  for:
  - evidence-2
- id: erc20-hdr
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: function erc20Approve(address spender_, uint256 value_)
  says: header of erc20Approve
  line: 223
  for:
  - evidence-2
- id: erc20-act
  source: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  file: src/libs/ERC4D.sol
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's allowance
  line: 230
  for:
  - evidence-2
- id: no1271
  bytecode: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  fn: totalSupply()(uint256)
  args: []
  is: '10000000000000000000000'
  says: totalSupply() reads 10000000000000000000000
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  is: '0'
  says: the ETH balance reads 0
  for:
  - notes
- id: permit-good
  call: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bcc6fdcd89975521c2a7d1b284736aedbe16758cccfbfa7327cf72a23754f3f155c5088cb1952019d536ca29e8409cac8ea5851e777ca5b7cd6d603825fa4b185'
  is: 0x
  says: permit with a test key's signature for that key's address, value 1000, nonce 0, runs without reverting
  for:
  - what
- id: permit-bad
  call: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bcc6fdcd89975521c2a7d1b284736aedbe16758cccfbfa7327cf72a23754f3f155c5088cb1952019d536ca29e8409cac8ea5851e777ca5b7cd6d603825fa4b185'
  reverts_with: '0x815e1d64'
  says: the same call with the value changed to 1001 reverts with 0x815e1d64
  for:
  - what
- id: permit-stub
  call: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  data: '0xd505accf0000000000000000000000003333333333333333333333333333333333333333000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bcc6fdcd89975521c2a7d1b284736aedbe16758cccfbfa7327cf72a23754f3f155c5088cb1952019d536ca29e8409cac8ea5851e777ca5b7cd6d603825fa4b185'
  reverts_with: '0x815e1d64'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with owner_ set to an address holding code that returns the magic value reverts
  for:
  - notes
- id: approve-direct
  call: '0x4c791b333ecd2bdd574dd5cfcd5785dce3228526'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve(spender, 1000) called from an address returns true
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x4c791b33, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit sets an allowance for the recovered address (lines 414, 418); approve
    is declared at line 188.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body (ecrecover over lines 368-422), permit-cmp (own comparison line 414), permit-set (act line 418), approve-hdr/approve-call/erc20-hdr/erc20-act for the direct twin, deadline guard 377, no1271 selector absent, permit-good/permit-bad single-variable differential, supply read."
  claims: "75482f550c8a7dca000ea74117eba3feaf2b301c963ab3c31a6210426057021d"
related: []
---

## What happens

permit sets an allowance when the ecrecover result equals owner_ (lines 414, 418); deadline guard: line 377. A permit signed by a test key ran at the block; changing the value made it revert. Selector 1626ba7e is absent. approve is declared at line 188. totalSupply() reads 10000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x4c791b333ecd2bdd574dd5cfcd5785dce3228526#code) recovers with ecrecover and compares the result with owner_.
- [approve](https://etherscan.io/address/0x4c791b333ecd2bdd574dd5cfcd5785dce3228526#code) reaches erc20Approve, which sets the caller's allowance.

## Reviewer notes

### Mechanism

permit-hdr and permit-body show permit recovering with ecrecover; permit-cmp compares the result with owner_ and permit-set sets that address's allowance. deadline and tokenid show two guards. permit-good and permit-bad show the function running for a valid signature and reverting for a changed value; permit-stub shows a revert for an owner_ that holds code returning the magic value. approve-hdr, approve-call, erc20-hdr and erc20-act show the direct call. no1271 shows the selector absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent; permit-stub reverts for an owner_ with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
