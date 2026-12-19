---
id: stablecoin-d198eaae-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd198eaaefc95ec7f5505c710b7a6f0e3666486e8'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac#code
  proxy_of: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: contracts/Stablecoin.sol
  lines:
  - 111
  - 113
  has: internal override onlyRole(UPGRADER_ROLE) {}
  says: an UPGRADER_ROLE holder can replace the implementation
  for:
  - notes
- id: no-1271
  selector: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector is not present in its shifted form either
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: impl-slot
  storage: '0xd198eaaefc95ec7f5505c710b7a6f0e3666486e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000055e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  says: the proxy runs the Stablecoin implementation at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xd198eaaefc95ec7f5505c710b7a6f0e3666486e8'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: init
  storage: '0xd198eaaefc95ec7f5505c710b7a6f0e3666486e8'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the proxy has been initialized: its roles and permit domain are set up'
  for:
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
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this second Stablecoin proxy runs 0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac;
    permit checks ECDSA only and approve stays open. Set up, no tokens at the block. Reader correction after the
    refuter was unsure: the clause that a minter can mint was dropped, since no read shows a minter. The card check
    accepted the corrected card.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA only (ERC20PermitUpgradeable.sol:66, no 1271 selectors) and approve (ERC20Upgradeable.sol:155-159) sets the same allowance; proxy slot, init and supply read at block"
  claims: "93e0738c45e3cc3ded7d1e45d02ecf15a62d9791e8578858e80ee892511c567b"
related: []
---

## What happens

This token's permit sets an allowance when an ECDSA signature recovers to the holder; it never asks ERC-1271. It is set up, but no tokens exist at the block. Holders whose accounts take real code lose permit but keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac#code) recovers the signer with ECDSA and reverts unless it is the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac#code) sets the caller's own allowance with no signature.
- The [proxy](https://etherscan.io/address/0xd198eaaefc95ec7f5505c710b7a6f0e3666486e8#code) points its EIP-1967 implementation slot at this code.

## Reviewer notes

### Mechanism

The proxy delegates every call to the implementation named in its EIP-1967 slot. permit (ERC20PermitUpgradeable.sol, lines 49-72) rejects an expired deadline, hashes the EIP-712 Permit struct with the holder's next nonce, recovers the signer with ECDSA.recover (ECDSA.sol line 142 calls ecrecover), reverts unless the signer is the owner named in the call, and calls _approve. _approve (ERC20Upgradeable.sol, lines 308-320) writes the allowance; it does not run _update, so the pause (ERC20PausableUpgradeable.sol line 37) and the blacklist (Stablecoin.sol lines 117-125) do not stop permit itself, only the later transfer. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance with no signature: the direct twin. The implementation can be replaced through upgradeToAndCall by an UPGRADER_ROLE holder (Stablecoin.sol lines 111-113).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's runtime code has neither 0x1626ba7e, nor its shifted form 0x0b135d3f, nor the legacy 0x20c13b0b; permit uses ECDSA only.
- Ruled out: a second recovery: the only ECDSA call in the implementation's source is permit's (ERC20PermitUpgradeable.sol line 66).
- Ruled out: PQ-17 or PQ-16: the recovered address is compared with the owner named in the call, and the same owner can set the same allowance by approve, so nothing is lost but the shortcut.
- Ruled out: a pause closing the signed path: permit never runs _update, so it works while paused; the pause only stops the transfer that spends the allowance.
- Ruled out: not in use: the proxy is initialized (Initializable slot is 1), so it was set up at its own address; it holds no supply at the block, which leaves permit callable but with nothing to spend yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
