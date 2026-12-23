---
id: brs-00000062-signed-shortcut-lost
format: 2
title: BRS holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000006238e3c7797ae71827da303560bae1b125'
  name: BRS
  code: verified
  code_url: https://etherscan.io/address/0x55540408f327636c7e16994fd10ee5b46c0825d1#code
  proxy_of: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  copies: 2
  family: 27b9d6127eafe05b91689376b4a98e7b
  upgradeable: 'yes'
  admin: '0xaaaaafeed42dfc6384249758271bef2e8324b125'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 47
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: contract-line
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  line: 25
  has: contract BRS layout at erc7201("brs.storage")
  says: the verified contract is named BRS
  for:
  - name
- id: tokname
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: name()(string)
  is: Brazilian Real Stablecoin
  says: the token's name is Brazilian Real Stablecoin
  for:
  - what
- id: supply
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: totalSupply()(uint256)
  is: 346111164
  says: the token has a supply at this address
  for:
  - what
- id: paused
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: owner
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: owner()(address)
  is: '0xaaaaafeed42dfc6384249758271bef2e8324b125'
  says: the owner is 0xaaaaafeed42dfc6384249758271bef2e8324b125
  for:
  - what
- id: owner-code
  call: '0xaaaaafeed42dfc6384249758271bef2e8324b125'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a multisig with threshold 3
  for:
  - what
- id: owner-bal
  call: '0x0000006238e3c7797ae71827da303560bae1b125'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaaaaafeed42dfc6384249758271bef2e8324b125'
  is: 0
  says: the owner holds none of the supply
  for:
  - whose
- id: mint-to
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  line: 133
  has: _mint(_to, _amount);
  says: tokens are minted to whitelisted recipients, who hold them
  for:
  - whose
- id: permit-fn
  selector: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-guards
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 69
  has: _useNonce(owner), deadline
  says: permit checks the deadline and the nonce, then approves; no pause or freeze check
  for:
  - what
- id: recover
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-pause
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  line: 380
  has: if (_from == address(0) || _to == address(0)) _requireNotPaused();
  says: the pause gates only mint and burn
  for:
  - what
- id: upgrade
  source: '0x55540408f327636c7e16994fd10ee5b46c0825d1'
  file: src/BRS.sol
  line: 364
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000062, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BRS stablecoin proxy: permit ECDSA-only and live; approve works; upgradeable by its 3-of-5 owner
    Safe. PQ-19 INFORMATIONAL. The attester-signed mint and burn is added as its own row. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BRS proxy: permit ECDSA-only and live (deadline and nonce only, not paused); approve works; upgradeable by a 3-of-5 Safe. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "6ac82aabbcd880cfee9340415fad970392f98a15171913c76359415b56bf5ba9"
related: []
---

## What happens

Brazilian Real Stablecoin lets a holder approve a spender by ECDSA permit or by calling approve itself. Permit is live: it checks only deadline and nonce, not pause or freeze. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. The owner multisig can upgrade it.

## Evidence

- [permit](https://etherscan.io/address/0x55540408f327636c7e16994fd10ee5b46c0825d1#code) recovers the signer with ECDSA and requires it to be the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x55540408f327636c7e16994fd10ee5b46c0825d1#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of the BRS implementation (UUPS). permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, uses the holder's nonce, recovers the signer with ECDSA.recover (line 64) and requires signer == owner (line 65), then calls _approve. _approve does not pass through _update, so neither the pause (BRS.sol line 380, which gates only mint and burn) nor the freeze check applies to it. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's allowance directly. Under EIP-8151 a holder whose account has real code no longer recovers, so its permits revert; approve from that account still works. _authorizeUpgrade is onlyOwner (BRS.sol line 364); the owner at the block is a Safe proxy with threshold 3 of 5 owners, which can upgrade the code to also ask ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation's bytecode holds neither 0x1626ba7e nor 0x20c13b0b, and permit has only ECDSA.recover (line 64).
- Ruled out: a closed path: permit's only guards are the deadline and the nonce (lines 56-65); paused() is false at the block, and the pause does not gate approvals anyway.
- Ruled out: a separate signed path exists: mint and burn need an ATTESTER_ROLE signature (BRS.sol lines 173-174 and 195-197), a stored role the owner can grant and revoke; that is a different root issue (a stored signer key to rotate) and belongs on its own card, not here.
- Ruled out: a rated effect with nobody migrating: permit forwards all gas to ECDSA.recover; the dossier lists no replays and no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
