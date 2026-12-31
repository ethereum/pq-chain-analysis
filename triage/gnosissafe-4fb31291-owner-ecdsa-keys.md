---
id: gnosissafe-4fb31291-owner-ecdsa-keys
format: 2
title: Safe multisig accepts ECDSA owner signatures a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: EOA owners approve via ECDSA; owners can swap them for post-quantum signer contracts, which the Safe
  already accepts.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fb312915b779b1339388e14b6d079741ca83128'
  name: GnosisSafe
  project:
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 460688
  whose:
  basis: held
activity:
  txs_90d: 1212
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, keeping the threshold.
evidence_level: source
checks:
- id: c1
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign flow accepts an ECDSA signature via ecrecover.
  for:
  - evidence-2
  - what
- id: c2
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default flow accepts an ECDSA signature via ecrecover over the data hash.
  for:
  - evidence-1
  - justification
  - what
- id: s-1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  line: 285
  says: Contract owners are checked through ERC-1271 with the full signature.
  for:
  - action
  - evidence-3
  - justification
- id: s-owner
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0)
  line: 301
  says: Each recovered signer must be a distinct, current owner.
  for:
  - what
- id: threshold
  call: "0x4fb312915b779b1339388e14b6d079741ca83128"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "3 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x4fb312915b779b1339388e14b6d079741ca83128"
  fn: "getOwners()(address[])"
  is: ["0x02177e3cf0592c6fdde8a6e1e429db3cda4bf7ca", "0x53ce11837e3e4830baa205e43e2aac68ff7764b0", "0x18709e89bd403f470088abdacebe86cc60dda12e", "0x406ea8f3c6464171f3deccf6ba99748d9487cd52", "0xd0388ddedf55c5a0f962ca9405fb088d5303614a", "0x1452cc00d05498d937de975591709855f4c5627c"]
  says: "the Safe has 6 owners"
  for: [what]
- id: code-02177e3c
  code: "0x02177e3cf0592c6fdde8a6e1e429db3cda4bf7ca"
  is: empty
  says: "owner 0x02177e3c has no code: a plain ECDSA key"
  for: [what]
- id: code-53ce1183
  code: "0x53ce11837e3e4830baa205e43e2aac68ff7764b0"
  is: empty
  says: "owner 0x53ce1183 has no code: a plain ECDSA key"
  for: [what]
- id: code-18709e89
  code: "0x18709e89bd403f470088abdacebe86cc60dda12e"
  is: empty
  says: "owner 0x18709e89 has no code: a plain ECDSA key"
  for: [what]
- id: code-406ea8f3
  code: "0x406ea8f3c6464171f3deccf6ba99748d9487cd52"
  is: empty
  says: "owner 0x406ea8f3 has no code: a plain ECDSA key"
  for: [what]
- id: code-d0388dde
  code: "0xd0388ddedf55c5a0f962ca9405fb088d5303614a"
  is: empty
  says: "owner 0xd0388dde has no code: a plain ECDSA key"
  for: [what]
- id: code-1452cc00
  code: "0x1452cc00d05498d937de975591709855f4c5627c"
  is: empty
  says: "owner 0x1452cc00 has no code: a plain ECDSA key"
  for: [what]
- id: holds-wlfi
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4fb312915b779b1339388e14b6d079741ca83128"]
  is: 10000000000000000000000000
  says: "the wallet holds 10,000,000.00 WLFI"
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
  claims: "6b017f208969f314d6ef53a1a6f10406b3ec94cd2bc0d5c06175d5a01946bfb7"
related: []
---

## What happens

This Safe holds about 10.0M WLFI, and runs any transaction that 3 of its 6 owners approve. All 6 are plain keys that approve with ECDSA signatures. A quantum attacker who recovers 3 of those keys can sign as those owners and take it all or change the owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers the signer with ecrecover over the transaction hash.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) also accepts eth_sign-style ECDSA signatures through ecrecover.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) accepts contract owners through isValidSignature on the full signature.

## Reviewer notes

### Mechanism

The proxy delegates to the GnosisSafe 1.3.0 singleton. execTransaction calls checkNSignatures, which loops over threshold-many 65-byte slots. Line 285: v==0 calls the owner contract's isValidSignature with the full contract signature. Line 291: v==1 requires msg.sender==owner or a prior approveHash. Line 295: v>30 runs ecrecover on the eth_sign-prefixed hash. Line 299: otherwise ecrecover(dataHash,v,r,s). Line 301 requires each recovered address to be an owner, in ascending order. An EOA owner is satisfied by ecrecover, so recovering its secp256k1 key from a posted signature lets an attacker sign for it; with threshold-many keys the attacker can execute any call, including owner changes. Contract owners go through ERC-1271 instead, so swapping EOA owners for post-quantum signer contracts removes their ECDSA path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. Owner 0x18709e89 paid in $2.66 billion and took out $2.44 billion. 0xa03400e0, a service with a million transactions, paid in $13.5 billion and took out $14.5 billion.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### Questions

- Whose money is it? Owner 0x18709e89 left $222M more than it took out, but that account collects from hundreds of others: 768 payers in a sample of its payments. So its money is not shown to be its own. The rating does not depend on the answer, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921). The front names the holdings. The front gives the owners and the threshold. The project, safe, is taken out.
