---
id: gnosissafe-73874423-owner-ecdsa-keys
format: 2
title: Safe multisig accepts ECDSA owner signatures that a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: Owner ECDSA keys authorize everything; MEDIUM because owners can swap EOAs for post-quantum signer
  contracts now.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x738744237b7fd97af670d9ddf54390c24263cea8'
  name: GnosisSafe
  project:
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 776
  whose:
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, approved by the current threshold.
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
  - evidence-2
  - what
- id: c2
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default owner signatures are verified with ecrecover over the transaction hash.
  for:
  - evidence-1
  - justification
  - what
- id: c-1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  line: 285
  says: Contract owners are verified via EIP-1271 with the full signature.
  for:
  - action
  - evidence-3
  - justification
- id: c-owner
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0)
  line: 301
  says: Each recovered signer must be a current owner.
  for:
  - what
- id: threshold
  call: "0x738744237b7fd97af670d9ddf54390c24263cea8"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "2 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x738744237b7fd97af670d9ddf54390c24263cea8"
  fn: "getOwners()(address[])"
  is: ["0xb42d4ba63b4f93b3995b55eb5c13ea4346a95229", "0xa0d43822175af83d9b1833eeec918f02833ce2b5", "0x1bdb4c119225abaca0bfe12610789902851221ab"]
  says: "the Safe has 3 owners"
  for: [what]
- id: code-b42d4ba6
  code: "0xb42d4ba63b4f93b3995b55eb5c13ea4346a95229"
  is: empty
  says: "owner 0xb42d4ba6 has no code: a plain ECDSA key"
  for: [what]
- id: code-a0d43822
  code: "0xa0d43822175af83d9b1833eeec918f02833ce2b5"
  is: empty
  says: "owner 0xa0d43822 has no code: a plain ECDSA key"
  for: [what]
- id: code-1bdb4c11
  code: "0x1bdb4c119225abaca0bfe12610789902851221ab"
  is: empty
  says: "owner 0x1bdb4c11 has no code: a plain ECDSA key"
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
  claims: "49417a8d51c41eb6a343006faa8b6cb9f9b3fec46cd2151457bd5d10d9f29bde"
related: []
---

## What happens

This Safe runs any transaction that 2 of its 3 owners approve. All 3 are plain keys that approve with ECDSA signatures. A quantum attacker who recovers 2 of those keys can sign as those owners and take what the Safe holds or change the owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers the signer with ecrecover over the transaction hash.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) also recovers eth_sign-style signatures with ecrecover.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) checks contract owners through isValidSignature.

## Reviewer notes

### Mechanism

The proxy delegates to the GnosisSafe 1.3.0 singleton. checkNSignatures loops over threshold-many 65-byte slots. v==0 treats r as a contract owner and requires isValidSignature(data, contractSignature) to return the EIP-1271 magic value (line 285). v==1 accepts an approveHash or msg.sender (line 291). v>30 runs ecrecover on the eth_sign-prefixed hash (line 295); otherwise ecrecover(dataHash, v, r, s) (line 299). Line 301 requires each recovered address to be an owner, in ascending order. An EOA owner is satisfied only through ecrecover or a transaction it sends itself, so forging threshold-many ECDSA signatures passes this check. Owner changes need the same threshold, so a contract owner using a post-quantum scheme removes that owner's ECDSA path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. The owners, present and former, paid in $2.0M and took out $40.9M, so nothing left is shown to be theirs. Most of what came in is the Safe's own swaps and savings deposits; the largest outside payer is 0x33a47b81 with $124.9M. Nothing shows whose that is.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921). The front gives the owners and the threshold. The project, safe, is taken out.
