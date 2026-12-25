---
id: contract-11be02db-7702-own-key-only
format: 2
title: Account's delegate wallet logic accepts only its own key if made real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account swaps its delegation for this logic as real code; until then nothing changes.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11be02db058af52362233eb394930aec57fba2c0'
  code: bytecode
  code_url: https://etherscan.io/address/0x11be02db058af52362233eb394930aec57fba2c0#code
  copies: 2
  family: '0xb4fea8fa704eee742e7192f3451a24e1b8ed5df7a3719689c441c199d0174390'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the delegation, or move to wallet logic with another signing key, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x11be02db058af52362233eb394930aec57fba2c0'
  is: delegation
  target: '0x25f832c319f752bea23e90e57904689bf8c65117'
  says: the account delegates to this wallet code
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: selfcmp
  bytecode: '0x25f832c319f752bea23e90e57904689bf8c65117'
  has: 5b6001600160a01b03163014
  says: the recovered address is compared with the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x25f832c319f752bea23e90e57904689bf8c65117'
  has: 60015afa
  says: the code calls the signature recovery precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: selfcall
  bytecode: '0x25f832c319f752bea23e90e57904689bf8c65117'
  has: '30330361066857'
  says: a call that is not from the account itself jumps to the Unauthorized revert
  for:
  - evidence-1
  - what
- id: relayer
  bytecode: '0x25f832c319f752bea23e90e57904689bf8c65117'
  has: 63babcc539
  says: the signed path asks a relayer registry whether the caller is allowed
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x11be02db058af52362233eb394930aec57fba2c0'
  is: 414134172830001
  says: the account holds 0.000414 ETH
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11be02db, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-20: an EIP-7702 account whose delegate accepts only signatures that recover
    to the account itself, or its own calls. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegate 0x25f832c3 bytecode compares the recovered signer only with ADDRESS (0x0929) and requires CALLER == ADDRESS elsewhere (0x05c7, 0x08af); deleg and balance checks pass"
  claims: "df9424d03b32c24656ce9adf62a6c4e6c591cdff130b4f2bf45c91fd70e64e3f"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code compares the recovered signer with the account's own address, and reverts unless the caller is the account. All 6 checks re-ran ok on the node at block 26,438,999."
  claims: "58f6a2aba73923adc4e566141c48d887ac3caf01a533a4088ce7d47d2092a041"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "dc3774b4f2acfea8fd5382eca615833fecc39b518688c461169539ad7d4aa00d"
related: []
---

## What happens

This account's delegate code runs calls only from the account itself or with a signature that recovers to the account's own address. As a delegation it keeps working; taken as real code, that signature stops counting and what the account holds is locked.

## Evidence

- The [delegate code](https://etherscan.io/address/0x25f832c319f752bea23e90e57904689bf8c65117#code) compares the recovered signer with the account's own address, and reverts unless the caller is the account.
- The [account](https://etherscan.io/address/0x11be02db058af52362233eb394930aec57fba2c0) delegates to that code and holds about 0.0004 ETH.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0x25f832c3 (unverified, read from bytecode). execute(bytes32,bytes) (0xe9ae5c53) takes a reentrancy guard and splits by mode: without signed data it requires CALLER == ADDRESS (0x08af, else Unauthorized 0x82b42900); with signed data it asks the relayer registry 0xf138116b isAllowed(caller), checks a deadline and an unused nonce, recovers the signer with OpenZeppelin-style ECDSA (precompile 0x01 with all gas, 0x166c) and requires the recovered address to equal ADDRESS (0x0929), then calls itself to run the batch and pays the relayer a gas fee. 0x4ab13716 (batch) also requires CALLER == ADDRESS (0x05c7). isValidSignature (0x1626ba7e) runs the same recovered == ADDRESS check. No stored key or ERC-1271 call on another signer exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: a stored second key: the only comparison after recovery is with ADDRESS (one occurrence of AND ADDRESS EQ after the recovery routine).
- Ruled out: a gas amount fixed in code: the precompile call forwards all gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: other accounts delegating to the same code (the family has 3 addresses): each is its own row; this card is this account's state alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
