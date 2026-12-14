---
id: sparkprimevault-b82169c1-signed-shortcut-lost
format: 2
title: spPRIME holders whose accounts take real code need ERC-1271 for permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code that does not answer ERC-1271; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb82169c151c339f795b9055fb35b2ca39d3648d1'
  name: SparkPrimeVault
  code: verified
  code_url: https://etherscan.io/address/0x5d65ad49468995000bbf5f8abff8c99f4ab70a42#code
  proxy_of: '0x5d65ad49468995000bbf5f8abff8c99f4ab70a42'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdeeef33399ea7a96c0b53e1b9f476c539bf9d51c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit needs ERC-1271 in their new account code; approve keeps working without a signature.
evidence_level: source
checks:
- id: permit
  source: '0x5d65ad49468995000bbf5f8abff8c99f4ab70a42'
  file: src/SparkPrimeVault.sol
  line: 624
  has: require(_isValidSignature(owner_, digest, signature_), "SparkPrimeVault/invalid-permit");
  says: permit requires the owner's signature through _isValidSignature
  for:
  - what
- id: ecdsa
  source: '0x5d65ad49468995000bbf5f8abff8c99f4ab70a42'
  file: src/SparkPrimeVault.sol
  line: 1081
  has: if (signer_ == ecrecover(digest_, v_, r_, s_)) return true;
  says: a 65-byte signature is first accepted if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x5d65ad49468995000bbf5f8abff8c99f4ab70a42'
  file: src/SparkPrimeVault.sol
  lines:
  - 1084
  - 1093
  has: abi.encodeCall(IERC1271.isValidSignature, (digest_, signature_))
  says: an owner with code is then asked through ERC-1271 with the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5d65ad49468995000bbf5f8abff8c99f4ab70a42'
  file: src/SparkPrimeVault.sol
  lines:
  - 549
  - 551
  has: allowance[msg.sender][spender_] = amount_;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x5d65ad49468995000bbf5f8abff8c99f4ab70a42'
  file: src/SparkPrimeVault.sol
  line: 213
  has: function _authorizeUpgrade(address) internal view override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: DEFAULT_ADMIN_ROLE can upgrade the implementation
  for:
  - admin
- id: supply
  call: '0xb82169c151c339f795b9055fb35b2ca39d3648d1'
  fn: totalSupply()(uint256)
  is: '0'
  says: no spPRIME shares exist at the block
  for:
  - what
- id: admin-count
  call: '0xb82169c151c339f795b9055fb35b2ca39d3648d1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: DEFAULT_ADMIN_ROLE has one member
  for:
  - admin
- id: admin
  call: '0xb82169c151c339f795b9055fb35b2ca39d3648d1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xDEEEf33399ea7A96C0B53e1b9f476C539bF9d51C'
  says: that member is 0xdeeef333...d51c
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b82169c1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Spark Prime USDC vault: permit tries ecrecover first and then falls back to ERC-1271, so under
    EIP-8151 a holder with code keeps permit only if its code supports ERC-1271 (unlike a code-size branch, ecrecover
    accepts such a holder''s key today); approve stays open. LOW to INFORMATIONAL: a migration notice. The refuter
    agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover with the owner and then asks a signer with code through ERC-1271; approve needs no signature; supply is 0 at the block and the admin is read on chain. INFORMATIONAL fits: a holder with code lacking ERC-1271 loses permit only."
  claims: "9037bdea4158f56c0b383644cc81784bcab1a80a88c315aaf1c1c6b80a32c05d"
related: []
---

## What happens

spPRIME shares can be approved directly or by a signed permit, which tries ECDSA and then asks a signer with code through ERC-1271. A holder whose account takes real code keeps permit only if that code answers ERC-1271; approve still works. No shares exist yet.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x5d65ad49468995000bbf5f8abff8c99f4ab70a42#code) compares ecrecover with the owner, then asks a signer with code through isValidSignature.
- [approve](https://etherscan.io/address/0x5d65ad49468995000bbf5f8abff8c99f4ab70a42#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to SparkPrimeVault. permit(owner,spender,value,deadline,signature) builds the EIP-712 digest and requires _isValidSignature(owner, digest, signature) (line 624); the v,r,s overload packs the signature and calls it (line 641). _isValidSignature (lines 1065-1094) first compares ecrecover's result with the owner for a 65-byte signature (line 1081), returns false if the owner has no code (line 1084), and otherwise staticcalls isValidSignature(digest, signature) with the full signature (lines 1086-1093). Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit then rests on that code answering ERC-1271. approve (lines 549-555) sets the caller's allowance with no signature. At the block totalSupply is 0, paused is false, and DEFAULT_ADMIN_ROLE has one member, which can upgrade through _authorizeUpgrade (line 213).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks-by-itself: ecrecover is the Solidity built-in with all remaining gas, no fixed gas amount.
- Ruled out: rechecked-later: permit checks the signature in the same call that sets the allowance; nobody holds it and acts on it earlier.
- Ruled out: not-affected via ERC-1271: the ERC-1271 fallback keeps permit for code that answers it, but code that does not answer it loses permit, so it is a notice, not a removal.
- Ruled out: path-closed: paused() is false at the block and permit has no pause guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
