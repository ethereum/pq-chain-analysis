---
id: withdrawal-bb2f90a2-fixed-signer
format: 2
title: Share holders can't redeem if the fixed compliance signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Holders need the fixed signer's signature to redeem; they can't make it vouch, and no function replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9"
  name: "Withdrawal"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a withdrawal contract with a new signer before the compliance signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 221
  has: address recoveredSigner = ECDSA.recover(ethSignedHash, _signature);
  says: _verifyAML recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 223
  has: if (recoveredSigner == address(0)) revert InvalidAmlSignature();
  says: the recovered address must be a signer fixed at initialization
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 105
  has: amlSigner = _amlSignerAddress;
  says: the signer is written here, once, at initialization
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  lines:
  - 252
  - 253
  has: msg.sender,
  says: the signed message names the caller, so the holder sends the request
  for:
  - what
  - justification
  - notes
- id: takes-shares
  source: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  file: contracts/Withdrawal.sol
  line: 168
  has: shareToken.safeTransferFrom(msg.sender, address(this), _amount);
  says: a passing request moves the caller's shares into the contract
  for:
  - what
  - evidence-1
- id: signer
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  fn: amlSigner()(address)
  is: '0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc'
  says: the signer fixed at initialization is 0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: share
  call: '0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9'
  fn: shareToken()(address)
  is: '0x5965f8e28ec14b58e49569f382a50f4f0b238327'
  says: the share token at the block
  for:
  - what
- id: share-symbol
  call: '0x5965f8e28ec14b58e49569f382a50f4f0b238327'
  fn: symbol()(string)
  is: nvYLDS
  says: the share token is nvYLDS
  for:
  - what
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- withdrawal-16d582e0-fixed-signer
---

## What happens

Holders hand in nvYLDS shares here to redeem them, and each request needs a signature of an anti-money-laundering signer set once. If that signer's account takes real code, every request fails. Holders keep their shares but can't redeem them here, and they can't make the signer vouch.

## Evidence

- [withdraw](https://etherscan.io/address/0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9#code) recovers the signature with ECDSA, requires the fixed signer, then takes the holder's shares.
- The signer is written [once, at initialization](https://etherscan.io/address/0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9#code); no function writes it afterwards, and the code never asks that account.
- The signer at the block is [0x03f8...d2dc](https://etherscan.io/address/0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc), an account without code.

## Reviewer notes

### Mechanism

A direct deployment of the verified Withdrawal code that the card withdrawal-16d582e0-fixed-signer runs behind its proxy (0x35010da2e0b6e32241f0a922095b126ff1061b83). withdraw and withdrawWithPermit hash msg.sender, the amount and a deadline, and _verifyAML recovers the signer with ECDSA (line 221) and requires amlSigner (224), written only in initialize (105, once). _doWithdraw then moves the holder's nvYLDS shares (0x5965f8e28ec14b58e49569f382a50f4f0b238327) into the contract. At the block amlSigner is 0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc, without code. The holder sends the call and the contract never calls the signer, so its code cannot run first and vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 9,547 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0xbb2f90a20abc107161c0c66e2f7015bdb1d2c2f9: verified, name Withdrawal
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of withdrawal-16d582e0-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
