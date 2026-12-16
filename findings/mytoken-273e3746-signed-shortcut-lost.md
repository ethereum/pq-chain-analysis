---
id: mytoken-273e3746-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x273e3746014c099811ebd467468cd9441db8b0ec'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3#code
  proxy_of: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfa18c67c76080f9e8fb28555dc7163247fd36473'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 55
  has: function permit(
  says: permit is a public function taking the holder, spender, value, deadline and signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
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
- id: no-1271
  bytecode: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x273e3746014c099811ebd467468cd9441db8b0ec'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the token has supply outstanding at the block
  for:
  - what
- id: paused
  call: '0x273e3746014c099811ebd467468cd9441db8b0ec'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: initialized
  call: '0x273e3746014c099811ebd467468cd9441db8b0ec'
  fn: name()(string)
  is: USDC
  says: the proxy is initialized with token name USDC
  for:
  - what
- id: impl-slot
  storage: '0x273e3746014c099811ebd467468cd9441db8b0ec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001e4e39ba94f0a5046f5558acb86bb9b8b8274ed3'
  says: the proxy delegates to the MyToken implementation 0x1e4e...4ed3
  for:
  - notes
- id: owner
  call: '0x273e3746014c099811ebd467468cd9441db8b0ec'
  fn: owner()(address)
  is: '0xe85D673E9119f85F89aDAD38DA1460Fe256D0678'
  says: the token owner is 0xe85D...0678
  for:
  - notes
- id: owner-code
  code: '0xe85d673e9119f85f89adad38da1460fe256d0678'
  is: empty
  says: the token owner is an account with no code
  for:
  - notes
- id: admin-owner
  call: '0xfa18c67c76080f9e8fb28555dc7163247fd36473'
  fn: owner()(address)
  is: '0xe85D673E9119f85F89aDAD38DA1460Fe256D0678'
  says: the proxy admin contract is owned by the same account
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
- who: r-273e3746, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyToken proxy at 0x273e3746014c099811ebd467468cd9441db8b0ec (EIP-1967 implementation 0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3)
    has an ERC-2612 permit recovered with ECDSA and required to equal the holder, with no ERC-1271 selector, beside
    a direct approve call. A holder whose account takes real code loses only the signed path, so this is INFORMATIONAL
    PQ-19 (liveness). The proxy is initialized (name USDC), unpaused and has 100,000,000 supply outstanding; it
    is upgradeable with admin 0xfa18c67c76080f9e8fb28555dc7163247fd36473. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires signer == holder, approve is the direct path, no ERC-1271 selector exists, and the proxy is initialized, unpaused with supply; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "6640c37aff2e295b0646fd0493cc6728d950a2d80abc777c080e4e6cc91b434b"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is initialized, unpaused and has supply outstanding at the block.

## Evidence

- [permit](https://etherscan.io/address/0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1e4e39ba94f0a5046f5558acb86bb9b8b8274ed3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

At the proxy 0x273e...b0ec, calls delegate to MyToken 0x1e4e...4ed3 (EIP-1967 slot), an OpenZeppelin ERC-20 with ERC-2612 permit. permit (ERC20PermitUpgradeable.sol 47-70) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 64; ECDSA.sol 148 calls ecrecover), reverts unless the recovered address equals the holder named in the call (line 65), then sets the allowance with _approve (line 69). approve (ERC20Upgradeable.sol 143-147) sets msg.sender's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. The precompile is called from Solidity with all remaining gas, not a fixed amount. Neither ERC-1271 selector is in the implementation runtime code. The token is initialized (name USDC), unpaused, with totalSupply 1e26; its owner is an EOA and the proxy admin is a ProxyAdmin contract owned by the same EOA, so the owner can pause, mint or upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation runtime code, and permit has no such branch.
- Ruled out: another signed function left out: the only ECDSA.recover call in the implementation source is permit's line 64; the other match is a comment in EIP712Upgradeable.
- Ruled out: a fixed gas amount or a transaction failing under EIP-8151 with nobody migrating: permit calls the precompile from Solidity with all remaining gas and the dossier lists no replay.
- Ruled out: a signature another party already holds and the contract re-checks later (the rated root issue): permit is checked and used in the same call, so this stays a notice.
- Ruled out: an unused address: the proxy is initialized (name USDC), unpaused and has totalSupply 1e26 at the block; the implementation 0x1e4e...4ed3 is uninitialized itself (name empty, owner zero), which is not this row's address.
- Ruled out: the direct path is real: approve is in the implementation runtime code and sets msg.sender's allowance without a signature.
- Ruled out: a closed path: the owner can pause, but paused() is false at the block and unpause is owner-only, so permit is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
