---
id: bikelanecoin-466ff38e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers its signer with ecrecover and compares it to the owner; the direct approve call is
  declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  name: BikeLaneCoin
  code: verified
  code_url: https://etherscan.io/address/0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e#code
  copies: 2
  family: 0324e1303ec1dc49bbc357744e1e064f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with the direct approve call, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: name
  source: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  file: bikelanecoin.sol
  line: 208
  has: contract BikeLaneCoin is ERC20
  says: the contract is declared with this name
  for:
  - name
- id: permit-head
  source: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  file: bikelanecoin.sol
  line: 116
  has: function permit(
  says: the signed function header
  for:
  - what
- id: permit-recover
  source: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  file: bikelanecoin.sol
  lines:
  - 116
  - 160
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  file: bikelanecoin.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address must equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  file: bikelanecoin.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: a match sets the allowance
  for:
  - notes
- id: deadline
  source: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  file: bikelanecoin.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit has a deadline guard
  for:
  - notes
- id: approve-head
  source: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  file: bikelanecoin.sol
  line: 68
  has: function approve(address spender, uint256 amount)
  says: the direct call is declared
  for:
  - action
  - justification
  - what
- id: approve-act
  source: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  file: bikelanecoin.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance
  for:
  - action
- id: no-1271
  bytecode: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: nonce
  call: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the throwaway owner's nonce reads 0
  for:
  - notes
- id: valid-sig
  call: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '5'
  - '4102444800'
  - '27'
  - '0x8fbdc4004e0b435929824c9f01c70c436d1c9160da1946ec1b462bbfd473f3b6'
  - '0x15f184479b798f661d065db47f26cd259a2bc07c6234cde382efd322c46aeaa4'
  says: a valid signature of a throwaway key, nonce 0, passes
  is: '[]'
  for:
  - what
- id: stub-bad
  call: '0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '5'
  - '4102444800'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: a bad signature reverts although the owner address holds code returning the magic value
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
- who: r-0x466ff38e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers its signer with ecrecover and compares it to the owner;
    the direct approve call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecovers and requires == owner (bikelanecoin.sol:154,156); direct approve (68-69) is not overridden; valid-sig passes at the block, so the path is live."
  claims: "319fc6e48771e4942ca553de1c0ce7cc793b345f0a2a5e8aa1f73b5169db8c93"
related: []
---

## What happens

Permit recovers its signer with ecrecover and requires it to equal the owner. A bad signature reverts for an owner address that holds code returning the ERC-1271 magic value. A valid signature passes at the block; the holder's direct approve call is declared.

## Evidence

- [permit](https://etherscan.io/address/0x466ff38eca056e0ccf4f56f5aa2da102fbb2511e#code) recovers with ecrecover and compares the result to the owner.

## Reviewer notes

### Mechanism

permit-head and permit-recover show the signed function; permit-compare is the comparison and permit-act the allowance it sets; deadline is its time guard. approve-head and approve-act are the direct twin. no-1271 and stub-bad show a bad signature still reverts for an owner address holding code that returns the magic value; valid-sig shows a valid signature passes at the block with the owner's nonce read by nonce.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: stub-bad reverts INVALID_SIGNER for an owner address that returns the magic value, and no-1271 finds the selector absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
