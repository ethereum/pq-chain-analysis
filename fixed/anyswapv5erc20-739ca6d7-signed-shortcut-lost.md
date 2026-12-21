---
id: anyswapv5erc20-739ca6d7-signed-shortcut-lost
format: 2
title: anyDAI permit and transferWithPermit stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x739ca6d71365a08f584c8fc4e1029045fa8abc4b#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
  upgradeable: 'no'
  admin: '0x6b7a87899490ece95443e979ca9485cbe7e71522'
value:
  usd: 3339
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  line: 473
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  line: 492
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the typed-data check uses ecrecover and requires a non-zero signer equal to the target
  lines:
  - 512
  - 513
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also uses ecrecover and requires the target
  lines:
  - 518
  - 519
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  file: AnyswapV5ERC20.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  lines:
  - 431
  - 433
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  file: AnyswapV5ERC20.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  lines:
  - 533
  - 540
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  file: AnyswapV5ERC20.sol
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  lines:
  - 374
  - 376
  for:
  - what
- id: underlying
  call: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  fn: underlying()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the token wraps this address
  for:
  - what
- id: underlying-symbol
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: symbol()(string)
  is: DAI
  says: the wrapped token is DAI
  for:
  - what
- id: symbol
  call: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  fn: symbol()(string)
  is: anyDAI
  says: the token's symbol
  for:
  - what
- id: supply
  call: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  fn: totalSupply()(uint256)
  is: '25100644667101192308716033'
  says: about 25.1 million anyDAI are outstanding at the block
  for:
  - evidence-2
  - what
- id: backing
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  is: '3340847395532248256512'
  says: the token holds 3,340.85 DAI, which holders can withdraw
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x739ca6d71365a08f584c8fc4e1029045fa8abc4b'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV5ERC20.sol:473,492,512,518) while approve/transfer stay direct; no ERC-1271; fits PQ-19."
  claims: "98f863cdd92258f0c7639007a8bf2106f0f5532142ca31edafbb74e12aab27a9"
related: []
---

## What happens

anyDAI wraps DAI; about 25.1 million anyDAI are outstanding and the token holds 3,340.85 DAI. A holder approves or moves tokens with an ECDSA signature, or by calling approve, transfer or withdraw directly. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x739ca6d71365a08f584c8fc4e1029045fa8abc4b#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x739ca6d71365a08f584c8fc4e1029045fa8abc4b#readContract) has about 25.1 million anyDAI outstanding and holds 3,340.85 DAI.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 461-478) and transferWithPermit (480-504) require verifyEIP712 or verifyPersonalSign (506-520): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (431-437), transfer (533-543) and withdraw (374-376) act for msg.sender with no signature. Same code as the filed anySCLP card; this deployment wraps DAI, not SCLP.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: none read; not upgradeable.
- Ruled out: who holds the anyDAI: only event logs show it; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
