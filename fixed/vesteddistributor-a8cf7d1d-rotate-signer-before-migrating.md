---
id: vesteddistributor-a8cf7d1d-rotate-signer-before-migrating
format: 2
title: Token claims stop if the claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code; the owner can replace the key and
  reopen claims first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  name: VestedDistributor
  code: verified
  code_url: https://etherscan.io/address/0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f#code
  copies: 2
  family: 2dc522c3b58b2196c8b730117e6ad129
  upgradeable: 'no'
  admin: '0x213fa11286b9345e97e7d5a63a66f80b75cbe348'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the claim signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: passes
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/BaseDistributor.sol
  line: 222
  has: _signatureCheck(_amount, _released, _onBehalfOf, _signature, _root, signer, _extra);
  says: claim checks each claim's signature against the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/BaseDistributor.sol
  line: 279
  has: address recoveredSigner = ECDSA.recoverCalldata(prefixedHash, _signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/BaseDistributor.sol
  line: 281
  has: if (recoveredSigner != _signer) revert InvalidSignature();
  says: the claim reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/BaseDistributor.sol
  lines:
  - 265
  - 282
  has: function _signatureCheck(
  says: the signature check body recovers with ECDSA and compares the result
  for:
  - notes
- id: setsigner
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/BaseDistributor.sol
  lines:
  - 122
  - 124
  has: function setSigner(address _signer) external onlyRoles(PROJECT_ADMIN) {
  says: a PROJECT_ADMIN can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/BaseDistributor.sol
  lines:
  - 141
  - 143
  has: active = !active;
  says: a PROJECT_ADMIN can toggle whether claims are open
  for:
  - justification
  - what
- id: setroot
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/BaseDistributor.sol
  lines:
  - 128
  - 131
  has: function setClaimRoot(bytes32 _claimRoot, bytes32 _configurator) external onlyRoles(PROJECT_ADMIN) {
  says: a PROJECT_ADMIN can configure a claim root
  for:
  - notes
- id: execute
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/BaseDistributor.sol
  line: 226
  has: _execute(vault, _onBehalfOf, _configurator, _claimableAmount, _extra);
  says: claim calls _execute with the stored vault for the recipient
  for:
  - what
- id: pull
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/VestedDistributor.sol
  line: 81
  has: IERC20(token).safeTransferFrom(_vault, address(this), _streamConfig.amount);
  says: the claim pulls the claim token from the vault
  for:
  - what
- id: stream
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: src/sub/VestedDistributor.sol
  line: 84
  has: uint256 streamId = ICliqueLock(lock).createStream(_streamConfig);
  says: the claim creates a vesting stream for the recipient
  for:
  - what
- id: gas
  source: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  file: lib/solady/src/utils/ECDSA.sol
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the recovery forwards all remaining gas to the precompile
  for:
  - justification
- id: owner
  call: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  fn: owner()(address)
  is: '0x213fa11286b9345e97e7d5a63a66f80b75cbe348'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x213fa11286b9345e97e7d5a63a66f80b75cbe348'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x213fa11286b9345e97e7d5a63a66f80b75cbe348'
  is: 26
  says: the owner has sent transactions
  for:
  - justification
  - what
- id: projadmin
  call: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  fn: PROJECT_ADMIN()(uint256)
  is: 1
  says: PROJECT_ADMIN is role 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerrole
  call: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  fn: rolesOf(address)(uint256)
  args:
  - '0x213fa11286b9345e97e7d5a63a66f80b75cbe348'
  is: 1
  says: the owner holds PROJECT_ADMIN at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  fn: active()(bool)
  is: 'false'
  says: claims are inactive at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  fn: signer()(address)
  is: '0xb040081f66dec64185b024ff97f9cbd88338c7af'
  says: the stored claim signer
  for:
  - justification
  - what
- id: signercode
  code: '0xb040081f66dec64185b024ff97f9cbd88338c7af'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - justification
  - what
- id: signernonce
  nonce: '0xb040081f66dec64185b024ff97f9cbd88338c7af'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - what
- id: token
  call: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  fn: token()(address)
  is: '0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555'
  says: the token claims use
  for:
  - what
- id: tokensym
  call: '0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555'
  fn: symbol()(string)
  is: ZKC
  says: the claim token is ZKC
  for:
  - what
- id: vault
  call: '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  fn: vault()(address)
  is: '0x6555897a845b6816e2a8dc7d917e0382747a8044'
  says: the vault claims draw from
  for:
  - what
- id: vaultbal
  call: '0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6555897a845b6816e2a8dc7d917e0382747a8044'
  is: 18039060000000000000000
  says: the claim vault holds 18,039.06 ZKC
  for:
  - what
- id: allowance
  call: '0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555'
  fn: allowance(address,address)(uint256)
  args:
  - '0x6555897a845b6816e2a8dc7d917e0382747a8044'
  - '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  is: 65666165870000000000000000
  says: the vault has approved this distributor for 65,666,165.87 ZKC
  for:
  - what
- id: holdbal
  call: '0x000006c2a22ff4a44ff1f5d0f2ed65f781f55555'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  is: 0
  says: the contract holds 0 ZKC
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f'
  is: 0
  says: the contract holds 0 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a8cf7d1d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): VestedDistributor claims need an ECDSA signature
    recovering to the stored signer, which setSigner (owner) replaces. At block 26,438,999 claims are dormant (active
    false) but reopenable by the owner (EOA, nonce 26, holds PROJECT_ADMIN) via toggleActive; the signer has no
    code (nonce 0); Solady recovery reverts on a zero result; no ERC-1271 path; this address holds 0 ETH (claims
    draw ZKC from a vault). A signer account taking real code stops recovering until replaced, a 7702 delegation
    keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: claim recovers Solady ECDSA and compares with stored signer replaceable by PROJECT_ADMIN (owner); claims inactive but reopenable; no ERC-1271; signer code-less."
  claims: "d529cb83d026ce1ee9e47fd66213740c84fc72739cad0e48019ae4c35b4437cf"
related: []
---

## What happens

This distributor pays claims from ZKC in a vault when its stored signer signs with ECDSA. Claims are dormant at the block; the owner holds the admin role and can reopen them. If the signer's account takes real code, claims revert until the key is replaced; an EIP-7702 delegation still works.

## Evidence

- [claim](https://etherscan.io/address/0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f#code) recovers each claim's signature with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0xa8cf7d1dfb54a1c89f6f0aee0119d0dc97dd2c3f#code) replaces the key; the owner holds the admin role it needs, and claims are inactive at the block.

## Reviewer notes

### Mechanism

claim (BaseDistributor.sol, lines 191-228) checks a Merkle proof, then calls _signatureCheck with the stored signer (line 222). _signatureCheck hashes the claim with this address and chain id, recovers it with Solady's ECDSA.recoverCalldata (line 279) and reverts unless the result equals the signer (line 281). VestedDistributor._execute (lines 61-87) then pulls the token from the vault, creates a vesting stream in the lock for the recipient and claims it. setSigner (lines 122-124) replaces the signer and toggleActive (lines 141-143) opens or closes claims, both under PROJECT_ADMIN. At the block claims are inactive, the signer is an account with no code that has sent no transaction, and the owner, an account with no code with nonce 26, holds PROJECT_ADMIN (role 1). The contract holds 0 ETH and 0 ZKC; the vault holds 18,039.06 ZKC and has approved this distributor for 65,666,165.87 ZKC.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: _signatureCheck (BaseDistributor.sol, lines 274-281) recovers with ECDSA and compares the result, with no ERC-1271 call.
- Ruled out: a claim without a signature: claim always calls _signatureCheck (line 222) before _execute (line 226); no other function calls _execute, and the other state-changing functions are admin setters and withdrawFee, which sends the contract's ETH balance (0 at the block).
- Ruled out: the signer key being unusable today: the signer account has no code and has sent no transaction; a key that has never sent a transaction is presumed live.
- Ruled out: a path closed for good: claims are inactive at the block, but the owner holds PROJECT_ADMIN and toggleActive can reopen them, with setClaimRoot available to configure a root.
- Ruled out: a fixed gas amount or a failure at activation: Solady's recoverCalldata forwards all remaining gas to the precompile (ECDSA.sol, line 104), and the dossier lists no replays.
- Ruled out: a signature checked again later after another party acted: claim checks and uses the signature in the same call.
- Ruled out: this address being an unused implementation: it is not a proxy and carries its own owner, signer, vault and token; other addresses run this code and this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
