---
id: clustersale-f3c25dc6-rotate-signer-before-migrating
format: 2
title: Cluster sale stops selling if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3c25dc6316200f280e5a4de57845b9b35657a50'
  name: ClusterSale
  code: verified
  code_url: https://etherscan.io/address/0xf3c25dc6316200f280e5a4de57845b9b35657a50#code
  copies: 1
  upgradeable: 'no'
  admin: '0x800b3fc43e42255efc2b38279608b1a142372b0a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifier with setVerifier before moving the verifier key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf3c25dc6316200f280e5a4de57845b9b35657a50'
  file: contracts/ClusterSale.sol
  line: 60
  has: messageHash.recover(param.v, param.r, param.s) == verifier,
  says: the signature is recovered with ECDSA and must equal the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0xf3c25dc6316200f280e5a4de57845b9b35657a50'
  file: contracts/ClusterSale.sol
  lines:
  - 80
  - 82
  has: onlyVerified(param)
  says: buyCluster runs the signature check before any purchase
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf3c25dc6316200f280e5a4de57845b9b35657a50'
  file: contracts/ClusterSale.sol
  lines:
  - 137
  - 139
  has: function setVerifier(address _verifier) external onlyOwner {
  says: the owner can replace the verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0xf3c25dc6316200f280e5a4de57845b9b35657a50'
  fn: verifier()(address)
  is: '0xd9154de52f292a2c0f0a1168a7d3994ace39cc7f'
  says: the verifier key set at the block
  for:
  - what
- id: verifier-eoa
  code: '0xd9154de52f292a2c0f0a1168a7d3994ace39cc7f'
  is: empty
  says: the verifier's account has no code at the block, so it still signs
  for:
  - notes
- id: owner
  call: '0xf3c25dc6316200f280e5a4de57845b9b35657a50'
  fn: owner()(address)
  is: '0x800b3fc43e42255efc2b38279608b1a142372b0a'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x800b3fc43e42255efc2b38279608b1a142372b0a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x800b3fc43e42255efc2b38279608b1a142372b0a'
  is: 18
  says: the owner has sent 18 transactions, so its key is in use
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3c25dc6316200f280e5a4de57845b9b35657a50'
  is: 0
  says: the sale holds no ETH at the block
  for:
  - notes
- id: weth
  call: '0xf3c25dc6316200f280e5a4de57845b9b35657a50'
  fn: weth()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the sale takes ETH, not WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f3c25dc6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ClusterSale sells clusters only with a permission signed with ECDSA by one stored verifier (buyCluster,
    onlyVerified); no ERC-1271 path and the recovery forwards all gas. The owner (a live account) replaces it with
    setVerifier, so it breaks only if the verifier key moves to real code unprepared: a migration notice, PQ-17
    INFORMATIONAL (was LOW). It holds 0 ETH and has no pause or end time. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyCluster runs onlyVerified (ClusterSale.sol:82), which requires ECDSA recover == verifier (line 60); owner (EOA) can replace it via setVerifier (137-139); no pause/end flag."
  claims: "b9201cf9a23f6b2856ec667a7242d28815f8004de898014d3060711eb48e3667"
related: []
---

## What happens

This sale sells clusters only when a buyer brings a permission signed with ECDSA by one stored verifier key. If that key's account takes real code, every purchase reverts until the owner sets a new verifier; an EIP-7702 delegation keeps working.

## Evidence

- [buyCluster](https://etherscan.io/address/0xf3c25dc6316200f280e5a4de57845b9b35657a50#code) requires an ECDSA signature that recovers to the stored verifier.
- The [owner](https://etherscan.io/address/0x800b3fc43e42255efc2b38279608b1a142372b0a), an account without code, can replace the verifier with setVerifier.

## Reviewer notes

### Mechanism

buyCluster (ClusterSale.sol, lines 80-135) runs the onlyVerified modifier (lines 47-66): it builds the EIP-712 hash of the BuyParam fields, recovers it with OpenZeppelin ECDSA.recover(v, r, s), which calls ecrecover and reverts on a zero result, and requires the result to equal the stored verifier (line 60). It then marks the hash used, checks the deadline and that the caller is the clusterReceiver, and forwards the ETH to the treasury and the invite receiver with transfer (weth is unset at the block). setVerifier (lines 137-139, onlyOwner) replaces the verifier. At block 26,438,999 the verifier is 0xd9154de52f292a2c0f0a1168a7d3994ace39cc7f, an account with no code and nonce 0 (a signing-only key, presumed live), and the owner is 0x800b3fc43e42255efc2b38279608b1a142372b0a, an account with no code and nonce 18. Under EIP-8151 a verifier whose account takes real code recovers nothing, so recover reverts and no purchase goes through until the owner sets a new verifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: onlyVerified has none (lines 59-62), only ECDSA.recover.
- Ruled out: a purchase without a signature: buyCluster is the only buying function and always runs onlyVerified (line 82).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call with all gas forwarded.
- Ruled out: a closed sale: the contract has no pause or end flag; each permission carries its own deadline, so the path stays open while the verifier signs. Its activity is not read here (no log scan).
- Ruled out: funds at stake in the contract: its ETH balance is 0 at the block and buyCluster forwards payments to the treasury in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
