---
id: genericusd-ece811d3-signed-shortcut-lost
format: 2
title: GUSD permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xece811d35f79c4868a2b911e55d9aa0821399edf'
  name: GenericUSD
  code: verified
  code_url: https://etherscan.io/address/0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0#code
  proxy_of: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5468fff8ef1bbe43339e3402439de11ffc176c2e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell GUSD holders to call approve directly before moving their accounts to real code; permit stops for accounts
  with real code.
evidence_level: source
checks:
- id: impl
  storage: '0xece811d35f79c4868a2b911e55d9aa0821399edf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  says: the proxy runs the GenericUSD code at 0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0
  for:
  - evidence-3
- id: name
  call: '0xece811d35f79c4868a2b911e55d9aa0821399edf'
  fn: name()(string)
  is: Generic USD
  says: the token the proxy serves is named Generic USD
  for:
  - evidence-3
- id: supply
  call: '0xece811d35f79c4868a2b911e55d9aa0821399edf'
  fn: totalSupply()(uint256)
  is: '250005257453081586368'
  says: the token's supply is 250.005257453081586368 GUSD
  for:
  - evidence-3
- id: domain
  call: '0xece811d35f79c4868a2b911e55d9aa0821399edf'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xfdfab94b95c032cbf8934ae87e686590ba5d5da6f67b3653089d08cd18ee56f8'
  says: the permit domain separator is set on the proxy, so permit is initialized
  for:
  - notes
- id: permit-public
  source: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 55
  has: ) public virtual {
  says: permit takes the owner as an argument and is public, so the caller need not be the owner
  for:
  - what
- id: permit-recover
  source: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer from the ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: if (signer != owner)
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - notes
- id: ecrecover
  source: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xece811d35f79c4868a2b911e55d9aa0821399edf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a plain address's approve call succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: permit-bad
  call: '0xece811d35f79c4868a2b911e55d9aa0821399edf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000005eea008bc198233cd671ac1353bfe0f9fafd1101000000000000000000000000000000000000000000000000000000000000dead'
  says: a bad signature reverts naming the recovered signer and the owner, not the caller
  for:
  - what
- id: permit-ok
  call: '0xece811d35f79c4868a2b911e55d9aa0821399edf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8f796bD768B1017e4432Dcc0d1355C0EDa7227B8'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xb9f9760a4f70a88120b75578c00b6f55720509d5701521b4fbe1ec319fded8f5'
  - '0x25097a4267dd122a0d57a80fd79b20371d87b04081bd64482ccc6adc3560387a'
  is: 0x
  says: a valid signature from a fresh account goes through without reverting
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 check for an owner with real code
  for:
  - notes
- id: no-1271-legacy
  selector: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 check either
  for:
  - notes
- id: impl-uninit
  call: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  fn: name()(string)
  is: ''
  says: the implementation is never initialized, so the card is about the proxy
  for:
  - notes
- id: wrap
  source: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  file: src/unit/whitelabeled/WhitelabeledUnitUpgradeable.sol
  lines:
  - 70
  - 74
  has: _mint(owner, amount);
  says: wrap mints against a transfer from the caller, with no signature
  for:
  - notes
- id: unwrap
  source: '0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0'
  file: src/unit/whitelabeled/WhitelabeledUnitUpgradeable.sol
  lines:
  - 79
  - 84
  has: _spendAllowance(owner, msg.sender, amount);
  says: unwrap burns the owner's tokens against the caller's allowance, with no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ece811d3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Generic USD 0xece811d3, an EIP-1967 proxy whose implementation 0x933e1a38 has verified source read
    at the block: a live token with 250.005257453081586368 GUSD in supply. Its EIP-2612 permit recovers the holder
    with ECDSA and requires the recovered address to be the permit owner, with no ERC-1271 selector in the code,
    so a holder whose account takes real code loses permit while approve keeps the same act open; nothing is locked,
    so this is a PQ-19 migration notice, INFORMATIONAL, impact liveness. The permit path is live: a valid signature
    goes through and a bad one reverts naming the recovered signer; approve from a plain address returns true. The
    implementation is never initialized at its own address, so the card is about this proxy alone, which holds $0.
    One fresh refuter read the card, re-ran 13 attempts and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and reverts unless the signer is the owner (ERC20PermitUpgradeable:64-67), while approve sets the caller's allowance with no signature (ERC20Upgradeable:143-147)."
  claims: "89dbf07c01af29232119f8bec5041a35655c681a8d4876c517da95d9401dcd2f"
related: []
---

## What happens

GUSD lets a holder approve a spender by an EIP-2612 permit signature anyone can submit. The permit accepts only an ECDSA signature of the owner named in the call. An owner whose account takes real code loses permit, while approve still sets the allowance; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0#code) recovers the signer with ECDSA and reverts unless it equals the owner; a valid signature for a fresh account goes through at the block.
- [approve](https://etherscan.io/address/0x933e1a38386d96a8e418d3d93b7f376e5bfeacc0#code) sets the caller's own allowance with no signature; a plain address's call returns true at the block.
- [Generic USD](https://etherscan.io/address/0xece811d35f79c4868a2b911e55d9aa0821399edf#code) is the token this proxy runs, with 250.005257453081586368 GUSD in supply.

## Reviewer notes

### Mechanism

The proxy 0xece811d3 (EIP-1967 implementation slot -> GenericUSD 0x933e1a38, admin ProxyAdmin 0x5468fff8) runs ERC20PermitUpgradeable.permit (lines 47-70): it checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 64), reverts unless the signer equals the owner (lines 65-67), then calls _approve(owner, spender, value) (line 69). OpenZeppelin's ECDSA.tryRecover uses the ecrecover precompile with no fixed gas (ECDSA.sol line 148) and treats an empty recovery as a failure, so an owner whose account has real code cannot use permit under EIP-8151, while an EIP-7702 delegation still recovers. ERC20Upgradeable.approve (lines 143-147) sets the caller's own allowance from _msgSender() and needs no signature; a call from 0x000000000000000000000000000000000000dEaD returns true at the block; a permit call with a fresh account's valid signature returns without reverting, while a bad one reverts on the recovered signer. wrap and unwrap move the underlying unit by msg.sender and allowances only, and the runtime code holds no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: permit compares only with ECDSA.recover (lines 64-67), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: ECDSA.tryRecover calls the ecrecover builtin with all gas, so nothing fails here without an account migrating.
- Ruled out: a signature another party holds and relies on: permit is checked in the same call that uses it, so this is a notice, not that issue.
- Ruled out: the implementation as the address in use: 0x933e1a38 is never initialized (name() returns empty, initialize reverts InvalidInitialization), so the card is about the proxy that runs it.
- Ruled out: other signed paths: the only recovery in the verified source is permit; wrap and unwrap use msg.sender and allowances, with no signature.
- Ruled out: the direct path: approve from 0x000000000000000000000000000000000000dEaD returns true at the block, a permit call with a fresh account's valid signature returns without reverting, and a permit call with a bad signature reverts naming the recovered signer and the owner, not the caller.
- Ruled out: no filed card or other row covers this address: the registry holds none for 0xece811d3.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
