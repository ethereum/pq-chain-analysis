---
id: multisigpoolv5withpermit-c0a1a1e4-fixed-signer
format: 2
title: StarkEx deposit pool locks once two of its three fixed signers take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signers' own accounts take real code; the funds lock once two of the three do.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  name: MultiSigPoolV5WithPermit
  code: verified
  code_url: https://etherscan.io/address/0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5#code
  copies: 2
  family: dea94a65eb326ceb4dd5df4fd17e7509
  upgradeable: 'no'
value:
  usd: 932
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the pool's USDT and ETH, or move to a new pool, before a second of the three signers takes real
  code.
evidence_level: source
checks:
- id: set
  source: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  file: contracts/core/MultiSigPoolV5WithPermit.sol
  lines:
  - 55
  - 63
  has: signers = allowedSigners;
  says: the constructor stores the signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: len
  source: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  file: contracts/core/MultiSigPoolV5WithPermit.sol
  line: 56
  has: require(allowedSigners.length == 3
  says: exactly three signers
  for:
  - evidence-1
  - justification
  - what
- id: rec-eth
  source: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  file: contracts/core/MultiSigPoolV5WithPermit.sol
  lines:
  - 229
  - 240
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawETH recovers at least two ECDSA signatures of allowed signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-erc20
  source: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  file: contracts/core/MultiSigPoolV5WithPermit.sol
  lines:
  - 274
  - 285
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawErc20 does the same
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-mpc
  source: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  file: contracts/core/MultiSigPoolV5WithPermit.sol
  lines:
  - 322
  - 339
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawErc20ForMPC does the same
  for:
  - what
- id: rec-fact
  source: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  file: contracts/core/MultiSigPoolV5WithPermit.sol
  lines:
  - 374
  - 385
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: factTransferErc20 does the same
  for:
  - what
- id: dep-fwd
  source: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  file: contracts/core/MultiSigPoolV5WithPermit.sol
  lines:
  - 137
  - 144
  has: starkEx.depositERC20(starkKey, ASSET_TYPE, positionId, returnAmount);
  says: deposit forwards to StarkEx on mainnet
  for:
  - evidence-2
  - whose
- id: permit-fwd
  source: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  file: contracts/core/MultiSigPoolV5WithPermit.sol
  lines:
  - 199
  - 205
  has: IStarkEx(STARKEX_ADDRESS).depositERC20(starkKey, ASSET_TYPE, positionId, amount);
  says: depositWithPermit forwards to StarkEx on mainnet
  for:
  - evidence-2
  - whose
- id: s0
  call: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x38acc82ed19e303841e222d7e933846001f969f8'
  says: signer 0
  for:
  - justification
  - what
- id: s1
  call: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x811aba59f2486a0a6d93b8c708086d9a789dcfe2'
  says: signer 1
  for:
  - justification
  - what
- id: s2
  call: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x5c37d9fcd71f8d0d9e11a58b73d49148cf3a0323'
  says: signer 2
  for:
  - justification
  - what
- id: s3
  call: '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - notes
- id: c0
  code: '0x38acc82ed19e303841e222d7e933846001f969f8'
  is: empty
  says: signer 0 has no code
  for:
  - notes
- id: c1
  code: '0x811aba59f2486a0a6d93b8c708086d9a789dcfe2'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: c2
  code: '0x5c37d9fcd71f8d0d9e11a58b73d49148cf3a0323'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  is: '906687629'
  says: the pool holds 906.69 USDT
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5'
  is: '14743348326425969'
  says: the pool holds 0.0147 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-c0a1a1e4, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the address is edgeX''s EdgeXDepositor (deposits into edgeX''s StarkPerpetual 0xfaae…83dd),
    not an ApeX pool; the card and notice should name edgeX (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigPoolV5WithPermit: every exit needs ECDSA signatures from 2 of 3 signers fixed at deployment,
    no setter; deposits go straight to StarkEx (0xfaae...83dd); the 906.69 USDT and 0.0147 ETH (and 0.0001 TUSD)
    lock once two signers take real code: funds-locked. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The refuter objected
    to the title''s project name (ApeX; its study table says edgeX); the reader dropped the name, as neither comes
    from verified source or the chain.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator loses (its pool balance; user deposits go straight to StarkEx, MultiSigPoolV5WithPermit.sol:137-146, :199-207); the operator sends the withdrawal itself (no caller check, :265-273) and its signers' wallets vouch for their signatures."
related: []
---

## What happens

The pool pays out ETH and tokens only with ECDSA signatures from two different signers of three fixed at deployment, with no way to replace them. A signer whose account takes real code stops counting; once two of the three do, the pool's 906.69 USDT and 0.0147 ETH are locked.

## Evidence

- [MultiSigPoolV5WithPermit](https://etherscan.io/address/0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5#code) stores three signers in its constructor and recovers two or more ECDSA signatures in every withdrawal.
- On mainnet the [deposit](https://etherscan.io/address/0xc0a1a1e4af873e9a37a0cac37f3ab81152432cc5#code) paths pass users' USDT straight to StarkEx, so the pool's balance is the operator's.

## Reviewer notes

### Mechanism

The constructor (55-69) requires exactly three distinct signers and stores them in signers; no function writes signers again and the contract is not a proxy. withdrawETH (221-252), withdrawErc20 (265-294), withdrawErc20ForMPC (310-348) and factTransferErc20 (363-402) each require at least two signatures with the first two from different addresses, recover each with OpenZeppelin ECDSA.recover and require isAllowedSigner; there is no ERC-1271 path and no owner exit. Any caller may submit, so no direct-call path exists. With one signer on real code, the other two still sign; with two on real code, no withdrawal can pass. deposit (87-148) and depositWithPermit (166-209) forward USDT to StarkEx on chain id 1, so user deposits do not stay here. All three signers have no code at the block; two have nonce 0 (keys that only sign), one nonce 71.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: PQ-19: every exit needs two recovered signatures; a signer cannot act by calling.
- Ruled out: a rotation or upgrade path: no setter for signers, not a proxy.
- Ruled out: a fourth signer: signers(3) reverts.

### Questions

- The pool holds a second token per the tool; which, and how much?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
