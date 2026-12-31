---
id: safe-3f963b4c-owner-ecdsa-keys
format: 2
title: Safe multisig accepts ECDSA owner signatures that a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: Owner ECDSA keys authorize everything; owners can swap EOAs for post-quantum signer contracts in
  place, so MEDIUM.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f963b4c8e2473683c9d48189e27440f76307214'
  name: Safe
  project:
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  copies: 1
value:
  usd: 23403815
  whose:
  basis: held
activity:
  txs_90d: 28
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner.
evidence_level: source
checks:
- id: c1
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 325
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign path recovers the signer with ecrecover.
  for:
  - evidence-2
  - what
- id: c2
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default path recovers the signer with ecrecover over dataHash.
  for:
  - evidence-1
  - justification
  - what
- id: v0
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)
  line: 315
  says: Contract owners are verified by their own isValidSignature.
  for:
  - action
  - evidence-3
  - justification
- id: own
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: owners[currentOwner] != address(0)
  line: 331
  says: Each recovered signer must be a current owner.
  for:
  - what
- id: threshold
  call: "0x3f963b4c8e2473683c9d48189e27440f76307214"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "2 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x3f963b4c8e2473683c9d48189e27440f76307214"
  fn: "getOwners()(address[])"
  is: ["0xe2d605f9e12e3bef50c6b7ee83f390d9e0c179fa", "0xf48ad6b78e573a5a4182e8526ce3809439e2e23c", "0xcd7fc9147d413586080062a6bf9863fbc373d56b", "0xf53d00a30679864e73e4875c2563870e264a1fe7"]
  says: "the Safe has 4 owners"
  for: [what]
- id: code-e2d605f9
  code: "0xe2d605f9e12e3bef50c6b7ee83f390d9e0c179fa"
  is: empty
  says: "owner 0xe2d605f9 has no code: a plain ECDSA key"
  for: [what]
- id: code-f48ad6b7
  code: "0xf48ad6b78e573a5a4182e8526ce3809439e2e23c"
  is: empty
  says: "owner 0xf48ad6b7 has no code: a plain ECDSA key"
  for: [what]
- id: code-cd7fc914
  code: "0xcd7fc9147d413586080062a6bf9863fbc373d56b"
  is: empty
  says: "owner 0xcd7fc914 has no code: a plain ECDSA key"
  for: [what]
- id: code-f53d00a3
  code: "0xf53d00a30679864e73e4875c2563870e264a1fe7"
  is: empty
  says: "owner 0xf53d00a3 has no code: a plain ECDSA key"
  for: [what]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3f963b4c8e2473683c9d48189e27440f76307214"]
  is: 13617827153655
  says: "the wallet holds 13,617,827.15 USDC"
  for: [what]
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3f963b4c8e2473683c9d48189e27440f76307214"]
  is: 6053274197893
  says: "the wallet holds 6,053,274.20 USDT"
  for: [what]
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3f963b4c8e2473683c9d48189e27440f76307214"]
  is: 2073726156258000000000
  says: "the wallet holds 2,073.73 ETH"
  for: [what]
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
  claims: "62d0e1abffa62813f40cb4567d2160307fff9a325f7c8c839bb669f2c7f35239"
related: []
---

## What happens

This Safe holds about 13.6M USDC, 6.1M USDT and 2,074 ETH, and runs any transaction that 2 of its 4 owners approve. All 4 are plain keys that approve with ECDSA signatures. A quantum attacker who recovers 2 of those keys can sign as those owners and take it all or change the owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers the owner with ecrecover from the data hash and the signature.
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) also accepts eth_sign signatures through ecrecover.
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) accepts contract owners through isValidSignature.

## Reviewer notes

### Mechanism

execTransaction calls checkNSignatures, which walks threshold-many 65-byte slots. For v > 30 (line 325) it ecrecovers the eth_sign-prefixed dataHash; otherwise (line 329) it ecrecovers dataHash directly. Line 331 requires the recovered address to be an owner, in ascending order. An attacker holding threshold-many recovered secp256k1 owner keys satisfies this and executes any call, including swapOwner or a singleton change. Contract owners are instead checked through isValidSignature (line 315) or approveHash (line 321), so swapping EOA owners for post-quantum signer contracts removes the ECDSA path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. No owner, present or former, paid in. 0xc1d45436 paid $90.6M and 0x4e14e3a4 $75.6M of the $172.7M that came in. Neither had sent an owner of this Safe ETH, and nothing shows whose that is.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921). The front names the holdings. The front gives the owners and the threshold. The project, safe, is taken out.
