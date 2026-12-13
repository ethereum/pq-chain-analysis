---
id: contract-ccb4c4b5-rotate-signer-before-migrating
format: 2
title: Wallet refuses its only key once that key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the key's account takes real code, and its holder can add another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  code: bytecode
  code_url: https://etherscan.io/address/0xccb4c4b522b74d719b0dda075fe24a90bb9f6805#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2122
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new key with addKey, then remove the old one, before moving the key's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  has: fa1580156126a4573d6000803e3d6000fd5b5050506020604051035194506126b9856123ae565b15806126f157508573ffffffffffffffffffffffffffffffffffffffff168573ffffffffffffffffffffffffffffffffffffffff1611155b1561270657
  says: after each ecrecover the recovered address must be a stored key and above the previous one, else the check
    fails
  for:
  - evidence-1
  - justification
  - what
- id: keyexist
  bytecode: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  has: 5b60008073ffffffffffffffffffffffffffffffffffffffff166000808473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060010160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff161415905091905056
  says: a key exists when the address stored for it in the keys mapping is not zero
  for:
  - evidence-1
  - justification
  - what
- id: execsig
  bytecode: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  has: 5b60416004540282511015151561148957
  says: the signed execute function requires at least requiredSignatures x 65 bytes of signatures before checking
    them
  for:
  - evidence-1
  - what
- id: keycount
  call: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  fn: keyCount()(uint256)
  is: 1
  says: the wallet has one key
  for:
  - evidence-1
  - what
  - whose
- id: required
  call: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature is enough
  for:
  - evidence-1
  - what
  - whose
- id: purpose
  call: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  fn: getKeyPurpose(address)(uint256)
  args:
  - '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: 1
  says: the stored key 0x218b...361a has purpose 1, the management key
  for:
  - evidence-2
- id: signercode
  code: '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: empty
  says: the key's account has no code at the block
  for:
  - evidence-2
- id: rotate
  call: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  fn: addKey(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x218b30e09a5df3133eda175294f8c1baf534361a'
  is: true
  says: a direct call from the key adds a new management key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  call: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  fn: addKey(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Sender not permissioned
  says: a caller that is not a management key cannot add a key
  for:
  - action
- id: guardcode
  bytecode: '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  has: 5b60008061203a3360016112fe565b9050808061207357503073ffffffffffffffffffffffffffffffffffffffff163373ff
  says: addKey accepts a caller that holds a management key or the wallet itself, so a signed call to itself can
    add a key
  for:
  - action
  - evidence-2
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xccb4c4b522b74d719b0dda075fe24a90bb9f6805'
  is: '400000000000000000000'
  says: the wallet holds 400 UNI
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ccb4c4b5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: One-key smart wallet (unverified, UniLogin-like): signed execute accepts only ECDSA signatures
    from its one management key; the key can still addKey/removeKey by direct call after migrating, so impact liveness;
    action says add the new key before removing the old. INFORMATIONAL PQ-17 notice. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, keyexist and execsig bytecode, keyCount 1, requiredSignatures 1 and the addKey calls from the key and from another address settle it"
  claims: "3b276921178796580818f5a2bbb4cae48c7db5cef29769f29241bb37f6ea2a99"
related: []
---

## What happens

This smart wallet runs a transaction only when a stored key signs it, and checks that signature with ECDSA. It has one key, which signs alone. If that key's account takes real code, the wallet refuses it until a new key is added; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet's code](https://etherscan.io/address/0xccb4c4b522b74d719b0dda075fe24a90bb9f6805#code) recovers each signature with ecrecover and accepts only stored keys; it holds one key and needs one signature.
- Its [key](https://etherscan.io/address/0x218b30e09a5df3133eda175294f8c1baf534361a) is a management key with no code, and may add a key by a direct call to addKey or by a signed call.

## Reviewer notes

### Mechanism

Unverified bytecode. The signed execute function (selector 0x6c62e580) requires a non-empty signature string of at least requiredSignatures x 65 bytes and the current nonce, then checks the signatures: each 65-byte signature is recovered with ecrecover (a STATICCALL to the precompile that forwards all gas), the recovered address must exist in the keys mapping (its stored address field is non-zero) and the addresses must be strictly ascending; any failure reverts with 'Invalid signature'. isValidSignature (0x1626ba7e) recovers an eth_sign hash the same way and requires a stored key. addKey, addKeys, removeKey and setRequiredSignatures start with the same guard: the caller holds a key of purpose 1 (management) or the caller is the wallet itself (a signed call to itself). At block 26,438,999 the wallet has one key, 0x218b...361a, of purpose 1, with no code and nonce 0 (it only signs; relayers send its calls), requiredSignatures is 1 and lastNonce is 42. A simulated addKey from that key succeeds; from another address it reverts with 'Sender not permissioned'. Because the guard compares the caller with stored keys, the key holder can still add a new key by a direct call after its account takes real code, if that code can make calls. The wallet holds 400 UNI and a little ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a key with code: the signature loop calls only the ecrecover precompile and the keys mapping; no call is made to the recovered address.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs to the precompile forward GAS, so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: a direct path that moves funds without a signature: the selectors include no unsigned execute function; only key management accepts a direct call from a management key.
- Ruled out: a removed or unset key: keyExist and getKeyPurpose return true and 1 for 0x218b...361a at the block, and that account has no code.
- Ruled out: removeKey of the only key succeeds in a simulation and would leave no key, so the action says to add the new key first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
