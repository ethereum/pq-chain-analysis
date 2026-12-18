---
id: mainwormholebridge-edaa0716-rotate-signer-before-migrating
format: 2
title: completeTransferIfBridgeFails compares a recovered address with the validator
status: confirmed
severity: INFORMATIONAL
justification: The stored validator reads the zero address; the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedaa0716711545d866cc3193568d4fa7d4e90608'
  name: MainWormholeBridge
  code: verified
  code_url: https://etherscan.io/address/0x72667e8ccb72ccce352f51eed0e8bcf037ef280f#code
  proxy_of: '0x72667e8ccb72ccce352f51eed0e8bcf037ef280f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x41bdd852d3618dc5d6338279f373bf7935dc0242'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a validator that has no code with setValidator before relying on the signed path.
evidence_level: source
checks:
- id: name
  source: '0x72667e8ccb72ccce352f51eed0e8bcf037ef280f'
  file: MainWormholeBridge.sol
  line: 3437
  has: contract MainWormholeBridge is WormholeBridge {
  says: the contract declaration
  for:
  - name
- id: impl-slot
  storage: '0xedaa0716711545d866cc3193568d4fa7d4e90608'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000072667e8ccb72ccce352f51eed0e8bcf037ef280f'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: fn-sig
  source: '0x72667e8ccb72ccce352f51eed0e8bcf037ef280f'
  file: MainWormholeBridge.sol
  line: 3487
  has: function completeTransferIfBridgeFails(
  says: header of the signed function
  for:
  - what
- id: fn-body
  source: '0x72667e8ccb72ccce352f51eed0e8bcf037ef280f'
  file: MainWormholeBridge.sol
  lines:
  - 3487
  - 3501
  has: MainPool(pool).unstake(to, tokenType, lockedFrom, lockedUntil, mainIndex, tokenAmountOrID);
  says: the function requires isSignedByValidator then calls unstake on the pool
  for:
  - what
- id: isbv
  source: '0x72667e8ccb72ccce352f51eed0e8bcf037ef280f'
  file: MainWormholeBridge.sol
  line: 3377
  has: return validator != address(0) && validator == _hash.recover(_signature);
  says: the recovered address is compared with the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x72667e8ccb72ccce352f51eed0e8bcf037ef280f'
  file: MainWormholeBridge.sol
  line: 3335
  has: function setValidator(address validator_) external onlyOwner {
  says: setValidator carries the onlyOwner modifier
  for:
  - action
  - justification
  - what
- id: validator
  call: '0xedaa0716711545d866cc3193568d4fa7d4e90608'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored validator reads zero
  for:
  - justification
  - what
- id: owner
  call: '0xedaa0716711545d866cc3193568d4fa7d4e90608'
  fn: owner()(address)
  is: '0x41bdd852d3618dc5d6338279f373bf7935dc0242'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-code
  code: '0x41bdd852d3618dc5d6338279f373bf7935dc0242'
  is: empty
  says: the owner account holds no code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x41bdd852d3618dc5d6338279f373bf7935dc0242'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: guard
  call: '0xedaa0716711545d866cc3193568d4fa7d4e90608'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner caller is refused
  data: '0x1327d3d800000000000000000000000041bdd852d3618dc5d6338279f373bf7935dc0242'
  for:
  - action
  - what
- id: ok
  call: '0xedaa0716711545d866cc3193568d4fa7d4e90608'
  from: '0x41bdd852d3618dc5d6338279f373bf7935dc0242'
  reverts: false
  says: the same call from the owner does not revert
  data: '0x1327d3d800000000000000000000000041bdd852d3618dc5d6338279f373bf7935dc0242'
  for:
  - action
  - what
- id: req
  source: '0x72667e8ccb72ccce352f51eed0e8bcf037ef280f'
  file: MainWormholeBridge.sol
  line: 3497
  has: isSignedByValidator(encodeForSignature(to, tokenType, lockedFrom, lockedUntil, mainIndex, tokenAmountOrID),
    signature),
  says: the require line calls isSignedByValidator
  for:
  - what
- id: isbv-sig
  source: '0x72667e8ccb72ccce352f51eed0e8bcf037ef280f'
  file: MainWormholeBridge.sol
  line: 3376
  has: function isSignedByValidator(bytes32 _hash, bytes memory _signature) public view returns (bool) {
  says: header of isSignedByValidator
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xedaa0716, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored validator reads the zero address; the owner can replace it.;
    the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is read: isSignedByValidator (3377) needs validator != 0, validator() reads zero, owner is a no-code account that setValidator (onlyOwner) accepts."
  claims: "6a5a5f2637e0175b39d24414820e9f7f059035effeb12777f09d37a9ea71d359"
related: []
---

## What happens

completeTransferIfBridgeFails requires isSignedByValidator, which compares a recovered address with the stored validator, then calls unstake on the pool. The stored validator reads the zero address, which that line treats as unset; the owner, an account without code, can set it.

## Evidence

- [The implementation](https://etherscan.io/address/0x72667e8ccb72ccce352f51eed0e8bcf037ef280f#code) compares the recovered address with the stored validator.

## Reviewer notes

### Mechanism

fn-body shows completeTransferIfBridgeFails requiring isSignedByValidator and then calling unstake; isbv shows the compare with the stored validator; setter and guard show setValidator and its owner-only refusal; validator, owner, owner-code and owner-nonce show the state at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: the whole-function source check fn-body shows the function body; isbv shows the compare line.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
