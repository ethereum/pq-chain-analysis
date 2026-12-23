---
id: multisigpool-379c1515-fixed-signer
format: 2
title: ApeX pool locks once two of its three fixed signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if two signers move their own accounts to real code; the three signers are fixed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  name: MultiSigPool
  code: verified
  code_url: https://etherscan.io/address/0x379c15156b527d6e693bed60d1fbb44ce46046b8#code
  copies: 3
  family: 760b27348dbc5302300e5e5ba0252ca8
  upgradeable: 'no'
value:
  usd: 8
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the pool's balance with two signatures before a second signer account takes real code.
evidence_level: source
checks:
- id: fixed
  source: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  file: contracts/core/MultiSigPool.sol
  line: 79
  has: signers = allowedSigners;
  says: the signers are stored in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: recover-eth
  source: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  file: contracts/core/MultiSigPool.sol
  lines:
  - 192
  - 196
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawETH recovers each signature and requires a stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-erc20
  source: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  file: contracts/core/MultiSigPool.sol
  lines:
  - 237
  - 241
  has: require(isAllowedSigner(signer),"not allowed signer");
  says: withdrawErc20 requires each recovered address to be a stored signer
  for:
  - what
- id: allowed
  source: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  file: contracts/core/MultiSigPool.sol
  line: 186
  has: require(allSigners[0] != allSigners[1],"can not be same signer");
  says: two different signers must sign
  for:
  - justification
  - what
- id: starkex-fwd
  source: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  file: contracts/core/MultiSigPool.sol
  lines:
  - 153
  - 160
  has: starkEx.depositERC20(starkKey, ASSET_TYPE, positionId, returnAmount);
  says: on mainnet deposits go straight to StarkEx
  for:
  - whose
- id: s0
  call: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  fn: signers(uint256)(address)
  args:
  - '0'
  is: '0x04b4b6f7a61b121cb4913871e3ab52ce77589128'
  says: first stored signer
  for:
  - action
  - what
- id: s1
  call: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  fn: signers(uint256)(address)
  args:
  - '1'
  is: '0x467c78ef773c91836ccfdafd8ed0be12a64476d3'
  says: second stored signer
  for:
  - action
  - what
- id: s2
  call: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  fn: signers(uint256)(address)
  args:
  - '2'
  is: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  says: third stored signer
  for:
  - action
  - what
- id: s3
  call: '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  fn: signers(uint256)(address)
  args:
  - '3'
  reverts: true
  says: there are only three signers
  for:
  - what
- id: c0
  code: '0x04b4b6f7a61b121cb4913871e3ab52ce77589128'
  is: empty
  says: first signer has no code
  for:
  - what
- id: c1
  code: '0x467c78ef773c91836ccfdafd8ed0be12a64476d3'
  is: empty
  says: second signer has no code
  for:
  - what
- id: c2
  code: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  is: empty
  says: third signer has no code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x379c15156b527d6e693bed60d1fbb44ce46046b8'
  is: '4400585277841953'
  says: the pool holds about 0.0044 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-379c1515, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ApeX MultiSigPool: withdrawals need 2 of 3 constructor-fixed signers; no owner or admin exit,
    so the 0.0044 ETH (the operator''s; mainnet deposits go to StarkEx) locks once two signers take code: a migration
    notice, funds-locked. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds two signers'' signatures submits the withdrawal after calling both signers'' accounts first, whose code vouches for their signatures; the pool holds the operator''s own remainder and the payouts make general calls, so nothing else locks'
related: []
---

## What happens

The ApeX pool pays out ETH and tokens only when two of three signers fixed at deployment sign with ECDSA. All three are plain accounts today; once two take real code, nothing leaves the pool. An EIP-7702 delegation keeps working.

## Evidence

- [withdrawETH](https://etherscan.io/address/0x379c15156b527d6e693bed60d1fbb44ce46046b8#code) recovers each signature with ECDSA and requires two different stored signers; the constructor sets them for good.

## Reviewer notes

### Mechanism

The constructor (lines 71-85) stores exactly three distinct signers; no function writes signers again (the source says they cannot be changed). withdrawETH (176-207), withdrawErc20 (220-249) and factTransferErc20 (264-303) each recover every signature with OpenZeppelin ECDSA.recover over an EIP-191 hash, require the recovered address to equal the named signer and to be in the stored list (isAllowedSigner, 314-322), and require two different signers. Anyone can submit; no path checks the caller. On mainnet deposit forwards the USDC to StarkEx (152-161), so the pool holds what the operator left here: about 0.0044 ETH at the block. No call in the 90 days to the block; the last recoveries were at block 19,081,349.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: only ECDSA.recover is used (lines 193, 238, 284).
- Ruled out: a direct path: no withdraw function checks or trusts the caller.
- Ruled out: a signer replacement: signers is written only in the constructor (line 79).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
