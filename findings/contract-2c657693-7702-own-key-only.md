---
id: contract-2c657693-7702-own-key-only
format: 2
title: Delegated account logic accepts only the account's own key's signature
status: candidate
severity: INFORMATIONAL
justification: Signed batches pass only with the account's own key; once the account has real code they stop counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c65769300781052afdaaf5fd0325cb37434a903'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c65769300781052afdaaf5fd0325cb37434a903#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move funds out or switch to logic with another signer before giving an account that runs this code real
  code.
evidence_level: bytecode
checks:
- id: code
  code: '0x2c65769300781052afdaaf5fd0325cb37434a903'
  is: contract
  bytes: 4807
  says: the address holds 4,807 bytes of contract code
  for:
  - evidence-1
  - what
- id: a-own
  call: '0x3cb2c3ba5a6fe16b0d9485736454decc67b9defd'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165f5ebffc864218e328bed843880d8f86ab776a018a4797f376c455dd8378e7d7b989451cdee9ea280ab6efc7ebfa73b31b72b124e137c56cd3e3907d01f43df1c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x3cb2c3ba5a6fe16b0d9485736454decc67b9defd':
      code: '0xef01002c65769300781052afdaaf5fd0325cb37434a903'
  says: on a fresh account given the delegation to this address, an empty batch signed by its own key passes
  for:
  - action
  - justification
  - what
- id: a-other
  call: '0x3cb2c3ba5a6fe16b0d9485736454decc67b9defd'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d0aa969a2edf7a4b5809a8c8c39e8b5d681f1d16bf8f3aef4db0316c8f0f8b767a22796649fd488d5ec06cd7ca269332a3377b945b545f6373b540202bca3acf1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  override:
    '0x3cb2c3ba5a6fe16b0d9485736454decc67b9defd':
      code: '0xef01002c65769300781052afdaaf5fd0325cb37434a903'
  says: the same call signed by another key reverts with invalid signature
  for:
  - action
  - justification
  - what
- id: b-own
  call: '0x1dd385d388387f3b9be7d2c5641ccf77542d9ff7'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416d1375c77886beb0a37eea6817bdc02888e4ee08f000c6486e9e03acbdf6fb5236f2ed6b64c9bfbc944a07d80043f4480b33a8c9dbbd8db59e73ae7d9f7493121b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x1dd385d388387f3b9be7d2c5641ccf77542d9ff7':
      code: '0xef01002c65769300781052afdaaf5fd0325cb37434a903'
  says: on a second delegated account, its own key's signature passes
  for:
  - justification
  - what
- id: b-other
  call: '0x1dd385d388387f3b9be7d2c5641ccf77542d9ff7'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b453d56c7a067f6d2f5d3e58e1acb2813de59d75bb2e18276200ac533006f12d747fc4561d5ccfa90866bcd6f1de8da11224563dd7ec9f4f419a5efbb881f8ae1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  override:
    '0x1dd385d388387f3b9be7d2c5641ccf77542d9ff7':
      code: '0xef01002c65769300781052afdaaf5fd0325cb37434a903'
  says: on the second account, the first account's key's signature reverts with invalid signature
  for:
  - justification
  - what
- id: bare
  call: '0x2c65769300781052afdaaf5fd0325cb37434a903'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165f5ebffc864218e328bed843880d8f86ab776a018a4797f376c455dd8378e7d7b989451cdee9ea280ab6efc7ebfa73b31b72b124e137c56cd3e3907d01f43df1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  says: at this address itself, with no delegation, the first account's signed call reverts
  for:
  - notes
- id: cmp
  bytecode: '0x2c65769300781052afdaaf5fd0325cb37434a903'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with ADDRESS, the account the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x2c65769300781052afdaaf5fd0325cb37434a903'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: execute and sweep compare the caller with ADDRESS; execute skips the signature when the account calls itself
  for:
  - notes
- id: gas
  bytecode: '0x2c65769300781052afdaaf5fd0325cb37434a903'
  has: 5afa15
  says: the recovery's STATICCALL forwards all remaining gas
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c65769300781052afdaaf5fd0325cb37434a903'
  is: '0'
  says: the address itself holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-2c657693, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EIP-7702 delegate logic: execute (0x6171d1c9) runs a signed batch only when the 65-byte
    signature recovers to the account running the code (built signatures on two test accounts, keys swapped); no
    stored key, no ERC-1271. INFORMATIONAL PQ-20 migration notice on the logic, impact liveness; candidate (bytecode),
    delegating accounts open. Refuter agreed with no objections.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation-override calls show each account's own key passes execute and another key reverts 'invalid signature'; the bytecode compares the recovered signer with ADDRESS."
  claims: "3560b2937dacb49b572e16661114423b3d15e89daea641251a44756f279bfd2e"
related: []
---

## What happens

Accounts that delegate to this code run signed call batches through execute. A batch passes when its signature recovers the account's own address; another key's signature reverts. Once the account has real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [The bytecode](https://etherscan.io/address/0x2c65769300781052afdaaf5fd0325cb37434a903#code), 4,807 bytes, compares the recovered signer with the account the code runs at.

## Reviewer notes

### Mechanism

execute((address,uint256,bytes)[],bytes) (selector 0x6171d1c9): when the caller is not the account itself, it hashes abi.encode(chainid, address(this), nonce, calls), wraps it as an Ethereum signed message, requires a 65-byte signature, recovers with the ecrecover precompile (all gas forwarded) and requires the result to equal ADDRESS, else reverts 'invalid signature'. It then increments the nonce in slot 0 and makes each call. When the caller is the account itself, the signature is skipped. sweep(address,address) also requires the caller to be the account. With the code placed at two fresh accounts by a delegation override, each account's own key passes and the other key reverts; at this address itself the call reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A second signer or ERC-1271 path: the code has three selectors (execute, nonce, sweep) and the only comparison after the recovery is with ADDRESS.
- Ruled out: A fixed gas amount: the recovery's STATICCALL forwards all remaining gas.
- Ruled out: A direct path for an account with real code: the account's self-call skips the signature, but it needs the account itself to send the call.

### Questions

- Which accounts delegate to this code at the block, and what they hold, was not read; the address itself holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
