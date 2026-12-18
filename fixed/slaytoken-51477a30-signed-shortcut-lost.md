---
id: slaytoken-51477a30-signed-shortcut-lost
format: 2
title: SLAY holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to approve is lost, and only by moving the account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  name: SLAYToken
  code: verified
  code_url: https://etherscan.io/address/0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0#code
  proxy_of: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb2bdbc3b67b6f9e4622e215e8adc3d2d366379ec'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - evidence-3
  - what
- id: permit-owner
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-direct
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  line: 150
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call that sets an allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sender
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  line: 151
  has: address owner = _msgSender();
  says: 'the caller itself is the allowance''s owner: no signature is asked'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-zero
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that yields no address is an error, not an accepted signature
  for:
  - evidence-1
  - what
- id: recover-reverts
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts when no address comes back
  for:
  - evidence-1
  - what
- id: ecrecover-builtin
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, with no gas amount fixed in the code
  for:
  - notes
- id: no-1271
  bytecode: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: no-1271-legacy
  bytecode: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector either
  for:
  - evidence-3
- id: permit-selector
  selector: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the permit function
  for:
  - what
- id: approve-selector
  selector: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  fn: approve(address,uint256)
  says: the running code has the direct approve function
  for:
  - evidence-2
  - what
- id: permit-live
  call: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  data: '0xd505accf00000000000000000000000033aaa88ba1bcc3ef2331a479048e021dc1220042000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bf2938c3f0b4f4409b3ef18d265f446d8078695271bb594b0ddd81669b57dd18b638790f31949dce926bd85311928978e6fcfeb8dc580831e21fd8deb7768da0b'
  is: 0x
  says: 'permit accepts a valid ECDSA signature at the block: the signed path is live'
  for:
  - what
- id: proxy-code
  code: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  is: contract
  bytes: 163
  says: the address is a 163-byte proxy contract, not empty and not a delegation
  for:
  - notes
- id: impl-slot
  storage: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  says: the proxy's implementation slot holds 0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0, whose source this card
    reads
  for:
  - notes
- id: supply
  call: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  fn: totalSupply()(uint256)
  is: 2100000000000000
  says: 'the token''s 2,100,000,000 supply is stored at this address: it is in use here'
  for:
  - notes
- id: token-name
  call: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  fn: name()(string)
  is: SatLayer
  says: the token's name at this address is SatLayer
  for:
  - notes
- id: token-symbol
  call: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  fn: symbol()(string)
  is: SLAY
  says: the token's symbol at this address is SLAY
  for:
  - notes
- id: token-owner
  call: '0x51477a3002ee04b7542adfe63ccdb50c00ee5147'
  fn: owner()(address)
  is: '0xB2BdBc3b67B6F9E4622E215E8aDc3D2D366379eC'
  says: the upgrade owner is a live account, so the token can still be upgraded
  for:
  - notes
- id: upgrade-only-owner
  source: '0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0'
  file: src/SLAYToken.sol
  line: 41
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: only the owner can upgrade the implementation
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
- who: r-51477a30, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SLAY (SLAYToken), a 163-byte proxy at 0x51477a30 of 0xa5d4c37d with verified source: permit is ECDSA-only,
    with no ERC-1271 selector in the 7,752-byte implementation, and approve takes no signature and sets the caller''s
    own allowance, so a holder whose account takes real code loses only the signed approval. A valid ECDSA permit
    succeeds at the proxy at block 26,438,999 and the same signature under another owner reverts ERC2612InvalidSigner;
    approve returns true when called from an account with code. Every state read is the proxy''s: the EIP-1967 slot
    names 0xa5d4c37d and supply, name and decimals answer at 0x51477a30 (SatLayer, SLAY, 2.1e15). The /bin/bash
    means ETH plus tokens priced in tools/tokens.json; the address holds 250,057.739702 SLAY of its own supply,
    which the list does not price, so it is not a holds-nothing claim. The EIP-7702 delegation sentence rests on
    the study''s definition of the change, and upgradeable yes runs through a contract owner (0xb2bd, a Safe singleton
    proxy), though nothing in the notice depends on an upgrade. The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless the result is the holder, no ERC-1271 selector exists, a valid permit succeeds at the proxy, and approve needs no signature."
  claims: "3b37140e9c44bde08f6e84b6a0571631d324eda6f7a9c365c5be2988c8fc6bc0"
related: []
---

## What happens

The SLAY token lets a holder approve a spender by an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit: the recovery returns nothing and permit reverts; an EIP-7702 delegation keeps working. Nothing is locked: approve sets the allowance directly.

## Evidence

- [permit](https://etherscan.io/address/0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0#code) recovers the signer with ECDSA and reverts unless the result is the holder named in the call.
- [approve](https://etherscan.io/address/0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0#code) sets the caller's own allowance with no signature.
- [The code](https://etherscan.io/address/0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0#code) holds neither isValidSignature selector, so permit never asks the holder's account.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, builds the EIP-712 digest with _useNonce(owner) and recovers the signer with ECDSA.recover (line 66); it reverts ERC2612InvalidSigner unless the recovered address equals the owner named in the call (lines 67-69) and then calls _approve(owner, spender, value) (line 71). ECDSA.recover (ECDSA.sol, line 160) calls tryRecover, which returns (address(0), InvalidSignature, 0) when ecrecover gives the zero address (lines 148-150), and _throwError reverts ECDSAInvalidSignature() (line 173). Under EIP-8151 the precompile returns nothing for an account with real code, so permit reverts for that holder. approve (ERC20Upgradeable.sol, line 150) takes _msgSender() and calls _approve (line 152): the same allowance without a signature. This address is a 163-byte ERC-1967 proxy whose implementation slot holds 0xa5d4c37d688cbba2ca71481c5a1d00a4e1971da0; the implementation is UUPS, _authorizeUpgrade is onlyOwner (SLAYToken.sol, line 41) and owner() is 0xb2bdbc3b67b6f9e4622e215e8adc3d2d366379ec, so the team can upgrade the token. No other function in the source recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a holder with real code: neither isValidSignature selector is in the implementation's runtime code (no-1271, no-1271-legacy), and permit's source has no branch that asks the holder's account (permit-recover, permit-owner).
- Ruled out: another signed function on this contract: the source recovers a signature only in permit, through ECDSA; Ownable2StepUpgradeable and ERC20Upgradeable have none (permit-selector).
- Ruled out: a signature another party already relied on, which would make this a rated finding: permit is checked in the same call that uses it, and this contract holds no voucher, channel state or submitted result.
- Ruled out: something that fails with nobody migrating: the recovery is Solidity's ecrecover builtin, which gets all remaining gas (ecrecover-builtin), so no gas amount is fixed here, and the dossier has no replay.
- Ruled out: an unused address: this is the proxy, and totalSupply(), name() and symbol() read through it answer 2,100,000,000 SLAY, SatLayer and SLAY (supply, token-name, token-symbol), so the token lives here.
- Ruled out: a lost exit: approve is a direct call of the holder that sets the same allowance (approve-direct, approve-sender), so a holder with real code keeps the direct path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
