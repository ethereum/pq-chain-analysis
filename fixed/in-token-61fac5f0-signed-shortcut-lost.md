---
id: in-token-61fac5f0-signed-shortcut-lost
format: 2
title: INFINIT (IN) holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  name: IN_Token
  code: verified
  code_url: https://etherscan.io/address/0x3fe162dd973df944c43c8b7642e4e433dfe83dbe#code
  proxy_of: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6fa56f0c01ed6898b9447ff0351e0b70c8756717'
value:
  usd: 10
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell IN holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: impl
  storage: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003fe162dd973df944c43c8b7642e4e433dfe83dbe'
  says: the proxy runs implementation 0x3fe162dd973df944c43c8b7642e4e433dfe83dbe
  for:
  - evidence-1
  - what
- id: name
  call: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  fn: name()(string)
  is: INFINIT
  says: the token's name is INFINIT
  for:
  - what
- id: symbol
  call: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  fn: symbol()(string)
  is: IN
  says: the token's symbol is IN
  for:
  - what
- id: decimals
  call: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: supply
  call: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  fn: totalSupply()(uint256)
  is: '855332855779284000000000000'
  says: 855,332,855.78 IN are in supply
  for:
  - what
  - whose
- id: hold-58ed
  call: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  fn: balanceOf(address)(uint256)
  args:
  - '0x58edf78281334335effa23101bbe3371b6a36a51'
  is: '6840805276202080213328790'
  says: 0x58edf782 holds 6,840,805.28 IN
  for:
  - whose
- id: code-58ed
  code: '0x58edf78281334335effa23101bbe3371b6a36a51'
  is: empty
  says: 'that holder has no code: a key holder'
  for:
  - whose
- id: recent-transfers
  logs: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 14
  says: 14 IN Transfers were logged in blocks 26,437,000 to 26,438,999
  for:
  - whose
- id: owner
  call: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  fn: owner()(address)
  is: '0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d'
  says: the token's owner is 0x9ebafd1b
  for:
  - notes
- id: admin-owner
  call: '0x6fa56f0c01ed6898b9447ff0351e0b70c8756717'
  fn: owner()(address)
  is: '0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d'
  says: the proxy admin is owned by the same 0x9ebafd1b
  for:
  - notes
- id: impl-supply
  call: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation address itself has no token supply
  for:
  - notes
- id: inherits
  source: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  file: contracts/IN_Token.sol
  line: 7
  has: contract IN_Token is ERC20PermitUpgradeable, OFTUpgradeable {
  says: the token inherits OpenZeppelin's ERC-2612 permit and LayerZero's OFT
  for:
  - what
- id: permit
  source: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 69
  has: if (signer != owner) {
  says: permit recovers the signer, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: send
  source: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  file: '@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTCoreUpgradeable.sol'
  lines:
  - 220
  - 221
  has: msg.sender,
  says: OFT send debits the caller's own balance with no signature
  for:
  - evidence-2
- id: approve-call
  call: '0x61fac5f038515572d6f42d4bcb6b581642753d50'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a plain address can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the implementation's code
  for:
  - what
- id: no-1271
  bytecode: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x3fe162dd973df944c43c8b7642e4e433dfe83dbe'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-61fac5f0, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy row added in this review (INFINIT IN OFT proxy, implementation 0x3fe162dd removed): permit
    ECDSA only beside approve and send; 855M IN, 14 transfers in the last 2,000 blocks. INFORMATIONAL PQ-19, liveness,
    whose users. Refuter agreed.'
related: []
---

## What happens

The INFINIT (IN) token, with 855.3M IN in supply, lets holders grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x3fe162dd973df944c43c8b7642e4e433dfe83dbe#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x3fe162dd973df944c43c8b7642e4e433dfe83dbe#code) sets the caller's own allowance with no signature; sending IN to another chain is a direct call too.

## Reviewer notes

### Mechanism

The EIP-1967 transparent proxy runs implementation 0x3fe162dd973df944c43c8b7642e4e433dfe83dbe (IN_Token: OpenZeppelin ERC20PermitUpgradeable plus LayerZero OFTUpgradeable). permit (ERC20PermitUpgradeable.sol lines 47-70) checks the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover (plain ecrecover, ECDSA.sol line 148, no fixed gas amount) and reverts with ERC2612InvalidSigner unless it equals owner (lines 64-67), then sets the allowance (line 69). approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance with no signature. OFT send debits msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. The implementation holds no isValidSignature selector. The proxy admin 0x6fa56f0c is owned by 0x9ebafd1b, which is also the token's owner (mint and burn are owner-only, with no signature).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused address: 855,332,855.78 IN are in supply, a key holder 0x58edf782 holds 6,840,805 IN, and 14 Transfers were logged in blocks 26,437,000 to 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount.
- Ruled out: another signed path: permit is the only recovery in the token; mint and burn are owner-only with no signature, and LayerZero receives are checked by the endpoint, not by a signature here.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and OFT send as direct calls.
- Ruled out: the implementation 0x3fe162dd as its own row: its totalSupply is 0 and its constructor disables initializers, so it is used only behind this proxy (removed in this review).
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
