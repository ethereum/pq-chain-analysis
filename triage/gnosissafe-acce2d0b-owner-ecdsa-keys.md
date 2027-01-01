---
id: gnosissafe-acce2d0b-owner-ecdsa-keys
format: 2
title: Safe multisig accepts ECDSA owner signatures a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: Owners' ECDSA keys authorize everything; owners can swap EOAs for post-quantum signer contracts,
  so MEDIUM.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacce2d0b77bcb844a1b95c64696b071ab8c7ada3'
  name: GnosisSafe
  project:
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, using the contract-signature path.
evidence_level: source
checks:
- id: c1
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: checkNSignatures recovers eth_sign signatures with ecrecover.
  for:
  - evidence-2
  - what
- id: c2
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: checkNSignatures recovers EOA owner signatures with ecrecover.
  for:
  - evidence-1
  - justification
  - what
- id: c-contract
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  line: 285
  says: Contract owners are verified through isValidSignature.
  for:
  - action
  - evidence-3
  - justification
- id: c-owner
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0)
  line: 301
  says: Each recovered signer must be an owner.
  for:
  - what
- id: threshold
  call: "0xacce2d0b77bcb844a1b95c64696b071ab8c7ada3"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "2 owner approvals are needed"
  for: [what]
- id: owners
  call: "0xacce2d0b77bcb844a1b95c64696b071ab8c7ada3"
  fn: "getOwners()(address[])"
  is: ["0x5420d11f25899022a9ec4ea756ad11a8a2fb0e50", "0x3c9aad80b153f8028ebb85aa1641f94ff786caf2", "0x1e56e1cc029669d3e735c7b9f9ce584d64b169f8", "0x67ef83702452f3ffe07da0e26b12f909658df3b3"]
  says: "the Safe has 4 owners"
  for: [what]
- id: code-5420d11f
  code: "0x5420d11f25899022a9ec4ea756ad11a8a2fb0e50"
  is: empty
  says: "owner 0x5420d11f has no code: a plain ECDSA key"
  for: [what]
- id: code-3c9aad80
  code: "0x3c9aad80b153f8028ebb85aa1641f94ff786caf2"
  is: empty
  says: "owner 0x3c9aad80 has no code: a plain ECDSA key"
  for: [what]
- id: code-1e56e1cc
  code: "0x1e56e1cc029669d3e735c7b9f9ce584d64b169f8"
  is: empty
  says: "owner 0x1e56e1cc has no code: a plain ECDSA key"
  for: [what]
- id: code-67ef8370
  code: "0x67ef83702452f3ffe07da0e26b12f909658df3b3"
  is: empty
  says: "owner 0x67ef8370 has no code: a plain ECDSA key"
  for: [what]
- id: paid-1
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003c9aad80b153f8028ebb85aa1641f94ff786caf2", "0x000000000000000000000000acce2d0b77bcb844a1b95c64696b071ab8c7ada3"]
  from: 23340037
  to: 23340037
  has: "0000000000000000000000000000000000000000000a1f694ccf682d0c280000"
  says: "0x3c9aad80, an owner, paid in 12,237,594 DAI"
  for: [notes]
- id: paid-2
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000af8c20fd70c3550fc1833896ee70b22f0cd8ab1b", "0x000000000000000000000000acce2d0b77bcb844a1b95c64696b071ab8c7ada3"]
  from: 23266691
  to: 23266691
  min: 1
  says: "0xaf8c20fd, no owner, paid the Safe DAI"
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
  claims: "e6e6e2e84057821b8a9f27ee2f2dc5f60c123570db3d44c86b0abf0097d5e07d"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks re-run ok: 2-of-4 plain-key Safe; owner 0x3c9aad80's payments against 0xaa158208's $49.0M back the mixed whose."
  claims: "87f955bb646e90270b0477278ad8525e8fb795f6eff7cbf930959846b9949001"
related: []
---

## What happens

This Safe runs any transaction that 2 of its 4 owners approve. All four are plain keys that approve with ECDSA signatures checked by ecrecover. A quantum attacker who recovers two of those keys can take what the Safe holds or change its owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers the signer with ecrecover(dataHash, v, r, s).
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) also recovers eth_sign-style signatures with ecrecover.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) accepts contract owners through isValidSignature, the post-quantum path.

## Reviewer notes

### Mechanism

The proxy delegates to the GnosisSafe 1.3.0 singleton. execTransaction calls checkSignatures/checkNSignatures, which loops over threshold-many 65-byte slots (line 256). v==0 treats r as a contract owner and calls isValidSignature (line 285); v==1 accepts msg.sender or a prior approveHash (line 291); v>30 uses ecrecover on the eth_sign-prefixed hash (line 295); otherwise ecrecover(dataHash, v, r, s) (line 299). Line 301 requires the recovered address to be an owner, in ascending order. An EOA owner is satisfied through ecrecover, so recovering threshold-many owner private keys from their public keys lets an attacker sign any Safe transaction, including swapOwner or asset transfers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract owners validated by isValidSignature do not depend on ECDSA keys.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. Of the $2.35 billion that came in, almost all has left. Owner 0x3c9aad80 paid in $80.1M, and none of that is left: replayed in order, about 93% of the $1 the Safe holds came from 0xaf8c20fd, and nothing shows that it is an owner's.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2027-01-01: back to a candidate, whose users to open: what the Safe holds now isn't shown to be its owners' (#6921). The front gives the owners and the threshold. The project, safe, is taken out.

### Questions

- Whose money is it: the owners' own, or other people's? The chain does not show it. The rating does not depend on it, because the owners can change the signers.
