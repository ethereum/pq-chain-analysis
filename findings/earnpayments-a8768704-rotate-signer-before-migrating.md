---
id: earnpayments-a8768704-rotate-signer-before-migrating
format: 2
title: EarnPayments stops taking payments once its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer moves its account to real code; the staking manager owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  name: EarnPayments
  code: verified
  code_url: https://etherscan.io/address/0xa87687041fba07023a596b7fd2034d286e5fbab1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner on the staking manager to replace the signer before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  file: contracts/v2/EarnPayments.sol
  lines:
  - 47
  - 50
  has: ECDSA.recover(typedHash, signature) == earnStakingManager.signer(),
  says: pay recovers the payment signature with ECDSA and requires it to equal the staking manager's signer
  for:
  - evidence-1
  - justification
  - what
- id: payment
  source: '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  file: contracts/v2/EarnPayments.sol
  lines:
  - 53
  - 64
  has: IERC20(paymentToken).transferFrom( msg.sender, earnStakingManager.treasury(), amount )
  says: pay sends the caller's ETH or ERC-20 payment to the staking manager's treasury
  for:
  - what
- id: signer
  call: '0x2a1d63c71db48061d2270b7c7c6d844115574644'
  fn: signer()(address)
  is: '0x87a7D331520B96886384d09e1B33826aFec70C1c'
  says: the staking manager's signer at the block is 0x87a7D331520B96886384d09e1B33826aFec70C1c
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x87a7d331520b96886384d09e1b33826afec70c1c'
  is: empty
  says: the signer account has no code at the block, so its signatures recover today
  for:
  - evidence-3
  - justification
  - what
- id: set-signer
  source: '0x2a1d63c71db48061d2270b7c7c6d844115574644'
  file: contracts/v2/EarnStakingManager.sol
  lines:
  - 244
  - 249
  has: function setSigner( address newSigner ) external noAddressZero(newSigner) onlyOwner { _signer = newSigner;
  says: setSigner, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2a1d63c71db48061d2270b7c7c6d844115574644'
  fn: owner()(address)
  is: '0x713fC95077980F4F6Be287E49d89Be636a5C6a3F'
  says: the staking manager's owner, who can call setSigner, is 0x713fC95077980F4F6Be287E49d89Be636a5C6a3F
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x713fc95077980f4f6be287e49d89be636a5c6a3f'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x713fc95077980f4f6be287e49d89be636a5c6a3f'
  min: 1
  says: the owner has sent transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
- id: enabled
  call: '0x2a1d63c71db48061d2270b7c7c6d844115574644'
  fn: paymentContractStatus(address)(bool)
  args:
  - '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  is: true
  says: the staking manager still registers this contract as a payment contract
  for:
  - evidence-3
  - what
- id: oz-ecrecover
  source: '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover obtains the signer from the ecrecover precompile
  for:
  - what
- id: oz-zero
  source: '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - what
- id: oz-revert
  source: '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes ECDSA.recover revert
  for:
  - what
- id: no-1271
  bytecode: '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa87687041fba07023a596b7fd2034d286e5fbab1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a8768704, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EarnPayments takes payments only when ECDSA.recover of the payment signature equals earnStakingManager.signer(),
    a stored signer; under EIP-8151 pay reverts once that signer''s account takes real code (an EIP-7702 delegation
    keeps working). Migration notice, PQ-17, INFORMATIONAL: the signer account has no code, the staking manager
    owner (live EOA, nonce 4) can replace the signer with setSigner before migrating, and the staking manager still
    enables this payment contract so the path is open. Root issue corrected from signed-shortcut-lost to rotate-signer-before-migrating.
    Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EarnPayments requires ECDSA.recover to equal the staking manager's stored signer, replaceable by its owner via setSigner; the signed path is open and stated so."
  claims: "8c438951327dd07ec663e497c9505d688190653422c7ab33ff0065c458228755"
related: []
---

## What happens

EarnPayments takes payments from callers presenting a signature by the staking manager's signer. If that signer's account takes real code, ECDSA recovery returns no address and pay reverts; an EIP-7702 delegation still works. The signer has no code; the staking manager still enables the contract.

## Evidence

- [pay](https://etherscan.io/address/0xa87687041fba07023a596b7fd2034d286e5fbab1#code) recovers the payment signature with ECDSA and requires it to equal the staking manager's signer.
- [setSigner](https://etherscan.io/address/0x2a1D63c71dB48061d2270b7c7C6D844115574644#code) on the staking manager lets its owner, a live account, replace the signer.
- The [signer account](https://etherscan.io/address/0x87a7D331520B96886384d09e1B33826aFec70C1c) has no code, and the [staking manager](https://etherscan.io/address/0x2a1D63c71dB48061d2270b7c7C6D844115574644#code) still enables this payment contract.

## Reviewer notes

### Mechanism

pay (EarnPayments.sol lines 18-73) checks deadline, unused nonce, payment type and amount, hashes the EIP-712 Payment fields, and requires ECDSA.recover(typedHash, signature) == earnStakingManager.signer() (lines 47-50). It marks the nonce used, sends the caller's ETH or ERC-20 payment to earnStakingManager.treasury() (lines 53-64), and calls earnStakingManager.pay(msg.sender, ...). The signer is read live from EarnStakingManager at 0x2a1D63c71dB48061d2270b7c7C6D844115574644 (signer() at lines 107-109, stored in _signer), and setSigner (lines 244-249) is onlyOwner. At the block the signer is 0x87a7D331520B96886384d09e1B33826aFec70C1c (no code) and the owner is 0x713fC95077980F4F6Be287E49d89Be636a5C6a3F (no code, nonce 4). ECDSA.recover calls ecrecover (ECDSA.sol line 152); under EIP-8151 an account with real code returns no address, which ECDSA treats as an invalid signature and reverts (lines 153-155 and 26-27), so pay fails until setSigner installs a new signer. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed gas on the recovery: ECDSA.recover calls the ecrecover precompile with the gas the call supplies, so nothing fails on activation day.
- Ruled out: No ERC-1271 path: pay compares ECDSA.recover's result directly (EarnPayments.sol lines 47-50), and the bytecode holds no isValidSignature selector, final or legacy.
- Ruled out: No signature is rechecked later: pay checks the signature in the same call that transfers the payment (lines 18-73); the contract's other selectors are the earnStakingManager() and isNonceUsed(uint256) getters.
- Ruled out: The signed path is live, not closed: the signer is set and its account has no code, and the staking manager still registers this contract as a payment contract (paymentContractStatus true). The row's activity count is 0 in the 90 days to the block and the contract holds no ETH.
- Ruled out: No replay is listed in the dossier and no rated issue sits beside this notice: no fixed gas, and no transaction failing on its sender's gas limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
