---
id: usdx-54e43f06-signed-shortcut-lost
format: 2
title: Whiterock token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit and keeps approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54e43f06c5f974efdaddce8122060814e3881a45'
  name: USDX
  code: verified
  code_url: https://etherscan.io/address/0x1f0265431dd0194109dbd228beb5a117c91a18bb#code
  proxy_of: '0x1f0265431dd0194109dbd228beb5a117c91a18bb'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 599
  basis: held
activity: {}
impact: liveness
action: Call approve instead of signing a permit before moving a holder account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x54e43f06c5f974efdaddce8122060814e3881a45'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001f0265431dd0194109dbd228beb5a117c91a18bb'
  says: the proxy runs the USDX implementation
  for:
  - what
- id: name
  call: '0x54e43f06c5f974efdaddce8122060814e3881a45'
  fn: name()(string)
  is: Whiterock USD
  says: the token is named Whiterock USD on chain
  for:
  - what
- id: supply
  call: '0x54e43f06c5f974efdaddce8122060814e3881a45'
  fn: totalSupply()(uint256)
  is: '261101279365806569432293070'
  says: about 261.1 million USDX (18 decimals) exist
  for:
  - what
- id: paused
  call: '0x54e43f06c5f974efdaddce8122060814e3881a45'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: holder
  call: '0x54e43f06c5f974efdaddce8122060814e3881a45'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7c6c0df61546098847d0a18395a74b54b737d4e0'
  is: '211820530708959146535671074'
  says: a holder account holds about 211.8 million USDX
  for:
  - what
- id: permit-recover
  source: '0x1f0265431dd0194109dbd228beb5a117c91a18bb'
  file: contracts/USDX.sol
  line: 786
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x1f0265431dd0194109dbd228beb5a117c91a18bb'
  file: contracts/USDX.sol
  lines:
  - 788
  - 789
  has: revert ERC2612InvalidSignature(owner, spender);
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x1f0265431dd0194109dbd228beb5a117c91a18bb'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature
  for:
  - what
- id: ecdsa-throw
  source: '0x1f0265431dd0194109dbd228beb5a117c91a18bb'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: approve-src
  source: '0x1f0265431dd0194109dbd228beb5a117c91a18bb'
  file: contracts/USDX.sol
  lines:
  - 606
  - 609
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x54e43f06c5f974efdaddce8122060814e3881a45'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - '1'
  from: '0x7c6c0df61546098847d0a18395a74b54b737d4e0'
  is: 'true'
  says: a holder can call approve directly
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x1f0265431dd0194109dbd228beb5a117c91a18bb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-54e43f06, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Whiterock USD (USDX) token proxy users call, running implementation 0x1f026543 (removed earlier
    as never used alone): permit recovers with ECDSA only, no ERC-1271; approve does the same act by a direct call,
    so PQ-19, INFORMATIONAL. whose stays empty. The refuter agreed.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (USDX.sol:786-788), no 1271 path; direct approve (606-612) stays open, which is PQ-19's definition."
  claims: "50bd7f44ac80337e20676c105b79b4f88a6ba1eb01eac52042e0a7a6be39621a"
related: []
---

## What happens

Whiterock USD (USDX), a running token with about 261 million in supply, lets holders approve a spender by an ECDSA-signed permit or by calling approve. Once a holder's account takes real code, its permits are refused; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1f0265431dd0194109dbd228beb5a117c91a18bb#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; approve needs no signature.

## Reviewer notes

### Mechanism

The proxy runs USDX (EIP-1967 slot names 0x1f02...18bb). permit (USDX.sol lines 771-793) builds the EIP-712 digest with the owner's nonce, recovers the signer with OpenZeppelin ECDSAUpgradeable.recover (line 786), which reverts on a zero result (ECDSAUpgradeable.sol lines 139-141, 23-27), and reverts ERC2612InvalidSignature unless the recovered address equals the owner argument (line 788); it then sets the allowance. Under EIP-8151 the precompile returns nothing for an account with real code, so its permit reverts. approve (lines 606-612) sets the caller's allowance with no signature, and _approve does not check the blocklist or the pause; a read-only approve from the largest holder returns true. The token is not paused at the block and holds a supply of about 261.1 million USDX.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector and permit compares the recovered address directly with the owner.
- Ruled out: a fixed gas amount: permit uses the Solidity ecrecover builtin through OpenZeppelin, which forwards all remaining gas.
- Ruled out: an unused address: this is the proxy users call; it is initialized (name and supply read back) and its implementation 0x1f02...18bb is the one removed as not used alone.
- Ruled out: a lost act: approve and increaseAllowance stay open to the holder by a direct call, so nothing is locked.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
