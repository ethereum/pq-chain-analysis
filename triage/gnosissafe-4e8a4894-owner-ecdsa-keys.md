---
id: gnosissafe-4e8a4894-owner-ecdsa-keys
format: 2
title: Safe owners approve with ECDSA keys a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: Owner ECDSA keys authorize everything; MEDIUM since owners can swap EOAs for post-quantum signer
  contracts.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e8a4894275780f571aad53122e641d9f50ff04f'
  name: GnosisSafe
  project:
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 145
  whose:
  basis: held
activity:
  txs_90d: 156
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, which then sign through isValidSignature.
evidence_level: source
checks:
- id: c1
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign-flow signatures are recovered with ecrecover.
  for:
  - evidence-2
  - what
- id: c2
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Standard owner signatures are recovered with ecrecover over the transaction hash.
  for:
  - evidence-1
  - justification
  - what
- id: c-1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  line: 285
  says: Contract owners are verified through their own isValidSignature with the full signature.
  for:
  - action
  - evidence-3
  - justification
- id: c-owner
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  line: 301
  says: Each recovered signer must be an owner of the Safe.
  for:
  - what
- id: threshold
  call: "0x4e8a4894275780f571aad53122e641d9f50ff04f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "3 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x4e8a4894275780f571aad53122e641d9f50ff04f"
  fn: "getOwners()(address[])"
  is: ["0x5d2ddd8f998f95eaa77742907744149a7b16f9a7", "0xf8e42f2cf5beea920d7e7a71ca30b62f978ca8d5", "0xa295fdb1d6a1107d99fbc7e489fb5d7e96f99ff1", "0x9e2c1defda18e17e9e68fb64914027d5d584b98d", "0x33c3eea787cd02f23d14e1481558a6e5a3298b3e"]
  says: "the Safe has 5 owners"
  for: [what]
- id: code-5d2ddd8f
  code: "0x5d2ddd8f998f95eaa77742907744149a7b16f9a7"
  is: empty
  says: "owner 0x5d2ddd8f has no code: a plain ECDSA key"
  for: [what]
- id: code-f8e42f2c
  code: "0xf8e42f2cf5beea920d7e7a71ca30b62f978ca8d5"
  is: empty
  says: "owner 0xf8e42f2c has no code: a plain ECDSA key"
  for: [what]
- id: code-a295fdb1
  code: "0xa295fdb1d6a1107d99fbc7e489fb5d7e96f99ff1"
  is: empty
  says: "owner 0xa295fdb1 has no code: a plain ECDSA key"
  for: [what]
- id: code-9e2c1def
  code: "0x9e2c1defda18e17e9e68fb64914027d5d584b98d"
  is: empty
  says: "owner 0x9e2c1def has no code: a plain ECDSA key"
  for: [what]
- id: code-33c3eea7
  code: "0x33c3eea787cd02f23d14e1481558a6e5a3298b3e"
  is: empty
  says: "owner 0x33c3eea7 has no code: a plain ECDSA key"
  for: [what]
- id: paid-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003063c5907faa10c01b242181aa689beb23d2bd65", "0x0000000000000000000000004e8a4894275780f571aad53122e641d9f50ff04f"]
  from: 24916258
  to: 24916258
  has: "000000000000000000000000000000000000000000000000000009184e72a000"
  says: "0x3063c590, the account that funded an owner, paid in 10,000,000 USDC"
  for: [notes]
- id: paid-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000289c204b35859bfb924b9c0759a4fe80f610671c", "0x0000000000000000000000004e8a4894275780f571aad53122e641d9f50ff04f"]
  from: 24951695
  to: 24951695
  has: "00000000000000000000000000000000000000000000000000000da475abf000"
  says: "0x289c204b, no owner, paid in 15,000,000 USDC after that"
  for: [notes]
- id: funded-1
  tx: "0xcc34b33036c3d7402c9a743617ed17ad7f88623d5f1cd2eb6e947f4843e409ba"
  to: "0x33c3eea787cd02f23d14e1481558a6e5a3298b3e"
  ok: true
  says: "0x3063c590 had sent 0x33c3eea7, an owner, 0.09 ETH before that owner ran this Safe"
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "da04d26e670964518d8f5181baf870dce0f8190197385f293a7b4af07f1cce1f"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks re-run ok: 3-of-5 plain-key Safe; 0x3063c590 (which funded an owner) against the PegStabilityModule and adapters backs the mixed whose."
  claims: "453244d72f09c7dcc269e1e5d2d6ed662892a1920421a53ced29fef9e4fb6736"
related: []
---

## What happens

This Safe runs any transaction that 3 of its 5 owners approve. All five are plain keys that approve with ECDSA signatures checked by ecrecover. A quantum attacker who recovers three of those keys can sign transactions that take what the Safe holds or change its owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers the signer with ecrecover(dataHash, v, r, s) for standard signatures.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) also recovers eth_sign-prefixed signatures with ecrecover when v > 30.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) accepts contract owners through isValidSignature on the full signature.

## Reviewer notes

### Mechanism

The proxy delegates to the GnosisSafe 1.3.0 singleton. execTransaction calls checkSignatures/checkNSignatures, which loops over threshold-many 65-byte slots. v == 0 (lines 257-285): contract owner, verified by ISignatureValidator(owner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE. v == 1 (lines 286-291): owner is msg.sender or pre-approved the hash via approveHash. v > 30 (line 295): ecrecover over the eth_sign-prefixed hash. Otherwise (line 299): ecrecover(dataHash, v, r, s). Line 301 requires the recovered address to be an owner in ascending order. An EOA owner is satisfied only via ecrecover or its own transaction, so forging its secp256k1 key from a published public key yields a valid approval. With threshold-many forged keys the attacker can execute any call, including swapOwner, changeThreshold or asset transfers. Replacing EOA owners with contract owners routes their approval through isValidSignature instead.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No guard is set on this Safe.
- Ruled out: No modules are enabled on this Safe.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. Of the $2.85 billion that came in, almost all has left. 0x3063c590, which had sent owner 0x33c3eea7 ETH before that owner ran the Safe, paid in $39.8M. None of that is left: replayed in order, the $145 the Safe holds came from 0x289c204b, and nothing shows that it is an owner's.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2027-01-01: back to a candidate, whose users to open: what the Safe holds now isn't shown to be its owners' (#6921). The front gives the owners and the threshold. The project, safe, is taken out.

### Questions

- Whose money is it: the owners' own, or other people's? The chain does not show it. The rating does not depend on it, because the owners can change the signers.
