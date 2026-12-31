---
id: gnosissafe-fa771871-owner-ecdsa-keys
format: 2
title: Safe multisig accepts ECDSA owner signatures that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Recovered owner keys let an attacker move funds; MEDIUM as owners can swap EOAs for post-quantum
  signer contracts.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66'
  name: GnosisSafe
  project:
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 45
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, validated through isValidSignature.
evidence_level: source
checks:
- id: c1
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign flow recovers the owner with ecrecover.
  for:
  - what
- id: c2
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default flow recovers the owner with ecrecover over the data hash.
  for:
  - evidence-1
  - justification
  - what
- id: c3
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  line: 285
  says: Contract owners are verified via isValidSignature on the full signature.
  for:
  - action
  - evidence-3
  - justification
- id: c4
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0)
  line: 301
  says: Each recovered signer must be a current owner, in ascending order.
  for:
  - evidence-2
  - what
- id: c5
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(owners[msg.sender] != address(0), "GS030");
  line: 334
  says: Owners can approve hashes on-chain as an alternative to signatures.
  for:
  - justification
- id: threshold
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "4 owner approvals are needed"
  for: [what]
- id: owners
  call: "0xfa771871d3d5c85e156d3d379e2ff7699c4d6a66"
  fn: "getOwners()(address[])"
  is: ["0x418dfc379bd6c0964d7b47f0c14fce71084811a6", "0xe1bb6d44e9e9ba5f59deaa89af0970020a9a9722", "0xd92b6fb17777a6e1bb7709250aa4e60472c77e7d", "0x82a5aad82f309d476565ef20e9768fddd7c37231", "0x1cd3586bac47e31c070fa5cdf54def0d1519daa9", "0x80eef36e9963b92373da348ce1543357cbaaac62"]
  says: "the Safe has 6 owners"
  for: [what]
- id: code-418dfc37
  code: "0x418dfc379bd6c0964d7b47f0c14fce71084811a6"
  is: empty
  says: "owner 0x418dfc37 has no code: a plain ECDSA key"
  for: [what]
- id: code-e1bb6d44
  code: "0xe1bb6d44e9e9ba5f59deaa89af0970020a9a9722"
  is: empty
  says: "owner 0xe1bb6d44 has no code: a plain ECDSA key"
  for: [what]
- id: code-d92b6fb1
  code: "0xd92b6fb17777a6e1bb7709250aa4e60472c77e7d"
  is: empty
  says: "owner 0xd92b6fb1 has no code: a plain ECDSA key"
  for: [what]
- id: code-82a5aad8
  code: "0x82a5aad82f309d476565ef20e9768fddd7c37231"
  is: empty
  says: "owner 0x82a5aad8 has no code: a plain ECDSA key"
  for: [what]
- id: code-1cd3586b
  code: "0x1cd3586bac47e31c070fa5cdf54def0d1519daa9"
  is: empty
  says: "owner 0x1cd3586b has no code: a plain ECDSA key"
  for: [what]
- id: code-80eef36e
  code: "0x80eef36e9963b92373da348ce1543357cbaaac62"
  is: empty
  says: "owner 0x80eef36e has no code: a plain ECDSA key"
  for: [what]
- id: paid-1
  logs: "0xc5f0f7b66764f6ec8c8dff7ba683102295e16409"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000fa771871d3d5c85e156d3d379e2ff7699c4d6a66"]
  from: 19722771
  to: 19722771
  has: "000000000000000000000000000000000000000000a0a79bc6a4700391560000"
  says: "the FDUSD token minted 194,219,639.9 FDUSD to this Safe"
  for: [whose, notes]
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
  claims: "3fd04f019b7778a2126d04a27858f78fa0c7b4fd3fb1a9d8e1a4c3527d66e8b3"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-run ok: 4-of-6 plain-key Safe; the FDUSD mint and burn to and from the Safe back the operator reading."
  claims: "f4e290e24e34b1cddacc577e2d56de78ecc1bd228c22bda7af4489bc8470d3cb"
related: []
---

## What happens

This Safe runs any transaction that 4 of its 6 owners approve. All six are plain keys that approve with ECDSA signatures. A quantum attacker who recovers four of those keys can sign as those owners and take what the Safe holds or change its owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) uses ecrecover on the transaction hash to identify the signing owner.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) accepts the recovered address if it is a current owner, in ascending order.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) also accepts contract owners through isValidSignature on the full signature.

## Reviewer notes

### Mechanism

execTransaction calls checkNSignatures, which loops over threshold-many 65-byte slots. v == 0 treats r as a contract owner and requires isValidSignature(data, contractSignature) to return the EIP-1271 magic value (line 285). v == 1 requires msg.sender or an approveHash entry (line 291). v > 30 runs ecrecover over the eth_sign-prefixed hash (line 295); otherwise ecrecover(dataHash, v, r, s) (line 299). Line 301 requires each recovered address to be an owner, strictly ascending. An EOA owner is satisfied through ecrecover, so its secp256k1 key is the exposure; a contract owner is checked only through its own isValidSignature, so swapping EOAs for post-quantum signer contracts removes the ECDSA path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract owners are not exposed through ecrecover; they are validated via isValidSignature or approveHash.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. The FDUSD token minted 13.07 billion to this Safe and burned 12.89 billion from it, as for an issuer's own wallet; the FDUSD that other accounts send here is handed back to the issuer. So what is left is read as the operator's.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: whose users to operator, from the first reading of who paid in (#6921). The front gives the owners and the threshold. The project, safe, is taken out.
