---
id: hadrontoken-023d0427-signed-shortcut-lost
format: 2
title: TERPOC token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost for a holder who moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x023d04279cd5c02930d47b027c715976b0ef51b0'
  name: HadronToken
  code: verified
  code_url: https://etherscan.io/address/0xbae166f5e8b4b6735341446b1405fa779a92d7c7#code
  proxy_of: '0xbae166f5e8b4b6735341446b1405fa779a92d7c7'
  copies: 8
  family: 275ecb665328c07f6a7134a2635002b7
  upgradeable: 'yes'
  admin: '0xd1a7805b3c5bea134134b4c15378eace89fde9e5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbae166f5e8b4b6735341446b1405fa779a92d7c7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbae166f5e8b4b6735341446b1405fa779a92d7c7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x023d04279cd5c02930d47b027c715976b0ef51b0'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens are issued at the block
  for:
  - what
- id: mint
  source: '0xbae166f5e8b4b6735341446b1405fa779a92d7c7'
  file: contracts/tokens/HadronToken.sol
  lines:
  - 71
  - 72
  has: function mint(address _destination, uint256 _amount) public onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: owner
  call: '0x023d04279cd5c02930d47b027c715976b0ef51b0'
  fn: owner()(address)
  args: []
  is: '0x30e768C88cf831Db23638712345714EC00b0f0f5'
  says: the token has a set owner at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-023d0427, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HadronToken (TERPOC) behind an upgradeable proxy: OpenZeppelin''s permit accepts only an ECDSA
    signature from the holder, with no ERC-1271 path; approve stays open by direct call. Supply is 0 at the block
    and the owner can mint. A PQ-19 migration notice, INFORMATIONAL (was LOW). Correction: I dropped ''a multisig
    contract'' for the owner, which no check backed. The refuter agreed.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:71-72); approve sets the caller's allowance unsigned (ERC20Upgradeable.sol:141-143); HadronToken overrides neither"
  claims: "a88007ac73d5706cbe0b0a47294b1f16be9be32e6456fd6222bdcfa5df410efa"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens are issued at this block; its owner can mint.

## Evidence

- [permit](https://etherscan.io/address/0xbae166f5e8b4b6735341446b1405fa779a92d7c7#code) recovers the signer with ECDSA and requires it to equal the holder; approve needs no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to HadronToken, an OpenZeppelin ERC20PermitUpgradeable token. permit (ERC20PermitUpgradeable.sol, lines 71-72) recovers the signer with ECDSAUpgradeable.recover and requires it to equal owner, then calls _approve. approve (ERC20Upgradeable.sol, lines 141-143) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for that holder, while approve stays open. At the block the proxy is initialized (name TERPOC, owner set) and totalSupply is 0; the owner, a contract, can mint (HadronToken.sol line 71).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable.sol lines 64-75).
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through Solidity's ecrecover; no fixed gas amount and no replay listed.
- Ruled out: an unused address: the proxy is initialized (name() returns TERPOC, owner() is set), though its supply is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
