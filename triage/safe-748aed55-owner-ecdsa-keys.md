---
id: safe-748aed55-owner-ecdsa-keys
format: 2
title: Safe multisig accepts ECDSA owner signatures that a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: Owner ECDSA keys authorize everything; MEDIUM because owners can replace EOAs with post-quantum signer
  contracts.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x748aed55d2a85d84e30558ed4798b0a47cb7dde6'
  name: Safe
  project:
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  copies: 1
value:
  usd: 21691082
  whose:
  basis: held
activity:
  txs_90d: 5
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts that verify through isValidSignature.
evidence_level: source
checks:
- id: c1
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 325
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign-style owner signatures are verified with ecrecover.
  for:
  - evidence-2
  - what
- id: c2
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default owner signatures are verified with ecrecover over the data hash.
  for:
  - evidence-1
  - justification
  - what
- id: c-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  line: 315
  says: Contract owners are verified through their own isValidSignature.
  for:
  - action
  - evidence-3
  - justification
- id: c-owner
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: owners[currentOwner] != address(0)
  line: 331
  says: Each recovered signer must be a current owner.
  for:
  - what
- id: threshold
  call: "0x748aed55d2a85d84e30558ed4798b0a47cb7dde6"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "3 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x748aed55d2a85d84e30558ed4798b0a47cb7dde6"
  fn: "getOwners()(address[])"
  is: ["0x541e228201276c95045bf4ef0e75084839df7b68", "0xfa03cfe0f70643f2a77e3c6d40b46d170e64b678", "0x968bd8add74981d707ceabed72248b5793f6d38d", "0xac18293ebdc70a8fd9d394887324db12785d330b", "0xf515556fb9b6e4a5b05c6a1df0a89961b0410594"]
  says: "the Safe has 5 owners"
  for: [what]
- id: code-541e2282
  code: "0x541e228201276c95045bf4ef0e75084839df7b68"
  is: empty
  says: "owner 0x541e2282 has no code: a plain ECDSA key"
  for: [what]
- id: code-fa03cfe0
  code: "0xfa03cfe0f70643f2a77e3c6d40b46d170e64b678"
  is: empty
  says: "owner 0xfa03cfe0 has no code: a plain ECDSA key"
  for: [what]
- id: code-968bd8ad
  code: "0x968bd8add74981d707ceabed72248b5793f6d38d"
  is: empty
  says: "owner 0x968bd8ad has no code: a plain ECDSA key"
  for: [what]
- id: code-ac18293e
  code: "0xac18293ebdc70a8fd9d394887324db12785d330b"
  is: empty
  says: "owner 0xac18293e has no code: a plain ECDSA key"
  for: [what]
- id: code-f515556f
  code: "0xf515556fb9b6e4a5b05c6a1df0a89961b0410594"
  is: empty
  says: "owner 0xf515556f has no code: a plain ECDSA key"
  for: [what]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x748aed55d2a85d84e30558ed4798b0a47cb7dde6"]
  is: 18000100022199
  says: "the wallet holds 18,000,100.02 USDC"
  for: [what]
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x748aed55d2a85d84e30558ed4798b0a47cb7dde6"]
  is: 2047890001002000000699
  says: "the wallet holds 2,047.89 ETH"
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
  claims: "2ed9d900474453495e6c030c2aa01ed4f5832a400cde7c3edb8f0f0d41bef187"
related: []
---

## What happens

This Safe holds about 18.0M USDC and 2,048 ETH, and runs any transaction that 3 of its 5 owners approve. All 5 are plain keys that approve with ECDSA signatures. A quantum attacker who recovers 3 of those keys can sign as those owners and take it all or change the owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) takes the owner recovered by ecrecover from the data hash.
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) also accepts eth_sign-style signatures through ecrecover.
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) accepts contract owners through isValidSignature with the full signature.

## Reviewer notes

### Mechanism

The proxy delegates to Safe 1.4.1 singleton 0x41675c09. execTransaction calls checkNSignatures, which walks threshold-many 65-byte slots. For v==0 (line 286) the owner is a contract checked via ISignatureValidator.isValidSignature on the full signature (line 315). For v==1 it uses approveHash or msg.sender (line 321). For v>30 it runs ecrecover over the eth_sign-prefixed hash (line 325). Otherwise it runs ecrecover(dataHash, v, r, s) (line 329). Line 331 requires each recovered address to be an owner, in ascending order. EOA owners are satisfied only through ecrecover or their own transactions, so their secp256k1 keys are the exposure. Owner changes (swapOwner) need the same threshold, so the current owners can migrate to post-quantum ERC-1271 signer contracts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. No owner paid in. Five accounts with more than a million transactions each, as services that pay the public have, paid in 90%, and a smart account that one of them owns, 0x2744dfd9, paid the rest. One of the five, 0x267be1c1, sent an owner its first ETH, but a service's payment does not show whose the money is.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921). The front names the holdings. The front gives the owners and the threshold. The project, safe, is taken out.
