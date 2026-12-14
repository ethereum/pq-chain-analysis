---
id: bankauthorizedusdtdistributor-4a5c264a-rotate-signer-before-migrating
format: 2
title: Bank-approved payouts stop if the bank key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the bank's account moves to real code, and the owner can replace the bank key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  name: BankAuthorizedUSDTDistributor
  code: verified
  code_url: https://etherscan.io/address/0x4a5c264ae52de8da8810ddad042cc37d0516e2d6#code
  copies: 4
  family: e53b1e6f37b03ae8472ed10682b06101
  upgradeable: 'no'
  admin: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the bank key with setBankWallet before the bank's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  lines:
  - 145
  - 146
  has: address signer = ECDSA.recover(digest, bankSig);
  says: the bank signature is recovered with ECDSA and must equal bankWallet
  for:
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 126
  has: function startDistributionWithPermit(uint256 deadline, bytes calldata bankSig) external onlyOwner
  says: only the owner starts a payout
  for:
  - what
- id: withdraw
  source: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  lines:
  - 164
  - 168
  has: token.safeTransfer(masterWallet, bal);
  says: withdrawRemainder lets the owner send the whole token balance to masterWallet without a bank signature
  for:
  - what
- id: setbank
  source: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  lines:
  - 92
  - 94
  has: function setBankWallet(address wallet) external onlyOwner
  says: the owner can replace the bank key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: immut
  source: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 56
  has: IERC20 public immutable token;
  says: the token is fixed at deployment
  for:
  - evidence-3
- id: owner
  call: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  fn: owner()(address)
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  min: 445
  says: the owner has sent transactions
  for:
  - notes
- id: bank
  call: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  fn: bankWallet()(address)
  is: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  says: the stored bank key
  for:
  - notes
- id: bankcode
  code: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  is: delegation
  says: the bank account holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: master
  call: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  fn: masterWallet()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no payout wallet is set
  for:
  - what
- id: total
  call: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  fn: totalToDistribute()(uint256)
  is: 0
  says: no payout sum is set
  for:
  - what
- id: rlen
  call: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  fn: recipientsLength()(uint256)
  is: 0
  says: no recipients are set
  for:
  - what
- id: token
  call: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  fn: token()(address)
  is: '0x48b2221bae50c1f4d7fae6e8c7a1a6b7e63809b1'
  says: the token the contract pays out
  for:
  - evidence-3
  - what
- id: tokencode
  code: '0x48b2221bae50c1f4d7fae6e8c7a1a6b7e63809b1'
  is: empty
  says: the token address has no code
  for:
  - evidence-3
  - what
- id: revert
  call: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  data: '0x8b9b1cbd'
  from: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  override:
    '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000c94695817bc7b36d150a1288c6eb35360d015e1f'
  reverts: true
  says: with a payout wallet set, withdrawRemainder still reverts at the call to the token
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: setmaster
  source: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 87
  has: function setMasterWallet(address wallet) external onlyOwner
  says: only the owner sets the payout wallet
  for:
  - what
- id: setsum
  source: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 97
  has: function setDistributionSum(uint256 amount) external onlyOwner
  says: only the owner sets the payout sum
  for:
  - what
- id: setrecip
  source: '0x4a5c264ae52de8da8810ddad042cc37d0516e2d6'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 102
  has: function setRecipients(address[] calldata wallets, uint16[] calldata bps) external onlyOwner
  says: only the owner sets the recipients
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4a5c264a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: dormancy must name its reopening conditions: say the owner alone can set the payout wallet,
    sum and recipients, and payouts and withdrawals revert at the token call while the fixed token address has no
    code, so the path runs only if code is ever placed there. (the card was edited after this answer)'
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter objected (what-2 did not say what restarts the dormant path); fixed: only the owner sets
    the unset payout fields, and payouts revert while the token address has no code. Rest agreed.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 126-146 (onlyOwner, ECDSA.recover == bankWallet), setBankWallet 92-95, and node reads (master 0, sum 0, no recipients, token without code) settle every claim incl. dormant."
  claims: "cc5bc57cf3d065544f57df078be99ea3103e2f7fc3b562349d7dd260293d9496"
related: []
---

## What happens

The owner pays a token to recipients only with the bank key's ECDSA signature, and can withdraw all to its payout wallet unsigned. Dormant: payout wallet, sum and recipients are unset (only the owner sets them); payouts revert while the token address has no code. The owner can replace the bank key.

## Evidence

- [startDistributionWithPermit](https://etherscan.io/address/0x4a5c264ae52de8da8810ddad042cc37d0516e2d6#code) recovers the bank signature with ECDSA and requires it to equal bankWallet.
- [setBankWallet](https://etherscan.io/address/0x4a5c264ae52de8da8810ddad042cc37d0516e2d6#code) lets the owner, an account without code, replace the bank key.
- The [token address](https://etherscan.io/address/0x48b2221bae50c1f4d7fae6e8c7a1a6b7e63809b1) the contract fixes at deployment has no code.

## Reviewer notes

### Mechanism

startDistributionWithPermit (lines 126-162) is onlyOwner. It requires masterWallet, totalToDistribute and a recipient list to be set and the deadline not passed, builds an EIP-712 digest, recovers it with OpenZeppelin ECDSA.recover (line 145) and requires the result to equal bankWallet (line 146). It then reads token.balanceOf(this) and transfers shares to the recipients. setBankWallet (lines 92-95, onlyOwner) replaces the bank key. withdrawRemainder (lines 164-170, onlyOwner) sends the whole token balance to masterWallet with no bank signature. At the block masterWallet is zero, totalToDistribute is 0 and the list is empty, so both paths revert with 'master not set'. The token is immutable (line 56) and its address has no code; with masterWallet overridden to the owner, withdrawRemainder reverts with empty data (not the require reasons) at the call to the token. The bank wallet 0xab80712e... holds an EIP-7702 delegation at the block, which still recovers under EIP-8151. The owner 0xc9469581... is an account without code that has sent 445 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a bank key with code: the function has none (lines 145-146).
- Ruled out: closed for good: masterWallet, the sum and the recipients have owner setters, and code could appear at the token address if someone controls it (a key that delegates, or a deployment); not shown impossible, so the card says dormant.
- Ruled out: a fault for anyone: every function that moves anything is onlyOwner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
