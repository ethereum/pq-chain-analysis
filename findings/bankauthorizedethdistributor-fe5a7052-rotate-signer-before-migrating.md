---
id: bankauthorizedethdistributor-fe5a7052-rotate-signer-before-migrating
format: 2
title: ETH payouts stop if the bank wallet's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the bank wallet's account takes real code; the owner can then set another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe5a7052208dd16e4d25ecfef608fb62edb10522'
  name: BankAuthorizedETHDistributor
  code: verified
  code_url: https://etherscan.io/address/0xfe5a7052208dd16e4d25ecfef608fb62edb10522#code
  copies: 3
  family: b14850d2af3b06c48848357a56ece7db
  upgradeable: 'no'
  admin: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a bank wallet key that stays an ordinary account with setBankWallet before the current one moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xfe5a7052208dd16e4d25ecfef608fb62edb10522'
  file: contracts/BankAuthorizedETHDistributor.sol
  line: 146
  has: address signer = ECDSA.recover(digest, bankSig);
  says: the permit's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xfe5a7052208dd16e4d25ecfef608fb62edb10522'
  file: contracts/BankAuthorizedETHDistributor.sol
  line: 147
  has: require(signer == bankWallet, "invalid bank sig");
  says: the recovered signer must be the stored bank wallet
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfe5a7052208dd16e4d25ecfef608fb62edb10522'
  file: contracts/BankAuthorizedETHDistributor.sol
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
- id: owner
  call: '0xfe5a7052208dd16e4d25ecfef608fb62edb10522'
  fn: owner()(address)
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  says: the owner that can replace the bank wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bank
  call: '0xfe5a7052208dd16e4d25ecfef608fb62edb10522'
  fn: bankWallet()(address)
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  says: the bank wallet is the owner's own address
  for:
  - action
  - what
- id: owner-code
  code: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  is: empty
  says: the owner and bank wallet account has no code
  for:
  - justification
- id: owner-nonce
  nonce: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  is: 445
  says: 'the owner and bank wallet account is live: it has sent 445 transactions'
  for:
  - justification
- id: paused
  call: '0xfe5a7052208dd16e4d25ecfef608fb62edb10522'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe5a7052208dd16e4d25ecfef608fb62edb10522'
  is: 0
  says: the contract holds no ETH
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
- who: r-fe5a7052, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BankAuthorizedEthDistributor: ETH payouts need an ECDSA permit from the stored bankWallet, which
    is also the owner; the owner can set a new one with setBankWallet and withdraw without a permit, so nothing
    locks. INFORMATIONAL PQ-17 notice, not LOW. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: startDistributionWithPermit requires ECDSA.recover == bankWallet (lines 146-147); setBankWallet (66-70) is onlyOwner; owner and bankWallet are the same live EOA, 0 ETH held"
  claims: "9d6254934f379080bf5df289c38d2632d908c70fa9cc8b1aa2d8bd1d6145fa0d"
related: []
---

## What happens

The owner pays ETH to listed recipients only with a permit signed by the stored bank wallet, today the owner's own address. If that account takes real code, payouts stop until the owner sets a new bank wallet; a delegation keeps working. It holds no ETH.

## Evidence

- [startDistributionWithPermit](https://etherscan.io/address/0xfe5a7052208dd16e4d25ecfef608fb62edb10522#code) recovers the permit's signer with ECDSA and requires it to be bankWallet.
- [setBankWallet](https://etherscan.io/address/0xfe5a7052208dd16e4d25ecfef608fb62edb10522#code) lets the owner replace the bank wallet at any time.

## Reviewer notes

### Mechanism

startDistributionWithPermit (lines 123-166) is onlyOwner and whenNotPaused. It builds an EIP-712 digest over chain id, this address, recipientsVersion, totalToDistribute and the deadline, recovers the signer with OpenZeppelin ECDSA.recover (line 146) and requires it to equal the stored bankWallet (line 147), then sends each recipient its share. setBankWallet (lines 66-70) is onlyOwner and replaces bankWallet. At the block owner, bankWallet and masterWallet are all 0xc946...015e1f, an account without code that has sent 445 transactions; the contract is not paused, totalToDistribute is 0.01 ETH, two recipients are set, and it holds 0 ETH. If the bank wallet's account takes real code, ECDSA.recover returns nothing under EIP-8151 and every permit fails; the owner (still able to call directly, even from an account with code) can install a new bank wallet key.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a bank wallet with code: the function uses ECDSA.recover only, with no isValidSignature call (lines 146-147).
- Ruled out: a direct path for the same act: no function pays recipients without the bank signature; withdrawRemainder (lines 168-183) lets the owner take the balance without a signature, so nothing is locked, but it is not a payout.
- Ruled out: a closed path: the contract is not paused and the owner is a live account without code, so the signed path is open, though it holds no ETH at the block.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
