---
id: currencyconvertor-8e8bd01b-trusted-forwarder-ecdsa-only
format: 2
title: A forged relayed deposit can send a user's approved tokens to another account
status: confirmed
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
  whose: users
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
- id: not-paused
  call: '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  fn: paused()(bool)
  is: false
  says: deposits are not paused at the block
  for:
  - what
  - justification
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40'
  is: 458949689380434694
  says: the converter holds WETH at the block
  for:
  - whose
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The forwarder recovers the ECDSA signer and appends it; the converter pulls the sender's allowance, deposits are live, and the owner can pause."
  claims: "b2900bebd727595256db83734dd9f947546dbb6ba0032e34f654c46a8c1491d8"
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The forwarder recovers the ECDSA signer and appends it; the converter pulls the sender's allowance, deposits are live, and the owner can pause."
  claims: "9d6aa8487e0e1d967f74bac729579bd4a092eb9fc692e3d0aa218d8b8e55c874"
related:
- biconomyforwarder-84a0856b-signed-shortcut-lost
---

## What happens

This converter pulls a user's approved tokens from the sender its forwarder appends, swaps them and deposits the result to a Starkware account the request names. Deposits are live at the block. The forwarder accepts ECDSA only, so a forged key can send a user's approved tokens elsewhere.

## Evidence

- [The forwarder](https://etherscan.io/address/0x84a0856b038eaad1cc7e297cf34a7e72685a8693#code) accepts a request only when the ECDSA signer is the named user, and has no ERC-1271 path.
- [depositERC20](https://etherscan.io/address/0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40#code) pulls the sender's tokens and deposits to the starkKey given in the call; deposits stop when paused.

## Reviewer notes

### Mechanism

A relayer calls the Biconomy forwarder, which requires the ECDSA signer to equal req.from (BiconomyForwarder.sol line 241), appends req.from (line 132) and calls the converter. depositERC20 takes sender = _msgSender() (line 172), pulls tokenFrom from that sender with safeTransferFrom (line 180), swaps through the exchange proxy and deposits the USDC to the starkKey and positionId given in the call (lines 191-192). deposit and depositEth do the same with USDC and ETH. The forwarder is set in the constructor and has no setter. The owner can pause all three (lines 88-100, whenNotPaused).

What a forged request can move is the allowance its user granted this converter, not the tokens the converter holds: deposit and depositERC20 pull from the sender, and a relayed call carries no ETH, so depositEth cannot be used against a user's balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- eth_getCode at block 26,438,999: 5,594 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x54af6a1dbacfa9dddd72a7dd1b4f38d81ae099c2
- paused() at block 26,438,999: false, so the deposit path is live
- Sourcify/Blockscout/Routescan for 0x8e8bd01b5a9eb272cc3892a2e40e64a716aa2a40: verified, name CurrencyConvertor
- value at block 26,438,999: 0.00 ETH + 2 priced tokens = $828; the WETH is what is left of users' ETH deposits, and the converter has no function that sweeps it, so `whose` is users
- Read: isTrustedForwarder(Biconomy forwarder) true at the block, the forwarder's source and code, the deposit functions. The amount users have approved was not read and no claim rests on it.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: read again for confirmation; deposits stated live from paused(), `whose` set to users and backed by the WETH balance.
