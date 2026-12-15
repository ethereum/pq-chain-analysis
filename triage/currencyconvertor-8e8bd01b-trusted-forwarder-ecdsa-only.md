---
id: currencyconvertor-8e8bd01b-trusted-forwarder-ecdsa-only
format: 2
title: A forged relayed deposit can send a user's approved tokens to another account
status: candidate
severity: LOW
justification: Only users' allowances are exposed, and the owner can pause deposits, which stops the forged path.
category: quantum-exposure
pattern: PQ-1
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  name: CurrencyConvertor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x54af6a1dbacfa9dddd72a7dd1b4f38d81ae099c2'
value:
  usd: 828
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Pause deposits, or redeploy trusting a forwarder that accepts post-quantum account signatures.
evidence_level: source
primitive: ecrecover
checks:
- id: fwd-recover
  source: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  file: BiconomyForwarder.sol
  line: 241
  has: digest.recover(sig) == req.from
  says: the forwarder accepts a request only if the ECDSA signer is the named user
  for:
  - what
  - evidence-1
  - justification
- id: fwd-append
  source: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  file: BiconomyForwarder.sol
  line: 132
  has: abi.encodePacked(req.data, req.from)
  says: the forwarder appends the named user to the call it makes
  for:
  - what
  - notes
- id: fwd-no1271
  bytecode: '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  has: 1626ba7e
  absent: true
  says: the forwarder code has no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
- id: trusts
  call: '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x84a0856b038eaad1cc7e297cf34a7e72685a8693'
  is: true
  says: this contract trusts the forwarder at the block
  for:
  - what
  - evidence-2
  - justification
- id: sender
  source: '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  file: contracts/proxies/CurrencyConvertor.sol
  line: 172
  has: address sender = _msgSender();
  says: the deposit takes the sender from the forwarder context
  for:
  - what
  - evidence-2
- id: pull
  source: '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  file: contracts/proxies/CurrencyConvertor.sol
  line: 180
  has: tokenFrom.safeTransferFrom(
  says: the deposit pulls the sender's approved tokens
  for:
  - what
  - evidence-2
- id: starkkey
  source: '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  file: contracts/proxies/CurrencyConvertor.sol
  lines:
  - 191
  - 192
  has: starkKey,
  says: the deposit goes to the starkKey the call names
  for:
  - what
  - evidence-2
- id: paused-gate
  source: '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  file: contracts/proxies/CurrencyConvertor.sol
  line: 169
  has: whenNotPaused
  says: deposits stop while the contract is paused
  for:
  - evidence-2
  - justification
  - action
- id: pause-owner
  source: '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  file: contracts/proxies/CurrencyConvertor.sol
  lines:
  - 88
  - 90
  has: onlyOwner
  says: only the owner can pause
  for:
  - justification
  - action
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- biconomyforwarder-84a0856b-signed-shortcut-lost
---

## What happens

This converter pulls a user's approved tokens from the sender its trusted forwarder appends, swaps them and deposits the result to a Starkware account the request names. The forwarder accepts ECDSA only, so whoever forges a user's key can send that user's approved tokens to an account they choose.

## Evidence

- [The forwarder](https://etherscan.io/address/0x84a0856b038eaad1cc7e297cf34a7e72685a8693#code) accepts a request only when the ECDSA signer is the named user, and has no ERC-1271 path.
- [depositERC20](https://etherscan.io/address/0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40#code) pulls the sender's tokens and deposits to the starkKey given in the call; deposits stop when paused.

## Reviewer notes

### Mechanism

A relayer calls the Biconomy forwarder, which requires the ECDSA signer to equal req.from (BiconomyForwarder.sol line 241), appends req.from (line 132) and calls the converter. depositERC20 takes sender = _msgSender() (line 172), pulls tokenFrom from that sender with safeTransferFrom (line 180), swaps through the exchange proxy and deposits the USDC to the starkKey and positionId given in the call (lines 191-192). deposit and depositEth do the same with ETH or USDC. The forwarder is set in the constructor and has no setter. The owner can pause all three (lines 88-100, whenNotPaused).

### Checks

- eth_getCode at block 26,438,999: 5,594 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x54af6a1dbacfa9dddd72a7dd1b4f38d81ae099c2
- Sourcify/Blockscout/Routescan for 0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40: verified, name CurrencyConvertor
- value at block 26,438,999: 0.00 ETH + 2 priced tokens = $828
- Read: isTrustedForwarder(Biconomy forwarder) true at the block, the forwarder's source and code. What a forged request moves is users' allowances to this contract, which were not read.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.

### Questions

- Whether deposits are paused at the block, and how much users have approved to this contract, were not read.
- Whose are the tokens the contract itself holds (scaffold value) is not established.
