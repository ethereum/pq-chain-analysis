---
id: gateway-1c596e09-rotate-signer-before-migrating
format: 2
title: 'Deposits lock in this gateway if its one validator takes real code'
status: confirmed
severity: CRITICAL
justification: 'Depositors can''t make the validator vouch; if it takes real code, nothing pays out and nobody else can change it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52fce231de2e94bbc5f0f7e4e75e916b27939fc3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Have the validator sign a second validator in with addValidator before its own account takes real code.'
evidence_level: source
checks:
- id: owner-only-ownership
  source: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  file: Gateway.sol
  line: 336
  has: "function transferOwnership(address _newOwner) public onlyOwner {"
  says: "the owner's functions change only the ownership; none sends funds"
  for: [justification, notes]
- id: validator-toggle
  source: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  file: Gateway.sol
  line: 498
  has: "function toggleToken(address _token) public onlyValidator {"
  says: "a validator can switch a token on or off without signatures; it moves no funds"
  for: [notes]
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: withdraw-open
  source: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  file: "Gateway.sol"
  line: 573
  has: "function withdrawETH(uint256 amount, bytes sig)"
  says: "a withdrawal carries no guard of its own but the signature check"
  for: [what, justification, notes]
- id: deposit-open
  source: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  file: "Gateway.sol"
  line: 612
  has: "function () external payable {"
  says: "anyone can deposit ETH at any time"
  for: [what, justification, notes]
- id: recover
  source: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  file: Gateway.sol
  line: 492
  has: address signer = ecrecover(hash, v[i], r[i], s[i]);
  says: checkThreshold recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  file: Gateway.sol
  line: 441
  has: function addValidator
  says: addValidator changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: "who-sends"
  source: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  file: "Gateway.sol"
  lines: [554, 582]
  has: "balances[msg.sender].erc20[contractAddress]"
  says: "all three withdrawals pay the sender its own deposit, with the validator's signature"
  for:
  - what
  - justification
  - notes
- id: "deposit"
  source: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  file: "Gateway.sol"
  lines: [584, 590]
  has: "function depositERC20(uint256 amount, address contractAddress) external {"
  says: "anyone may deposit tokens"
  for:
  - what
  - justification
  - notes
- id: "x-one-validator"
  call: "0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74"
  fn: "numValidators()(uint256)"
  is: "1"
  says: "one validator is listed at the block"
  at: 26700000
  for:
  - what
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkThreshold line 492-493 recovers and requires validators[signer]; no 1271 selector; addValidator writes the set and with threshold 3/4 of 1 validator one signature suffices to rotate"
  claims: "9d4ddfe3c4005120fa9764a3b2feca6f7ce4640937204b87137571afe3a64764"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks match one validator, open withdrawals/deposits, fixed signer and no other fund exit."
  claims: "002654e4c87657b441979fa952f1f7e581b3773cedbbf0d19e786ce9634133d5"
related: []
---

## What happens

This gateway gives a user's deposit back only with an ECDSA signature of its one validator, and only validators sign new ones in. If that validator's account takes real code, every deposit stays locked, and depositors can't make it vouch. It holds no ETH today, but anyone can still deposit.

## Evidence

- [checkThreshold](https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addValidator](https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code) changes who may sign.

## Reviewer notes

### Mechanism

checkThreshold (Gateway.sol, line 476) recovers a signer on line 492 and tests it on line 492 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addValidator (Gateway.sol, line 441) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. The depositor sends the withdrawal and brings the signature. The owner can only hand over ownership, and a validator can toggle a token (lines 336 and 498); the source has no other function that sends tokens out. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: others' funds would lock for good, and no update path exists.

### Checks

- Holds at the block: no ETH; no token was ever sent to it.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: withdrawETH, withdrawERC20 and withdrawERC721 have no end date, cap or pause; each needs only the signature and a balance. Anyone can deposit ETH at any time (Gateway.sol line 612).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: #6034: whether withdrawals can still run was read after a reader's objection (batch 4): nothing closes them.
- 2026-12-28: #6034: a check reads what it holds.
