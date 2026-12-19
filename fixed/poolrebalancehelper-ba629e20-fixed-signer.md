---
id: poolrebalancehelper-ba629e20-fixed-signer
format: 2
title: Rebalance helper locks withdrawals if two of its fixed signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if two of its three fixed signers move their accounts to real code; it holds nothing
  now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  name: PoolRebalanceHelper
  code: verified
  code_url: https://etherscan.io/address/0xba629e206dfb3c6b1b874e6f44a734eadbe75bef#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw any ETH or tokens here with two signer keys before moving two signer accounts to real code; then
  send nothing here.
evidence_level: source
checks:
- id: recover-eth
  source: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  file: contracts/core/PoolRebalanceHelper.sol
  lines:
  - 146
  - 150
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawETH recovers each signature with ECDSA and requires it to be the named, allowed signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-erc20
  source: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  file: contracts/core/PoolRebalanceHelper.sol
  lines:
  - 183
  - 195
  has: require(isAllowedSigner(signer),"not allowed signer");
  says: withdrawErc20 requires at least two signatures, each recovered with ECDSA from an allowed signer
  for:
  - action
  - evidence-1
  - what
- id: allowed
  source: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  file: contracts/core/PoolRebalanceHelper.sol
  lines:
  - 210
  - 218
  has: if (signers[i] == signer) {
  says: an allowed signer is one in the stored signers array
  for:
  - evidence-1
  - what
- id: set
  source: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  file: contracts/core/PoolRebalanceHelper.sol
  lines:
  - 71
  - 79
  has: signers = allowedSigners;
  says: the constructor writes the three signers; it is the only write to the array in the source
  for:
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  file: contracts/core/PoolRebalanceHelper.sol
  lines:
  - 97
  - 108
  has: starkEx.depositERC20(L2POOL_STARK_KEY, ASSET_TYPE, L2POOL_ACCOUNT_ID, balance);
  says: deposit, open to anyone, moves the whole USDC balance into a fixed StarkEx position without signatures
  for:
  - what
- id: signer0
  call: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x5cdded5ea50ae7973943394de17ab51c365254dd'
  says: first signer
  for:
  - notes
- id: signer0-code
  code: '0x5cdded5ea50ae7973943394de17ab51c365254dd'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: signer1
  call: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  says: second signer
  for:
  - notes
- id: signer1-code
  code: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: signer2
  call: '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x2a2a180373391915738ab1f89a1b258893361964'
  says: third signer
  for:
  - notes
- id: signer2-code
  code: '0x2a2a180373391915738ab1f89a1b258893361964'
  is: empty
  says: the third signer has no code
  for:
  - notes
- id: signer0-nonce
  nonce: '0x5cdded5ea50ae7973943394de17ab51c365254dd'
  is: 585
  says: the first signer has sent 585 transactions
  for:
  - notes
- id: signer1-nonce
  nonce: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  is: 592
  says: the second signer has sent 592 transactions
  for:
  - notes
- id: signer2-nonce
  nonce: '0x2a2a180373391915738ab1f89a1b258893361964'
  is: 620
  says: the third signer has sent 620 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  is: 0
  says: the contract holds no ETH
  for:
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba629e206dfb3c6b1b874e6f44a734eadbe75bef'
  is: 0
  says: the contract holds no USDC
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-ba629e20, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17: withdrawals need two of three signers fixed in the constructor;
    nothing breaks unless two signers move their accounts to real code. deposit() still moves USDC to StarkEx without
    signatures. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawETH/withdrawErc20 need two distinct ECDSA.recover signers from the signers array (lines 138-150, 183-195), written only in the constructor (line 79); no ERC-1271 or other exit"
  claims: "ceedaec31eb4108e12d4fd178984c43ab6f37e1762367d31150d011be22a685a"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the helper's own co-signers lose; withdrawETH and withdrawErc20 (PoolRebalanceHelper.sol:130-161, 174-203) are open to any caller, so a signer sends the transaction, calls the two signers' wallets first so they vouch, and the check at lines 147-149/192-194 passes; ETH leaves by a call with all gas to a chosen address (line 157), USDC also by deposit() (97-108)."
related: []
---

## What happens

This helper pays out ETH and tokens only when two of three signers set at deployment sign with ECDSA; no function replaces them. If two signers move their accounts to real code, ETH and tokens other than USDC stay locked; an EIP-7702 delegation keeps working. It holds no ETH and no USDC.

## Evidence

- [withdrawETH and withdrawErc20](https://etherscan.io/address/0xba629e206dfb3c6b1b874e6f44a734eadbe75bef#code) recover each signature with ECDSA and require a listed signer.
- [The constructor](https://etherscan.io/address/0xba629e206dfb3c6b1b874e6f44a734eadbe75bef#code) is the only place that writes the three signers.

## Reviewer notes

### Mechanism

withdrawETH (lines 130-161) and withdrawErc20 (lines 174-203) hash the order, recover each signature with OpenZeppelin ECDSA.recover (Solidity ecrecover, all gas forwarded), require it to equal the named signer and isAllowedSigner (lines 210-218), which scans the signers array. At least two signatures are required and the first two names must differ. The signers array is written only at line 79, in the constructor; no setter, no proxy. deposit() (lines 97-118) has no signature: anyone can push the whole USDC balance into the fixed StarkEx position, so USDC never needs the signers. At block 26,438,999 the three signers (0x5cdd..54dd, 0x22c8..84fe, 0x2a2a..1964) are accounts without code with nonces 585, 592 and 620.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: withdrawETH and withdrawErc20 have none (lines 146-150, 191-195).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas, so nothing fails with nobody migrating.
- Ruled out: a direct call that moves ETH or non-USDC tokens without signatures: none; only deposit() moves USDC to the StarkEx position.
- Ruled out: a signer already with code: the three signers have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
