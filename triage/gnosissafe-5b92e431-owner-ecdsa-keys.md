---
id: gnosissafe-5b92e431-owner-ecdsa-keys
format: 2
title: This Safe accepts owner ECDSA signatures that a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: Owners approve with ECDSA; owners can swap EOAs for post-quantum signer contracts, which the Safe
  accepts.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b92e431f93024ea3ec20b311d83ac6035bd50e1'
  name: GnosisSafe
  project:
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 2634591
  whose:
  basis: held
activity:
  txs_90d: 24
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, approved by the current owner threshold.
evidence_level: source
checks:
- id: c1
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign path recovers the signer with ecrecover.
  for:
  - evidence-1
  - what
- id: c2
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default path recovers the signer with ecrecover over dataHash.
  for:
  - evidence-1
  - justification
  - what
- id: c-owner
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0)
  line: 301
  says: Recovered signer must be an owner, ascending.
  for:
  - evidence-2
  - what
- id: c-1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)
  line: 285
  says: Contract owners are validated via ERC-1271 with the full signature.
  for:
  - action
  - evidence-3
  - justification
- id: threshold
  call: "0x5b92e431f93024ea3ec20b311d83ac6035bd50e1"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "2 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x5b92e431f93024ea3ec20b311d83ac6035bd50e1"
  fn: "getOwners()(address[])"
  is: ["0xac4348b9769810e5aa72b50ae4a45b1440b7ae66", "0x8003356716caa7107b772107f627fdfe1b905c45", "0xe5f481112b5e6cd2a59a3697369918e39d13a104"]
  says: "the Safe has 3 owners"
  for: [what]
- id: code-ac4348b9
  code: "0xac4348b9769810e5aa72b50ae4a45b1440b7ae66"
  is: empty
  says: "owner 0xac4348b9 has no code: a plain ECDSA key"
  for: [what]
- id: code-80033567
  code: "0x8003356716caa7107b772107f627fdfe1b905c45"
  is: empty
  says: "owner 0x80033567 has no code: a plain ECDSA key"
  for: [what]
- id: code-e5f48111
  code: "0xe5f481112b5e6cd2a59a3697369918e39d13a104"
  is: empty
  says: "owner 0xe5f48111 has no code: a plain ECDSA key"
  for: [what]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5b92e431f93024ea3ec20b311d83ac6035bd50e1"]
  is: 1987457604923
  says: "the wallet holds 1,987,457.60 USDC"
  for: [what]
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5b92e431f93024ea3ec20b311d83ac6035bd50e1"]
  is: 305359837870900848213
  says: "the wallet holds 305.36 ETH"
  for: [what]
- id: paid-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008da61a1996edad8e5709f9494542c5e0ab478557", "0x0000000000000000000000005b92e431f93024ea3ec20b311d83ac6035bd50e1"]
  from: 25048676
  to: 25048676
  has: "0000000000000000000000000000000000000000000000000000000cf605c1e0"
  says: "0x8da61a19, the account that funded an owner, paid in 55,667.18 USDC"
  for: [notes]
- id: paid-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000011235534a66a33c366b84933d5202c841539d1c9", "0x0000000000000000000000005b92e431f93024ea3ec20b311d83ac6035bd50e1"]
  from: 22670512
  to: 22670512
  has: "000000000000000000000000000000000000000000000000000007e9a068d800"
  says: "0x11235534, no owner, paid in 8,700,000 USDT"
  for: [notes]
- id: funded-1
  tx: "0xac14b30927a1d0b581ff72c1268e07fca17a195d74e7af8723e956a0d54b0ac6"
  to: "0xac4348b9769810e5aa72b50ae4a45b1440b7ae66"
  ok: true
  says: "0x8da61a19 had sent 0xac4348b9, an owner, 0.09198 ETH three blocks before that owner ran this Safe"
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
  claims: "ae0f2ddcb9c40d2254525fc5001d926f7db967a883fa9ce34d06900810315d48"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-run ok: 2-of-3 plain-key Safe holding 2.0M USDC and 305 ETH; 0x8da61a19's funding and the other payers back the mixed whose."
  claims: "0377d7e6929430e27061a812374e8686c3e67d82127c8abd41ce3a39affbfb37"
related: []
---

## What happens

This Safe holds about 2.0M USDC and 305 ETH, and runs any transaction that 2 of its 3 owners approve. All three are plain keys that approve with ECDSA signatures. A quantum attacker who recovers two of those keys can sign as those owners and take everything.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers the signer with ecrecover(dataHash, v, r, s) and the eth_sign variant.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) requires the recovered address to be an owner, in ascending order.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) also accepts contract owners through isValidSignature on the full signature.

## Reviewer notes

### Mechanism

The proxy delegates to the GnosisSafe 1.3.0 singleton. checkNSignatures splits each 65-byte slot: v==0 calls ISignatureValidator(owner).isValidSignature(data, contractSignature) (line 285); v==1 needs msg.sender or approvedHashes (line 291); v>30 ecrecovers the eth_sign-prefixed hash (line 295); otherwise ecrecover(dataHash, v, r, s) (line 299). Line 301 requires each recovered address to be an owner, strictly ascending. An EOA owner is satisfied by ecrecover, so recovering threshold-many owner private keys from public keys exposed in prior signatures lets an attacker pass execTransaction and transfer assets or change owners. Contract owners are checked through ERC-1271 with the full signature, so swapping EOAs for post-quantum signer contracts removes the ECDSA path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. 0x8da61a19 paid in $360k; it had sent owner 0xac4348b9 the ETH that owner then ran the Safe with. Former owner 0x4d3f2633 paid $65k. The present owners took out more ($472k) than they paid in ($257k). Together that is under 0.1% of the $1.44 billion that came in. 22 Safes that its owners also control paid about $17M up to block 26,738,500. The largest, 0x1380e0e2 with $7.8M, got its money from 0x08ec0883, which nothing ties to an owner; the other 21 come to under 1%. Other accounts paid the rest, the largest 0x11235534 with $1.32 billion; almost all of it has left, and nothing shows whose the rest is.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921). The front names the holdings. The front gives the owners and the threshold. The project, safe, is taken out.
