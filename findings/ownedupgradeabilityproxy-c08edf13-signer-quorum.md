---
id: ownedupgradeabilityproxy-c08edf13-signer-quorum
format: 2
title: "XOR bridge pays out and mints on three peers' forgeable ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pay out the bridge and mint XOR; the proxy's owner can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc08edf13be9b9cc584c5da8004ce7e6be63c1316"
  name: "OwnedUpgradeabilityProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc08edf13be9b9cc584c5da8004ce7e6be63c1316#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x64ed8a26b434e8ab1bf982bc7caa57c0ce438504"
value:
  usd: 1693
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum peer signatures on payouts and mints."
evidence_level: source
checks:
- id: "impl"
  call: "0xc08edf13be9b9cc584c5da8004ce7e6be63c1316"
  fn: "implementation()(address)"
  is: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  says: "the proxy runs Master at 0xb555...4146"
  for:
  - proxy_of
  - upgradeable
- id: "owner"
  call: "0xc08edf13be9b9cc584c5da8004ce7e6be63c1316"
  fn: "proxyOwner()(address)"
  is: "0x64ed8a26b434e8ab1bf982bc7caa57c0ce438504"
  says: "the proxy owner at the block"
  for:
  - justification
  - action
  - admin
- id: "upgrade"
  source: "0xc08edf13be9b9cc584c5da8004ce7e6be63c1316"
  file: "OwnedUpgradeabilityProxy.sol"
  lines: [70, 72]
  has: "function upgradeTo(address implementation) public onlyProxyOwner { _upgradeTo(implementation);"
  says: "the proxy owner can replace the implementation"
  for:
  - justification
  - upgradeable
  - action
- id: "ecdsa"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  line: 306
  has: "address res = ecrecover(simple_hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "match"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  line: 280
  has: "if (isPeer[recoveredAddress] != true || uniqueAddresses[recoveredAddress] == true) {"
  says: "a recovered address counts only if it is a stored peer, once"
  for:
  - what
  - evidence-1
- id: "need"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  line: 266
  has: "uint needSigs = peersCount - (peersCount - 1) / 3;"
  says: "the number of peer signatures required"
  for:
  - what
  - evidence-1
- id: "count"
  call: "0xc08edf13be9b9cc584c5da8004ce7e6be63c1316"
  fn: "peersCount()(uint256)"
  is: "3"
  says: "three peers at the block, so needSigs is 3"
  for:
  - what
  - evidence-1
  - justification
- id: "withdraw"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  lines: [209, 236]
  has: "to.transfer(amount);"
  says: "withdraw pays out after checkSignatures passes"
  for:
  - what
  - evidence-2
- id: "mint"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  lines: [320, 341]
  has: "xorTokenInstance.mintTokens(beneficiary, amount);"
  says: "mintTokensByPeers mints XOR after checkSignatures passes"
  for:
  - what
  - evidence-2
  - justification
- id: "addpeer"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  lines: [103, 119]
  has: "addPeer(newPeerAddress);"
  says: "addPeerByPeer adds a peer on the peers' signatures"
  for:
  - notes
- id: "rmpeer"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  lines: [124, 141]
  has: "removePeer(peerAddress);"
  says: "removePeerByPeer removes a peer on the peers' signatures"
  for:
  - notes
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc08edf13be9b9cc584c5da8004ce7e6be63c1316"]
  is: "1085666423068053022"
  says: "the ETH it holds at the block"
  for:
  - what
  - evidence-3
  - whose
- id: "xor"
  call: "0x40fd72257597aa14c7231a7b1aaa29fce868f677"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc08edf13be9b9cc584c5da8004ce7e6be63c1316"]
  is: "726000000000000000000"
  says: "the XOR it holds at the block"
  for:
  - what
  - evidence-3
- id: "withdraw-open"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  lines: [219, 223]
  has: "public"
  says: "withdraw is public with no caller check before the signature check"
  for:
  - notes
- id: "mint-open"
  source: "0xb555a614ff188698d479ab807398f5d1b4a24146"
  file: "Master.sol"
  lines: [330, 333]
  has: "public"
  says: "mintTokensByPeers is public with no caller check"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: withdraw and mintTokensByPeers need checkSignatures (Master.sol 258-293), ecrecover against stored peers, all three of three, no pause guards them, and the proxy's owner can upgrade"
  claims: "b055cc46fdbc028cb4113994bef6cb959d6918c2a4c5821032bd9482babfa9f0"
related:
- ownedupgradeabilityproxy-c08edf13-rotate-signer-before-migrating
---

## What happens

This bridge holds ETH and tokens for users of another chain, and mints XOR. It pays or mints when all three of its peers sign with ECDSA. A quantum attacker who derives the three keys can take the balance and mint XOR to any address.

## Evidence

- [The bridge](https://etherscan.io/address/0xb555a614ff188698d479ab807398f5d1b4a24146#code) recovers each signature with ecrecover and counts stored peers; with three peers, all three must sign.
- A passing request pays ETH or tokens, or [mints XOR](https://etherscan.io/address/0xb555a614ff188698d479ab807398f5d1b4a24146#code), to the address it names.
- It holds [1.09 ETH](https://etherscan.io/address/0xc08edf13be9b9cc584c5da8004ce7e6be63c1316) and 726 XOR.

## Reviewer notes

### Mechanism

withdraw and mintTokensByPeers are public and require checkSignatures (lines 258-293): ecrecover on the eth_sign hash, isPeer, no repeats, and peersCount - (peersCount - 1) / 3 signatures. Peers are added and removed on the same signatures. The proxy's owner, one account, can replace the code. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,276 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xc08edf13be9b9cc584c5da8004ce7e6be63c1316: verified, name OwnedUpgradeabilityProxy
- value at block 26,700,000: 1.09 ETH + 1 priced token = $1,693
- Ruled out: a caller check: both functions are public.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: the proxy's owner upgrades).
