---
id: variabledebttokeninstance-f1aaa314-signed-shortcut-lost
format: 2
title: Signed credit delegation stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops working, and only if a holder moves its own account to real code; the
  direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  name: VariableDebtTokenInstance
  code: verified
  code_url: https://etherscan.io/address/0xb2715ba1afc01c977ebc51dbd770e28452d11f70#code
  proxy_of: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell borrowers to set credit delegation with a direct call from their own account, not a signed request,
  before moving it to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  says: the proxy's implementation slot names the implementation whose source is read
  for:
  - proxy_of
- id: name
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/instances/VariableDebtTokenInstance.sol
  line: 6
  has: contract VariableDebtTokenInstance is VariableDebtToken {
  says: the implementation's contract declaration
  for:
  - name
- id: ecr
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 65
  has: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: the signed path accepts the delegator only if ecrecover returns the delegator
  for:
  - evidence-1
  - justification
  - what
- id: dl
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 54
  has: require(block.timestamp <= deadline, Errors.INVALID_EXPIRATION);
  says: the signed path only checks a deadline
  for:
  - notes
- id: nonce
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 55
  has: uint256 currentValidNonce = _nonces[delegator];
  says: the signed path signs over the delegator's stored nonce
  for:
  - notes
- id: direct
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 39
  has: _approveDelegation(_msgSender(), delegatee, amount);
  says: the direct function sets the delegation for the caller with no signature
  for:
  - action
  - justification
- id: supply
  call: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: nonce0
  call: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  fn: nonces(address)(uint256)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 0
  says: the throwaway signer's stored nonce reads 0
  for:
  - notes
- id: live
  call: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  - 99999999999
  - 27
  - '0xd5fae1079bd3f7a413d36cf14b7cac50fb9577fd46617438bdae4d1b6ca2bfdc'
  - '0x169da8106ab211d7a65f6a25c47efd2624d9e4716bc8eb9df834db937c5170db'
  is: []
  says: a valid signature of the delegator for value 5 is accepted
  for:
  - what
- id: wrong
  call: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  - 99999999999
  - 27
  - '0xd5fae1079bd3f7a413d36cf14b7cac50fb9577fd46617438bdae4d1b6ca2bfdc'
  - '0x169da8106ab211d7a65f6a25c47efd2624d9e4716bc8eb9df834db937c5170db'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: the same signature named for another delegator reverts
  for:
  - notes
- id: nostub
  call: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - 6
  - 99999999999
  - 27
  - '0xd5fae1079bd3f7a413d36cf14b7cac50fb9577fd46617438bdae4d1b6ca2bfdc'
  - '0x169da8106ab211d7a65f6a25c47efd2624d9e4716bc8eb9df834db937c5170db'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: a signature made for value 5, used with value 6, reverts
  for:
  - notes
- id: stub
  call: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - 6
  - 99999999999
  - 27
  - '0xd5fae1079bd3f7a413d36cf14b7cac50fb9577fd46617438bdae4d1b6ca2bfdc'
  - '0x169da8106ab211d7a65f6a25c47efd2624d9e4716bc8eb9df834db937c5170db'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: the identical call reverts the same when the delegator holds code that answers the ERC-1271 magic value
  for:
  - what
- id: directcall
  call: '0xf1aaa31492d6da4d8b2249021ab2cacbeb648443'
  fn: approveDelegation(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: []
  says: the holder's direct call succeeds
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xf1aaa314, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegationWithSig (DebtTokenBase.sol:65) requires delegator == ecrecover; stub equals nostub (no ERC-1271); approveDelegation works directly; live accepted, supply 0."
  claims: "affc18ab32547b9f9aad0643aad762c9eb8023b958d20e2a1e92e26f97490512"
related: []
---

## What happens

The signed delegation function accepts a signature only if it recovers to the delegator, and asks no one else. A holder whose account takes real code can no longer use it; the holder's direct call still works. A valid signature is accepted today; total supply reads 0.

## Evidence

- [the signature check](https://etherscan.io/address/0xb2715ba1afc01c977ebc51dbd770e28452d11f70#code) requires the delegator to equal the ecrecover result.

## Reviewer notes

### Mechanism

ecr shows the signed path compares the delegator to ecrecover alone; dl and nonce show its deadline and nonce inputs; live shows a valid signature is accepted and wrong shows another delegator's is refused; nostub and stub show an identical refusal with and without ERC-1271-answering code at the delegator; direct and directcall show the direct function works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub reverts exactly as nostub does
- Ruled out: a closed path: live is accepted; supply reads 0

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
