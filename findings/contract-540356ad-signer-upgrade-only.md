---
id: contract-540356ad-signer-upgrade-only
format: 2
title: Owner withdrawal stops if a fixed withdrawal key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a withdrawal key's account takes real code; the owner can then upgrade to replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x540356ad23cf863f42f991a452eb734f4559e635'
  code: bytecode
  code_url: https://etherscan.io/address/0x540356ad23cf863f42f991a452eb734f4559e635#code
  proxy_of: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  copies: 2
  family: 176fc5ce0ecda209deb1d52fa4f2436b
  upgradeable: 'yes'
  admin: '0x09d4345eefdda263f503fbe25cbb7eca19a4f243'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Upgrade the bridge to replace a withdrawal key before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: withdraw
  selector: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  fn: withdrawal(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: the implementation's code has the selector of withdrawal
  for:
  - evidence-1
  - what
- id: onlyowner
  bytecode: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  has: 5b6102bd61136b56
  says: the implementation's code has, at withdrawal's entry, a jump to the owner check at 0x136b
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  has: 5b6020604051602081039080840390855afa15
  says: the implementation's code has a STATICCALL that forwards all gas, the ecrecover call at 0x4f6
  for:
  - evidence-1
  - justification
  - what
- id: signer
  bytecode: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  has: 11801561054957506001600160a01b0381165f9081526069602052604090205460ff16
  says: the implementation's code compares the recovered address with the previous one and reads the mapping at
    slot 0x69
  for:
  - evidence-1
  - justification
  - what
- id: len
  bytecode: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  has: 5b60685482511461037057
  says: the implementation's code compares the signature count with the length stored at slot 0x68
  for:
  - evidence-1
  - what
- id: all
  bytecode: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  has: 5b506068546001600160401b038316036105c6576105c66001600160a01b038b168a8a6113ca56
  says: the implementation's code calls the transfer at 0x13ca only when the matched count equals the length at
    slot 0x68
  for:
  - what
- id: count
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: '0x68'
  is: 2
  says: slot 0x68 of this address holds 2
  for:
  - what
- id: key1
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: '0x0d996fae9e3b43ea251d09e3c855f01d952ab21793fff9b460d8fbbe0185f87c'
  is: 1
  says: the slot 0x69 mapping entry of 0x45f7a93b866b99ab984335b195fa47fa9cec511e holds 1
  for:
  - what
- id: key2
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: '0x6a9a2eaca15388cded7d6bc068366a2b090626d5649071536d6c321a1b7b6386'
  is: 1
  says: the slot 0x69 mapping entry of 0x243132fd721fa8d976be6f6ae7419efa32bde7a2 holds 1
  for:
  - what
- id: zero
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: '0x5843af22e99e7c98370145a5056245c244ce8ee852f4ef5e6d6a8e410a18cf41'
  is: 0
  says: the slot 0x69 mapping entry of the zero address holds 0
  for:
  - notes
- id: init
  bytecode: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  has: 606861161d8382612cd956
  says: the implementation's code writes the list at slot 0x68 in initialize, at 0x1612
  for:
  - action
  - justification
  - what
- id: initdone
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: '0x0'
  is: 1
  says: slot 0 of this address, the initialized flag, holds 1
  for:
  - justification
  - what
- id: admin
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x09d4345eefdda263f503fbe25cbb7eca19a4f243'
  says: the EIP-1967 admin slot of this address holds 0x09d4345eefdda263f503fbe25cbb7eca19a4f243
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paowner
  call: '0x09d4345eefdda263f503fbe25cbb7eca19a4f243'
  fn: owner()(address)
  is: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  says: owner() of 0x09d4345eefdda263f503fbe25cbb7eca19a4f243 returns 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paimpl
  call: '0x09d4345eefdda263f503fbe25cbb7eca19a4f243'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x540356ad23cf863f42f991a452eb734f4559e635'
  is: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  says: getProxyImplementation of this address on 0x09d4345eefdda263f503fbe25cbb7eca19a4f243 returns 0x86f17ff56e2c3c138d7e1ddf5a45dff098485122
  for:
  - notes
- id: owner
  call: '0x540356ad23cf863f42f991a452eb734f4559e635'
  fn: owner()(address)
  is: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  says: owner() of this address returns 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  is: 44
  says: 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27 has sent 44 transactions
  for:
  - action
- id: ownercode
  code: '0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27'
  is: empty
  says: 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27 has no code
  for:
  - notes
- id: k1nonce
  nonce: '0x45f7a93b866b99ab984335b195fa47fa9cec511e'
  is: 0
  says: 0x45f7a93b866b99ab984335b195fa47fa9cec511e has sent no transaction
  for:
  - what
- id: k2nonce
  nonce: '0x243132fd721fa8d976be6f6ae7419efa32bde7a2'
  is: 0
  says: 0x243132fd721fa8d976be6f6ae7419efa32bde7a2 has sent no transaction
  for:
  - what
- id: k1code
  code: '0x45f7a93b866b99ab984335b195fa47fa9cec511e'
  is: empty
  says: 0x45f7a93b866b99ab984335b195fa47fa9cec511e has no code
  for:
  - what
- id: k2code
  code: '0x243132fd721fa8d976be6f6ae7419efa32bde7a2'
  is: empty
  says: 0x243132fd721fa8d976be6f6ae7419efa32bde7a2 has no code
  for:
  - what
- id: quiet
  logs: '0x0000000000085d4780b73119b644ae5ecd22b376'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000540356ad23cf863f42f991a452eb734f4559e635'
  from: 26437000
  to: 26438999
  count: 0
  says: TUSD emitted no Transfer from this address in blocks 26,437,000 to 26,438,999
  for:
  - what
- id: registry
  storage: '0x540356ad23cf863f42f991a452eb734f4559e635'
  slot: '0x66'
  is: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  says: slot 0x66 of this address holds 0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7
  for:
  - notes
- id: regbridge
  call: '0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7'
  fn: bridge()(address)
  is: '0x540356ad23cf863f42f991a452eb734f4559e635'
  says: bridge() of 0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7 returns this address
  for:
  - notes
- id: regverify
  bytecode: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  has: 63759886dd
  says: the implementation's code pushes the selector of signerVerification(bytes32,uint8[],bytes32[],bytes32[])
  for:
  - notes
- id: no1271
  selector: '0x86f17ff56e2c3c138d7e1ddf5a45dff098485122'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-540356ad, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signer-upgrade-only (PQ-17), INFORMATIONAL candidate on bytecode: bridge withdrawal needs
    both of two keys set only by initialize; only an upgrade replaces them. Relay-path registry 0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7
    is added as its own row. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6ea3a39f96bfd86e8f5d116f35ece1d4a3c65ca34b403f4aa343b974ee5b00b6"
related: []
---

## What happens

Its owner-only withdrawal sends a token only with ECDSA signatures from both of two stored keys. Only initialization set those keys, so a key whose account takes real code stops it until the owner upgrades. Nothing called it in the 90 days before the block, and neither key has sent a transaction.

## Evidence

- The [bytecode](https://etherscan.io/address/0x86f17ff56e2c3c138d7e1ddf5a45dff098485122#code) of withdrawal: owner only, then each signature is recovered with ECDSA and must be one of two stored keys.
- [0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27](https://etherscan.io/address/0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27) owns the bridge and its proxy admin, so it can upgrade it.

## Reviewer notes

### Mechanism

The proxy runs 0x86f17ff56e2c3c138d7e1ddf5a45dff098485122. withdrawal(token,to,amount,v[],r[],s[]) (entry 0x2b5) first requires msg.sender == owner (0x136b), nonzero token and recipient, and as many signatures as the stored key list at slot 0x68 (length 2). It hashes a message with the 0x19 0x00 prefix and this address, wraps it in the Ethereum signed message prefix, and for each i below the list length recovers with ecrecover (STATICCALL to 1 with all gas, 0x4f6), requires the result above the previous one (ascending, so zero and repeats fail) and isSigner[recovered] (mapping at slot 0x69), then calls safeTransfer when all signatures matched. Slots 0x68 and 0x69 are written only in initialize (0x1612 to 0x1683); slot 0 is 1, so initialize cannot run again. The admin slot names ProxyAdmin 0x09d4345eefdda263f503fbe25cbb7eca19a4f243, owned by EOA 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27, which is also owner(). The two keys are 0x45f7a93b866b99ab984335b195fa47fa9cec511e and 0x243132fd721fa8d976be6f6ae7419efa32bde7a2: both have no code and nonce 0. Fewest keys on this path: both keys, plus the owner as caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A function that rewrites the withdrawal keys: none; setSigners and setRelayers on this bridge are owner-only and forward to the signer registry 0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7 (slot 0x66), whose bridge() is this address. The relay path (processPack, processSigners) is checked there through signerVerification; that recovery is the registry's own row.
- Ruled out: An ERC-1271 path: isValidSignature (0x1626ba7e) is absent from the code, so no contract can rely on an isValidSignature answer from here.
- Ruled out: A fixed gas amount: the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: A junk signature: it recovers zero or a random address; zero fails the ascending check and isSigner of zero is 0.
- Ruled out: Holdings: value is 0 in priced assets (0.0001 TUSD, no ETH); the explorer lists unpriced tokens too, so the card makes no claim that it holds nothing.
- Ruled out: The family has one more address; it is not this card.

### Questions

- Which team runs this bridge? The code is unverified and no explorer tag names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
