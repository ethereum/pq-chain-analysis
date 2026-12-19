---
id: utrump-47373a53-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose permit; the holder's own approve call is declared in the
  same token code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  name: UTrump
  code: verified
  code_url: https://etherscan.io/address/0x47373a53126e017c68c7b9f5493a479cf72a9e46#code
  copies: 4
  family: 21ba44400ad8ac6e9280c111dd9b178b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: UTrump.sol
  line: 10
  has: contract UTrump is
  says: the contract declaration
  for:
  - name
- id: permit-hdr
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: solady@0.1.26/src/tokens/ERC20.sol
  line: 393
  has: function permit(
  says: the signed function's header
  for:
  - what
- id: recover
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 393
  - 473
  has: staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: the permit body calls the precompile at address 1
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: solady@0.1.26/src/tokens/ERC20.sol
  line: 458
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the answer is compared with owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: solady@0.1.26/src/tokens/ERC20.sol
  line: 467
  has: sstore(keccak256(0x2c, 0x34), value)
  says: permit stores the allowance
  for:
  - notes
- id: deadline
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: solady@0.1.26/src/tokens/ERC20.sol
  line: 419
  has: if gt(timestamp(), deadline) {
  says: a deadline guard
  for:
  - notes
- id: nonce-use
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: solady@0.1.26/src/tokens/ERC20.sol
  line: 463
  has: sstore(nonceSlot, add(nonceValue, t))
  says: the nonce is stored
  for:
  - notes
- id: approve-hdr
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: solady@0.1.26/src/tokens/ERC20.sol
  line: 190
  has: function approve(address spender, uint256 amount)
  says: the direct twin's header
  for:
  - justification
- id: approve-act
  source: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  file: solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 206
  - 207
  has: mstore(0x00, caller())
  says: approve stores the allowance for the caller
  for:
  - justification
- id: no1271
  bytecode: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: pass
  call: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb77b1AeA5601396Ee1f9BEAB2A0825a027422f11'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 99999999999
  - 27
  - '0xd5f2fc389a1b500f79307d720e307ca4f5003ceb62290b24a41fd36cc610abb4'
  - '0x1d219af0668b0d6ad19894c502e0ae18ce4832927eed24d61a034b549b63dbbe'
  says: a valid permit signature for a throwaway owner passes at the block
  is: []
  for:
  - what
- id: bad
  call: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb77b1AeA5601396Ee1f9BEAB2A0825a027422f11'
  - '0x2222222222222222222222222222222222222222'
  - 1001
  - 99999999999
  - 27
  - '0xd5f2fc389a1b500f79307d720e307ca4f5003ceb62290b24a41fd36cc610abb4'
  - '0x1d219af0668b0d6ad19894c502e0ae18ce4832927eed24d61a034b549b63dbbe'
  reverts_with: '0xddafbaef'
  says: a changed value reverts with the contract's InvalidPermit data
  for:
  - notes
- id: stub-bad
  call: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb77b1AeA5601396Ee1f9BEAB2A0825a027422f11'
  - '0x2222222222222222222222222222222222222222'
  - 1001
  - 99999999999
  - 27
  - '0xd5f2fc389a1b500f79307d720e307ca4f5003ceb62290b24a41fd36cc610abb4'
  - '0x1d219af0668b0d6ad19894c502e0ae18ce4832927eed24d61a034b549b63dbbe'
  reverts_with: '0xddafbaef'
  override:
    '0xb77b1aea5601396ee1f9beab2a0825a027422f11':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner, the changed value still reverts
  for:
  - what
- id: approve-call
  call: '0x47373a53126e017c68c7b9f5493a479cf72a9e46'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0xb77b1AeA5601396Ee1f9BEAB2A0825a027422f11'
  is: true
  says: the holder's direct approve call returns true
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
- who: r-0x47373a53, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Holders whose accounts take real code lose permit; the holder''s own approve
    call is declared in the same token code.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover precompile call and owner compare (ERC20.sol 393-473, 458) and the direct approve (190, 206-207) are read; pass shows permit live at the block; no ERC-1271 branch."
  claims: "d2027f0f644803d9523322d3d222f5e1720f3cb054fc3269d0107f736b5f5581"
related: []
---

## What happens

permit sends the signature to the precompile at address 1 and compares the answer with the owner. An owner address holding ERC-1271 code does not rescue a bad signature. A valid permit passes at the block; the holder's own approve call returns true.

## Evidence

- [permit](https://etherscan.io/address/0x47373a53126e017c68c7b9f5493a479cf72a9e46#code) sends the signature to the precompile at address 1 and compares the answer with the owner.

## Reviewer notes

### Mechanism

permit-hdr, recover and compare show the signed path; permit-act shows the allowance write; approve-hdr and approve-act show the direct twin; no1271, stub-bad show no ERC-1271 branch; pass and bad show the function runs for a valid signature and not for a changed value; deadline and nonce-use show the other guards.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 branch: no1271 and stub-bad.
- Ruled out: a changed value being accepted: bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
