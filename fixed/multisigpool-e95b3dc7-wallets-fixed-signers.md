---
id: multisigpool-e95b3dc7-wallets-fixed-signers
format: 2
title: ApeX MultiSigPool locks once two of its three fixed signers take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when signers move their own accounts to real code; the three are fixed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  name: MultiSigPool
  code: verified
  code_url: https://etherscan.io/address/0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4269
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the pool's balance before a second of the three signer keys moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  file: contracts/core/MultiSigPool.sol
  lines:
  - 193
  - 197
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: each signature is recovered with ECDSA and must be an allowed signer
  for:
  - evidence-1
  - justification
  - what
- id: two
  source: '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  file: contracts/core/MultiSigPool.sol
  lines:
  - 185
  - 187
  has: require(allSigners[0] != allSigners[1],"can not be same signer");
  says: a withdrawal needs at least two different signers
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  file: contracts/core/MultiSigPool.sol
  lines:
  - 72
  - 79
  has: signers = allowedSigners;
  says: the constructor stores exactly three signers; nothing else writes them
  for:
  - action
  - evidence-1
  - justification
  - what
- id: s0
  call: '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x015155d9f7bb601fbf25084c106531c759c05379'
  says: signer 1
  for:
  - action
  - what
- id: s1
  call: '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x321072f3ce95eda4cc87f42fa483a5822a8a7a92'
  says: signer 2
  for:
  - action
  - what
- id: s2
  call: '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xfa85bea9b0f2d9540040118beacbad7258f45d81'
  says: signer 3
  for:
  - action
  - what
- id: s3
  call: '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - notes
- id: c0
  code: '0x015155d9f7bb601fbf25084c106531c759c05379'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c1
  code: '0x321072f3ce95eda4cc87f42fa483a5822a8a7a92'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: c2
  code: '0xfa85bea9b0f2d9540040118beacbad7258f45d81'
  is: empty
  says: signer 3 has no code
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de'
  is: 2360154802942677951
  says: the pool holds 2.36 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e95b3dc7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigPool: three signers fixed at construction (none with code); every exit needs two distinct
    recovered signers, no direct path; the 2.36 ETH exit forwards all gas. Locks once two signers take real code:
    funds-locked. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: every withdrawal (4,087 over its history: 4,024 factTransferErc20 and 63 withdrawErc20 calls, no withdrawETH)
    was sent by the deployer 0x243a...2806, ApeX''s operator, and the pool holds its own payout float: mainnet deposits
    go straight to StarkEx (MultiSigPool.sol lines 143-152), and the 2.36 ETH came in by plain transfers that credit
    nobody. The operator sends the payout and calls the migrated signers'' wallets first, so they vouch; the recipient
    is in the signed hash (line 190) and the ETH call forwards all gas (line 204), so nothing else locks.'
related: []
---

## What happens

The pool pays ETH and tokens out only with ECDSA signatures from two of the three signers fixed at deployment; anyone may submit them. A signer with real code no longer counts; an EIP-7702 delegation keeps working. Once two of the three have real code, the 2.36 ETH it holds is locked.

## Evidence

- [withdrawETH](https://etherscan.io/address/0xe95b3dc78c0881dea17a69bafc6cfeb8d891e9de#code) requires two or more ECDSA signatures from the stored signers; no function changes them.

## Reviewer notes

### Mechanism

withdrawETH, withdrawErc20 and factTransferErc20 (MultiSigPool.sol lines 177-304) need at least two distinct entries, recover each signature with OpenZeppelin ECDSA.recover over the prefixed operation hash, and require each to equal the named signer and be in signers. The constructor stores exactly three signers (lines 71-79) and no function writes signers again. The caller is not checked, so a signer with code loses only its signature. At the block the signers are 0x0151..5379, 0x3210..7a92 and 0xfa85..5d81, all without code. Mainnet deposits go straight to StarkEx (lines 144-152), so the pool keeps no user deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for a signer with code: no withdrawal checks the caller, and none asks ERC-1271 (lines 177-304).
- Ruled out: a signer setter or upgrade: none in the source; not a proxy.

### Questions

- Who sent the 2.36 ETH the pool holds (operator liquidity or users)? Needs the pool's incoming transfers or logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
