---
id: bankauthorizedethdistributor-9dc9ecf4-rotate-signer-before-migrating
format: 2
title: ETH payouts stop if the bank wallet's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant now, but the owner can set a new bank wallet before its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  name: BankAuthorizedETHDistributor
  code: verified
  code_url: https://etherscan.io/address/0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69#code
  copies: 4
  family: 914eda90e4b2c824aaae3233863cbb5a
  upgradeable: 'no'
  admin: '0x65f219f42036324a7bb8f0a470d7dd1401c9caec'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setBankWallet to install a new bank wallet before the current bank wallet's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  line: 146
  has: address signer = ECDSA.recover(digest, bankSig);
  says: the permit's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  line: 147
  has: require(signer == bankWallet, "invalid bank sig");
  says: the recovered signer must equal the stored bank wallet
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  lines:
  - 66
  - 70
  has: function setBankWallet(address wallet) external onlyOwner {
  says: the owner can replace the bank wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  lines:
  - 123
  - 127
  has: function startDistributionWithPermit(uint256 deadline, bytes calldata bankSig)
  says: startDistributionWithPermit is onlyOwner and whenNotPaused
  for:
  - what
- id: pays
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  lines:
  - 156
  - 164
  has: '(bool ok, ) = r.wallet.call{value: amount}("");'
  says: the permit sends each recipient its share of the total
  for:
  - what
- id: guards
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  lines:
  - 128
  - 130
  has: require(masterWallet != address(0), "master not set");
  says: a master wallet, a positive total and recipients are required
  for:
  - justification
  - what
- id: setmaster
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  lines:
  - 60
  - 64
  has: function setMasterWallet(address wallet) external onlyOwner {
  says: the owner can set the master wallet
  for:
  - notes
- id: settotal
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  lines:
  - 72
  - 76
  has: function setDistributionSum(uint256 amount) external onlyOwner {
  says: the owner can set the distribution total
  for:
  - notes
- id: setrecipients
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  lines:
  - 78
  - 93
  has: function setRecipients(address[] calldata wallets, uint16[] calldata bps) external onlyOwner {
  says: the owner can set the recipients
  for:
  - notes
- id: owner
  call: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  fn: owner()(address)
  is: '0x65f219f42036324a7bb8f0a470d7dd1401c9caec'
  says: the owner that can replace the bank wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bank
  call: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  fn: bankWallet()(address)
  is: '0x65f219f42036324a7bb8f0a470d7dd1401c9caec'
  says: the bank wallet is the owner's own address
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x65f219f42036324a7bb8f0a470d7dd1401c9caec'
  is: empty
  says: the owner and bank wallet account has no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x65f219f42036324a7bb8f0a470d7dd1401c9caec'
  is: 2
  says: 'the owner and bank wallet account is live: it has sent 2 transactions'
  for:
  - action
  - justification
- id: paused
  call: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - action
  - justification
- id: master
  call: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  fn: masterWallet()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no master wallet is set at the block
  for:
  - evidence-3
  - justification
  - what
- id: total
  call: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  fn: totalToDistribute()(uint256)
  is: 0
  says: no distribution total is set at the block
  for:
  - evidence-3
  - justification
  - what
- id: recipients
  call: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  fn: recipientsLength()(uint256)
  is: 0
  says: no recipients are set at the block
  for:
  - evidence-3
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: ecrecover-direct
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover directly, not with a fixed gas stipend
  for:
  - notes
- id: withdraw
  source: '0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69'
  file: ETH.SOL
  lines:
  - 168
  - 183
  has: 'address payable to = payable((masterWallet != address(0)) ? masterWallet : owner());'
  says: withdrawRemainder sends the balance to the master wallet or owner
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
- who: r-9dc9ecf4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): BankAuthorizedEthDistributor''s startDistributionWithPermit
    recovers the permit signer with ECDSA and requires signer == bankWallet, which setBankWallet (onlyOwner) replaces;
    the owner and bankWallet are the same code-less live EOA (nonce 2), no ERC-1271 selector is in the code. At
    block 26,438,999 master wallet, total, recipients and ETH are zero, the contract is unpaused and restartable;
    a bankWallet account taking real code stops recovering until replaced, a 7702 delegation keeps working. Refuter
    agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: startDistributionWithPermit recovers ECDSA and requires bankWallet replaceable by onlyOwner; owner/bankWallet code-less live EOA; dormant unset distribution; no ERC-1271."
  claims: "bfde39905bfc5a4800d2494e762ed5a2fdbcf038eddba25d4106cd9a6d9b0d27"
related: []
---

## What happens

The owner pays ETH to recipients on an ECDSA permit from the stored bank wallet, the owner's own account. If that account takes real code, payouts stop until the owner sets a new bank wallet; a delegation still works. At the block no master wallet, total or recipients are set and it holds no ETH.

## Evidence

- [startDistributionWithPermit](https://etherscan.io/address/0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69#code) recovers the permit's signer with ECDSA and requires it to equal the stored bank wallet.
- [setBankWallet](https://etherscan.io/address/0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69#code) lets the owner replace the bank wallet at any time.
- At the block [the contract](https://etherscan.io/address/0x9dc9ecf49107d9997a425f279e3bbfa1cf325f69#code) has no master wallet, distribution total or recipients, and holds no ETH.

## Reviewer notes

### Mechanism

startDistributionWithPermit (ETH.SOL lines 123-166) is onlyOwner and whenNotPaused. It requires a master wallet, a positive total and recipients (lines 128-130), builds an EIP-712 digest over chain id, this address, recipientsVersion, totalToDistribute and deadline, recovers the signer with OpenZeppelin ECDSA.recover (line 146) and requires it to equal the stored bankWallet (line 147). It marks the digest used and sends each recipient its bps share (lines 156-164). setBankWallet (lines 66-70) is onlyOwner and replaces bankWallet. At the block owner and bankWallet are the same account 0x65f219f42036324a7bb8f0a470d7dd1401c9caec, an account with no code and nonce 2; masterWallet, totalToDistribute and recipients are unset, it is not paused and holds 0 ETH. Under EIP-8151, a bank wallet account with real code recovers as nothing, so ECDSA.recover reverts and the permit check fails; the owner can call setBankWallet directly to install another key.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a bank wallet with real code: startDistributionWithPermit calls ECDSA.recover only, and the runtime code has no ERC-1271 selector (lines 146-147).
- Ruled out: a direct path that pays recipients without the bank signature: the only loop over the recipients is in startDistributionWithPermit (lines 156-164); withdrawRemainder sends the balance to the master wallet or owner.
- Ruled out: a fixed gas amount: the recovery calls ecrecover directly through OpenZeppelin ECDSA.recover, which forwards all gas.
- Ruled out: a closed path: the contract is not paused and the owner is a live account without code, so the owner can set the missing distribution fields and a new bank wallet; the path is dormant, not closed.
- Ruled out: a signature checked later on chain: the permit is checked in the same call that pays the recipients, so this is not a rechecked-later case.
- Ruled out: another address's state: this card uses this address's own owner, bank wallet, balances and configuration; the other 3 addresses that run this code are separate deployments.
- Ruled out: an implementation behind proxies: the address is not a proxy, and its constructor sets its own bank wallet; no proxy points at it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
