---
id: safe-4353e2df-owner-ecdsa-keys
format: 2
title: Safe multisig accepts ECDSA owner signatures that a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4353e2df4e3444e97e20b2bda165bdd9a23913ab'
  name: Safe
  project:
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  copies: 1
value:
  usd: 257
  whose:
  basis: held
activity:
  txs_90d: 2
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, validated through isValidSignature.
evidence_level: source
checks:
- id: c1
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 325
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign path recovers the owner with ecrecover.
  for:
  - evidence-1
  - what
- id: c2
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default path recovers the owner with ecrecover(dataHash, v, r, s).
  for:
  - evidence-1
  - justification
  - what
- id: c-owner
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0)
  line: 331
  says: Recovered signer must be an owner, in ascending order.
  for:
  - evidence-2
  - what
- id: c-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)
  line: 315
  says: Contract owners are verified via ERC-1271 on the full signature.
  for:
  - action
  - evidence-3
  - justification
- id: threshold
  call: "0x4353e2df4e3444e97e20b2bda165bdd9a23913ab"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "3 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x4353e2df4e3444e97e20b2bda165bdd9a23913ab"
  fn: "getOwners()(address[])"
  is: ["0x66e2a637cc99dd0bfe1922a77cf747de727836b0", "0x85af4b64a0d98fd9a0ef9b473dd50008f8624b8a", "0x947fd96e803d6ab91f9621547cedc5f7c2840688", "0x04c2fa4871ddfea6ce098679a1dacdb17fff2c9a"]
  says: "the Safe has 4 owners"
  for: [what]
- id: code-66e2a637
  code: "0x66e2a637cc99dd0bfe1922a77cf747de727836b0"
  is: empty
  says: "owner 0x66e2a637 has no code: a plain ECDSA key"
  for: [what]
- id: code-85af4b64
  code: "0x85af4b64a0d98fd9a0ef9b473dd50008f8624b8a"
  is: empty
  says: "owner 0x85af4b64 has no code: a plain ECDSA key"
  for: [what]
- id: code-947fd96e
  code: "0x947fd96e803d6ab91f9621547cedc5f7c2840688"
  is: empty
  says: "owner 0x947fd96e has no code: a plain ECDSA key"
  for: [what]
- id: code-04c2fa48
  code: "0x04c2fa4871ddfea6ce098679a1dacdb17fff2c9a"
  is: empty
  says: "owner 0x04c2fa48 has no code: a plain ECDSA key"
  for: [what]
- id: paid-1
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000066e2a637cc99dd0bfe1922a77cf747de727836b0", "0x0000000000000000000000004353e2df4e3444e97e20b2bda165bdd9a23913ab"]
  from: 17122209
  to: 17122209
  has: "00000000000000000000000000000000000000000000012951ad8842bcff4000"
  says: "0x66e2a637, an owner, paid in 5,484.57 stETH"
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
  claims: "2e40921adc3eb1da3dabafff3482d2759f765269af6dc996d14e00ffb82b7979"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks re-run ok: 3-of-4 plain-key Safe; owner 0x66e2a637 and former owner payments against exchange and other-Safe payers back the mixed whose."
  claims: "4a599d463ac7d7b0aecab473e3e330c4d70dd6a64dcb5e27733705a22e5246f7"
related: []
---

## What happens

This Safe runs any transaction that 3 of its 4 owners approve. All four are plain keys that approve with ECDSA signatures checked by ecrecover. A quantum attacker who recovers three of those keys can sign any transaction as those owners, take what the Safe holds or change its owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each EOA owner from the signature with ecrecover.
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) accepts the recovered address if it is an owner.
- [Contract owners](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) are checked through isValidSignature on the full signature.

## Reviewer notes

### Mechanism

execTransaction calls checkNSignatures, which walks threshold-many 65-byte signature slots. v==0 treats r as a contract owner and calls ISignatureValidator.isValidSignature on the appended full-length signature (line 315); v==1 needs msg.sender==owner or an approveHash entry (line 321); v>30 uses ecrecover on the eth_sign-prefixed hash (line 325); otherwise ecrecover(dataHash, v, r, s) (line 329). Line 331 requires the address to be an owner, in ascending order. EOA owners are satisfied only via ecrecover or by sending the transaction, so their secp256k1 keys are the exposure; owner and threshold changes (swapOwner etc.) go through the same check. Kev's census: this Safe runs 1.4.1, 3 of 4, with AllowanceModule enabled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No guard set on the tracked Safes (kev's census).
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. Owner 0x66e2a637 paid in $48.6M and took out $43.9M; former owner 0x351806b5 paid $3.0M. What they left is under 1% of what all outside accounts left. Most of the $5.1 billion that came in is the Safe's own lending and swaps. Much of the rest came from exchanges, and about $640M from ten Safes that its owners also control. The seven largest of those got their own money from exchanges, lending pools and swaps. So nothing shows whose that is.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921). The front gives the owners and the threshold. The project, safe, is taken out.
