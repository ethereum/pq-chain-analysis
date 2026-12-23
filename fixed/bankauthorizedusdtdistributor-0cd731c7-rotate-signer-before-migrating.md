---
id: bankauthorizedusdtdistributor-0cd731c7-rotate-signer-before-migrating
format: 2
title: USDT distributor's bank key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the bank wallet's account moves to real code; the owner can install a new bank wallet
  with setBankWallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  name: BankAuthorizedUSDTDistributor
  code: verified
  code_url: https://etherscan.io/address/0x0cd731c79368deb05408f230d0ff0fa5124a94c9#code
  copies: 2
  family: 9f25bddf62bde7151f60888049a71006
  upgradeable: 'no'
  admin: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new bank wallet with setBankWallet before the current bank wallet's account moves to real code.
evidence_level: source
checks:
- id: onlyowner
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 102
  has: function startDistributionWithPermit(uint256 deadline, bytes calldata bankSig) external onlyOwner {
  says: only the owner can start a distribution
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 122
  has: address signer = ECDSA.recover(digest, bankSig);
  says: the permit's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 123
  has: require(signer == bankWallet, "invalid bank sig");
  says: the recovered signer must be the stored bank wallet
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  lines:
  - 126
  - 134
  has: token.safeTransfer(r.wallet, amount);
  says: after the check the contract pays each recipient its share of the total
  for:
  - what
- id: setter
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  lines:
  - 68
  - 71
  has: bankWallet = wallet; emit BankWalletSet(wallet);
  says: setBankWallet, owner only, replaces the bank wallet
  for:
  - action
  - evidence-2
  - justification
- id: zero
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: zerorevert
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: owner
  call: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  fn: owner()(address)
  is: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  says: the owner that starts distributions and replaces the bank wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  is: 323
  says: the owner has sent 323 transactions
  for:
  - what
- id: bank
  call: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  fn: bankWallet()(address)
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  says: the stored bank wallet
  for:
  - what
- id: bankeoa
  code: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  is: empty
  says: the bank wallet is an account without code
  for:
  - what
- id: master
  call: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  fn: masterWallet()(address)
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  says: the master wallet is the same account as the bank wallet
  for:
  - notes
- id: token
  call: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the distributed token is USDT
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  is: '0'
  says: the contract holds no USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: total
  call: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  fn: totalToDistribute()(uint256)
  is: '100000000000000'
  says: a distribution needs 100,000,000 USDT
  for:
  - what
- id: recips
  call: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  fn: recipientsLength()(uint256)
  is: '7'
  says: seven recipients are set
  for:
  - notes
- id: balreq
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  line: 127
  has: require(bal >= totalToDistribute, "insufficient balance");
  says: a distribution reverts unless the balance covers the total
  for:
  - what
- id: withdraw
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  lines:
  - 138
  - 143
  has: token.safeTransfer(masterWallet, bal);
  says: withdrawRemainder sends the whole balance to the master wallet
  for:
  - notes
- id: setsum
  source: '0x0cd731c79368deb05408f230d0ff0fa5124a94c9'
  file: contracts/BankAuthorizedUSDTDistributor.sol
  lines:
  - 73
  - 76
  has: totalToDistribute = amount; emit DistributionSumSet(amount);
  says: setDistributionSum, owner only, changes the total to distribute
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
- who: r-0cd731c7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BankAuthorizedUSDTDistributor 0x0cd731c7: startDistributionWithPermit (onlyOwner) recovers an
    EIP-712 permit with OpenZeppelin 5.1 ECDSA.recover and requires bankWallet as signer (lines 122-123). A zero
    recovery reverts, so a bank wallet that takes real code blocks payouts. An EIP-7702 delegation still works.
    No ERC-1271 path. The owner 0xab80...4284 (EIP-7702-delegated, nonce 323) can replace bankWallet with setBankWallet
    (lines 68-71). bankWallet = masterWallet = 0xc946...5e1f, which has no code. Dormant at block 26,438,999: the
    contract holds 0 USDT and 0 ETH, and a distribution needs the full totalToDistribute of 100,000,000 USDT (line
    127), so the signed payout can''t run until it is funded or the owner lowers the total (setDistributionSum,
    lines 73-76). The live owner can restart it with a fresh bank permit. Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating
    migration notice. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned reads confirm bank-only ECDSA permits, owner-controlled signer rotation and a dormant, fundable distribution path; no duplicate is listed."
  claims: "57d3c4b2130ef6b5868d56dc1b7f552214a0e7610ab9eeb250e72fbd10bf45b8"
related: []
---

## What happens

This distributor pays USDT on an owner call with a permit the stored bank wallet signs with ECDSA. If that wallet takes real code, permits fail; an EIP-7702 delegation still works. It is dormant: it holds 0 USDT, a payout needs all 100,000,000 USDT, and the live owner can restart it once funded.

## Evidence

- [startDistributionWithPermit](https://etherscan.io/address/0x0cd731c79368deb05408f230d0ff0fa5124a94c9#code) recovers the bank's EIP-712 permit with ECDSA and requires the stored bankWallet as signer.
- The [owner](https://etherscan.io/address/0xab80712ebf19c2f906866c0b984df4c3b6e74284), an account with an EIP-7702 delegation, can replace the bank wallet with setBankWallet.

## Reviewer notes

### Mechanism

startDistributionWithPermit (onlyOwner, line 102) requires a master wallet, a non-zero total and a recipient list (lines 103-106), builds an EIP-712 digest over the chain id, this address, recipientsVersion, totalToDistribute and the deadline, marks it used, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal bankWallet (lines 109-123). It then requires a USDT balance of at least totalToDistribute (line 127) and sends each recipient its share in basis points (lines 126-134). OpenZeppelin 5.1 ECDSA reverts ECDSAInvalidSignature when ecrecover returns zero (lines 148-151, 172-173), so a bank wallet whose account has real code can no longer approve a distribution. setBankWallet (onlyOwner, lines 68-71) replaces bankWallet. At block 26,438,999 the owner is 0xab80...4284, an account with an EIP-7702 delegation and nonce 323; bankWallet and masterWallet are both 0xc946...5e1f, an account without code; totalToDistribute is 100,000,000 USDT with seven recipients. The contract holds no USDT and no ETH, so it is dormant: a distribution reverts on its balance check (line 127) until it holds the full 100,000,000 USDT or the owner lowers the total with setDistributionSum (lines 73-76). The owner can restart it by calling startDistributionWithPermit with a fresh bank permit once it is funded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a bank wallet with code: the permit is recovered with ECDSA only (lines 121-123).
- Ruled out: the same act without the permit: the recipients are paid only at line 133 inside startDistributionWithPermit; withdrawRemainder sends the whole USDT balance to the master wallet instead (lines 138-143), a different act.
- Ruled out: the owner as a signer: the owner acts by direct calls guarded by onlyOwner, not by a signature, so its EIP-7702 delegation changes nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
