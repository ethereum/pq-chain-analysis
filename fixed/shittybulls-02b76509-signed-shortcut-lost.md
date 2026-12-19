---
id: shittybulls-02b76509-signed-shortcut-lost
format: 2
title: ShittyBulls holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02b76509ae8295365aaf0b87a023c83e616653b3'
  name: ShittyBulls
  code: verified
  code_url: https://etherscan.io/address/0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527#code
  proxy_of: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  copies: 2
  family: aff6b3739fd6ade9538b742dfeee8d54
  upgradeable: 'yes'
  admin: '0x1ba381cf6a7b68658e7d787dfe7fb740f9e46629'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x02b76509ae8295365aaf0b87a023c83e616653b3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000da2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  says: the proxy runs the ShittyBulls implementation at 0xda2b...
  for:
  - evidence-1
  - evidence-2
  - what
- id: totalsupply
  call: '0x02b76509ae8295365aaf0b87a023c83e616653b3'
  fn: totalSupply()(uint256)
  args: []
  is: '36000000000000000000000000'
  says: the proxy was initialized and minted its supply
  for:
  - what
- id: inherits
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: contracts/MyToken.sol
  line: 10
  has: contract ShittyBulls is Initializable, ERC20Upgradeable, ERC20PermitUpgradeable, OwnableUpgradeable, UUPSUpgradeable
    {
  says: the token is an upgradeable ERC-20 with permit, ownable and UUPS, and nothing else
  for:
  - what
- id: upgrade
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: contracts/MyToken.sol
  lines:
  - 24
  - 28
  has: onlyOwner
  says: only the owner authorizes an upgrade
  for:
  - notes
- id: permit-deadline
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 58
  has: if (block.timestamp > deadline) {
  says: permit checks the signature's own deadline
  for:
  - what
- id: permit-nonce
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 62
  has: bytes32 structHash = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: permit uses the holder's nonce
  for:
  - what
- id: permit-recover
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered signer must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-2
  - what
- id: approve
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the same allowance for the caller by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and asks no ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: impl-init
  source: '0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527'
  file: contracts/MyToken.sol
  line: 13
  has: _disableInitializers();
  says: the implementation locks its own initializer, so it is not set up at its own address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-02b76509, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running ShittyBulls (36M supply): permit checked by ECDSA only, approve the direct twin,
    live with no pause; the owner can upgrade. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness.
    Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder (66-67), approve direct; implementation slot read, supply 36M; no pause on the path"
  claims: "594d4a1c40817aab73b7752a5130ee8efbb511483ed30d6784dd25a0a891562a"
related: []
---

## What happens

This token lets a holder approve a spender by calling approve or by an ECDSA-signed permit, which is live: it has no pause or flag. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527#code) recovers the signer with ECDSA and requires it to equal the holder; it asks no ERC-1271.
- [approve](https://etherscan.io/address/0xda2bebfc95acee0cc6d72bc49bd2f5a787f41527#code) lets the holder set the same allowance by a direct call.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot points at the ShittyBulls implementation, an OpenZeppelin upgradeable ERC-20 with ERC20Permit, Ownable and UUPS (MyToken.sol line 10). permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline (line 58), takes the holder's nonce (line 62), recovers the signer with ECDSA.recover (line 66, which calls ecrecover at ECDSA.sol line 142 with all gas), reverts unless it equals the holder (line 67), then calls _approve (line 71). approve (ERC20Upgradeable.sol lines 155-159) sets the same allowance for the caller by a direct call. No pause, flag, window or cap stands on the path; the deadline and nonce belong to each signature. The owner can replace the code through upgradeToAndCall, gated by _authorizeUpgrade onlyOwner (MyToken.sol lines 24-28).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 49-72) calls only ECDSA.recover.
- Ruled out: a gas amount fixed in the code: the recovery is Solidity's ecrecover (ECDSA.sol line 142), which forwards all gas.
- Ruled out: a signature relied on later: permit checks the signature in the same call that uses it.
- Ruled out: a pause or other guard on permit: the implementation has none (MyToken.sol lines 10-29; permit lines 49-72).
- Ruled out: the implementation address used alone: its constructor disables its initializers (MyToken.sol line 13); the card is about the proxy users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
