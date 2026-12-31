---
id: gnosissafe-7ce3ec68-owner-ecdsa-keys
format: 2
title: Safe multisig 0x7ce3 lets a quantum attacker with two owner keys move all funds
status: candidate
severity: MEDIUM
justification: Owner ECDSA keys authorize everything; MEDIUM since owners can swap EOAs for post-quantum ERC-1271
  signer contracts.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ce3ec6845780e8f69b1a19edf8148d7cbb77a7d'
  name: GnosisSafe
  project:
  code: verified
  code_url: https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code
  proxy_of: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  copies: 1
value:
  usd: 24721066
  whose:
  basis: held
activity:
  txs_90d: 16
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
  says: eth_sign signatures are verified with ecrecover.
  for:
  - evidence-2
  - what
- id: c2
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default signatures are verified with ecrecover over the Safe tx hash.
  for:
  - evidence-1
  - justification
  - what
- id: own
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  line: 301
  says: Recovered signer must be a registered owner.
  for:
  - evidence-1
  - what
- id: v0
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)
  line: 285
  says: Contract owners are verified via ERC-1271 isValidSignature.
  for:
  - action
  - evidence-3
  - justification
- id: threshold
  call: "0x7ce3ec6845780e8f69b1a19edf8148d7cbb77a7d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "2 owner approvals are needed"
  for: [what]
- id: owners
  call: "0x7ce3ec6845780e8f69b1a19edf8148d7cbb77a7d"
  fn: "getOwners()(address[])"
  is: ["0x7f97049269bcb015745dd785e5d9486155f3d362", "0xfb11198645b0aab4b191d202146f54903cc7ec7a", "0x560da9271cfc2c4be8cbfb6f8848ef304b02cca6", "0xdf1a03f881950ae8e5a87e22d35e145ebdac6516"]
  says: "the Safe has 4 owners"
  for: [what]
- id: code-7f970492
  code: "0x7f97049269bcb015745dd785e5d9486155f3d362"
  is: empty
  says: "owner 0x7f970492 has no code: a plain ECDSA key"
  for: [what]
- id: code-fb111986
  code: "0xfb11198645b0aab4b191d202146f54903cc7ec7a"
  is: empty
  says: "owner 0xfb111986 has no code: a plain ECDSA key"
  for: [what]
- id: code-560da927
  code: "0x560da9271cfc2c4be8cbfb6f8848ef304b02cca6"
  is: empty
  says: "owner 0x560da927 has no code: a plain ECDSA key"
  for: [what]
- id: code-df1a03f8
  code: "0xdf1a03f881950ae8e5a87e22d35e145ebdac6516"
  is: empty
  says: "owner 0xdf1a03f8 has no code: a plain ECDSA key"
  for: [what]
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7ce3ec6845780e8f69b1a19edf8148d7cbb77a7d"]
  is: 18000014023800
  says: "the wallet holds 18,000,014.02 USDT"
  for: [what]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7ce3ec6845780e8f69b1a19edf8148d7cbb77a7d"]
  is: 2711383772156
  says: "the wallet holds 2,711,383.77 USDC"
  for: [what]
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7ce3ec6845780e8f69b1a19edf8148d7cbb77a7d"]
  is: 1615418473152477180672
  says: "the wallet holds 1,615.42 ETH"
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
  claims: "5aa00c0ec5847956e9b2db76ad60ef2a023123a5e7380f8244d6d85ec694f772"
related: []
---

## What happens

This Safe holds about 18.0M USDT, 2.7M USDC and 1,615 ETH, and runs any transaction that 2 of its 4 owners approve. All 4 are plain keys that approve with ECDSA signatures. A quantum attacker who recovers 2 of those keys can sign as those owners and take it all or change the owners.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers the signer with ecrecover and accepts it if it is an owner.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) also accepts eth_sign signatures through ecrecover.
- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) validates contract owners through isValidSignature.

## Reviewer notes

### Mechanism

Proxy runs GnosisSafe 1.3.0 singleton 0xd9db270c. execTransaction calls checkNSignatures, which loops over threshold-many 65-byte slots (line 256). v==0: contract owner checked via ISignatureValidator.isValidSignature (line 285); v==1: approveHash or msg.sender (line 291); v>30: ecrecover of eth_sign hash (line 295); else ecrecover(dataHash,v,r,s) (line 299). Line 301 requires the recovered address to be an owner, ascending. Kev's census reads this Safe as 2 of 4. Recovering two owner keys therefore authorizes any call, including swapOwner or changeMasterCopy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No guard set on this Safe
- Ruled out: No modules enabled on this Safe
- Whose money: read from Etherscan's full lists up to block 26,438,999, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. No owner paid in. One account, 0x05cdb152, paid in 99.9% and has had all but $24.6M back. It also sent all four owners their first ETH, but it has sent more than 435,000 transactions and pays the public, as an exchange's account does, so that does not make its money theirs.
- Ruled out: project: the card named safe, but the Safe team does not hold these keys, and nothing shows who runs this multisig, so no project is set.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921). The front names the holdings. The front gives the owners and the threshold. The project, safe, is taken out.
