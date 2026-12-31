---
id: gnosissafe-2195cb27-owner-ecdsa-keys
format: 2
title: Safe multisig lets a quantum attacker holding owner ECDSA keys move its funds
status: candidate
severity: MEDIUM
justification: 'Owners approve with ECDSA; Safe accepts contract owners, so owners can swap in post-quantum signers:
  MEDIUM.'
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2195cb272e3302dd234867bc85ca67b8560e3cdd'
  name: GnosisSafe
  project:
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 10203
  whose:
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, which the Safe accepts as contract
  owners.
evidence_level: source
checks:
- id: c1
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign-style signatures are verified with ecrecover.
  for:
  - evidence-1
  - what
- id: c2
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default signatures are verified with ecrecover on the data hash.
  for:
  - evidence-1
  - justification
  - what
- id: code
  code: '0x2195cb272e3302dd234867bc85ca67b8560e3cdd'
  is: contract
  bytes: 171
  says: The address holds contract code.
  for:
  - what
- id: c3
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  line: 285
  says: Contract owners are checked through their own isValidSignature.
  for:
  - action
  - evidence-2
  - justification
- id: c4
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  line: 301
  says: Each recovered signer must be an owner.
  for:
  - what
- id: threshold
  call: "0x2195cb272e3302dd234867bc85ca67b8560e3cdd"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "2 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x2195cb272e3302dd234867bc85ca67b8560e3cdd"
  fn: "getOwners()(address[])"
  is: ["0x4e999d6741d118b688db3e1744fed3079cf951af", "0xaddfe0273926fb862816a9e451312999aa6fb4ef", "0xeca4765e66aa1d95a768871d12d3f7552c6a1021"]
  says: "the Safe has 3 owners"
  for: [what]
- id: code-4e999d67
  code: "0x4e999d6741d118b688db3e1744fed3079cf951af"
  is: empty
  says: "owner 0x4e999d67 has no code: a plain ECDSA key"
  for: [what]
- id: code-addfe027
  code: "0xaddfe0273926fb862816a9e451312999aa6fb4ef"
  is: empty
  says: "owner 0xaddfe027 has no code: a plain ECDSA key"
  for: [what]
- id: code-eca4765e
  code: "0xeca4765e66aa1d95a768871d12d3f7552c6a1021"
  is: empty
  says: "owner 0xeca4765e has no code: a plain ECDSA key"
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
  claims: "0a4056131fa390e4534c67989815efcd95520ce30ea894ca45a71ba4dfb0ddf9"
related: []
---

## What happens

This Safe runs any transaction that 2 of its 3 owners approve. All 3 are plain keys that approve with ECDSA signatures. A quantum attacker who recovers 2 of those keys can sign as those owners and take what the Safe holds or change the owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers the owner with ecrecover on the transaction hash.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) also accepts contract owners through isValidSignature.

## Reviewer notes

### Mechanism

execTransaction calls checkNSignatures, which walks threshold-many 65-byte slots. For v > 30 it calls ecrecover on the eth_sign-prefixed hash (line 295); otherwise for v not 0 or 1 it calls ecrecover(dataHash, v, r, s) (line 299). Line 301 requires each recovered address to be an owner, in ascending order. Keys recovered from posted signatures satisfy this. v == 0 calls ISignatureValidator(owner).isValidSignature on the full contract signature (line 285), so a post-quantum signer contract can be an owner. v == 1 uses approveHash or msg.sender (line 291).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Owner list, threshold and modules of this Safe were not read in the checks shown.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. No owner paid in. 0x5754284f paid in 475 million USDT of the $546.6M that came in, and all but $10,203 has left. Nothing shows whose that is.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921). The front gives the owners and the threshold. The project, safe, is taken out.
