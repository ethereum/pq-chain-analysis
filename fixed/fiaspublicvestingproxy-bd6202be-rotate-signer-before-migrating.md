---
id: fiaspublicvestingproxy-bd6202be-rotate-signer-before-migrating
format: 2
title: Vesting claims fail if the signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer moves to real code; the owner can then replace that key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  name: FiasPublicVestingProxy
  code: verified
  code_url: https://etherscan.io/address/0xf33f3468026cc47141671a40e55107253cb2881f#code
  proxy_of: '0xf33f3468026cc47141671a40e55107253cb2881f'
  copies: 2
  family: aa105c314c0bb5af25fde2c26d2d4b19
  upgradeable: 'yes'
  admin: '0x9915b9023ff3213651aee223a29335c9dbafc317'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: impl
  call: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  fn: implementation()(address)
  is: '0xf33f3468026cc47141671a40e55107253cb2881f'
  says: the proxy reads this implementation from its custom slot
  for:
  - evidence-3
  - proxy_of
  - upgradeable
- id: proxyowner
  call: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  fn: proxyOwner()(address)
  is: '0x9915b9023ff3213651aee223a29335c9dbafc317'
  says: the proxy owner is this address
  for:
  - upgradeable
- id: owner
  call: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  fn: owner()(address)
  is: '0x9915b9023ff3213651aee223a29335c9dbafc317'
  says: the contract owner is this address
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  fn: signer()(address)
  is: '0xeee499c5691439cd88d0419ec216d1c4bac942f7'
  says: the stored signer key is set to this address
  for:
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0xeee499c5691439cd88d0419ec216d1c4bac942f7'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: ownercode
  code: '0x9915b9023ff3213651aee223a29335c9dbafc317'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x9915b9023ff3213651aee223a29335c9dbafc317'
  min: 1
  says: the owner account has sent transactions and can act
  for:
  - action
  - evidence-2
  - justification
- id: signernonce
  nonce: '0xeee499c5691439cd88d0419ec216d1c4bac942f7'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: recover
  source: '0xf33f3468026cc47141671a40e55107253cb2881f'
  file: FiasPublicVesting.sol
  line: 1138
  has: return ECDSA.recover(digest, whitelist.signature);
  says: getSigner recovers the whitelist signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf33f3468026cc47141671a40e55107253cb2881f'
  file: FiasPublicVesting.sol
  line: 316
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: addmatch
  source: '0xf33f3468026cc47141671a40e55107253cb2881f'
  file: FiasPublicVesting.sol
  line: 1331
  has: require(getSigner(_signer) == signer, "Invalid Signer");
  says: registering an investor needs the recovered address to equal the signer
  for:
  - evidence-1
  - what
- id: withdrawmatch
  source: '0xf33f3468026cc47141671a40e55107253cb2881f'
  file: FiasPublicVesting.sol
  line: 1382
  has: require(getSigner(_signer) == signer, "Invalid Signer");
  says: withdrawing a claim needs the recovered address to equal the signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf33f3468026cc47141671a40e55107253cb2881f'
  file: FiasPublicVesting.sol
  lines:
  - 1302
  - 1304
  has: function setSigner(address _addr) public onlyOwner
  says: setSigner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownable
  source: '0xf33f3468026cc47141671a40e55107253cb2881f'
  file: FiasPublicVesting.sol
  lines:
  - 873
  - 876
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the onlyOwner check
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  file: FiasPublicVestingProxy.sol
  lines:
  - 141
  - 145
  has: function upgradeTo(address _impl)
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
- id: onlyproxyowner
  source: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  file: FiasPublicVestingProxy.sol
  lines:
  - 114
  - 117
  has: require (msg.sender == proxyOwner(), "Not Proxy owner");
  says: only the proxy owner passes the upgrade guard
  for:
  - upgradeable
- id: token
  call: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  fn: token()(address)
  is: '0x1d64231e179f074baa3f22d44a6ca3a2670b2709'
  says: the vesting token is this contract
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x1d64231e179f074baa3f22d44a6ca3a2670b2709'
  fn: symbol()(string)
  is: FIAS
  says: the vesting token's symbol is FIAS
  for:
  - evidence-3
  - what
- id: tokenbal
  call: '0x1d64231e179f074baa3f22d44a6ca3a2670b2709'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  is: 0
  says: the contract holds no FIAS at the block
  for:
  - evidence-3
  - what
- id: alloc
  call: '0xbd6202be3a7618f48b912b0f2f0e226005a81dc1'
  fn: totalAllocatedamount()(uint256)
  is: 1088614885000000000000000
  says: investors were allocated 1,088,614.885 FIAS
  for:
  - notes
- id: no1271
  bytecode: '0xf33f3468026cc47141671a40e55107253cb2881f'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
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
- who: r-bd6202be, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): FiasPublicVestingProxy is a custom proxy (proxy_of
    0xf33f3468026cc47141671a40e55107253cb2881f, upgradeable yes) whose vesting contract trusts a stored ECDSA signer
    key; the signer 0xeee499c5... has no code and nonce 0, and the owner 0x9915b902... is a live EOA (nonce 42)
    that can replace the key with setSigner. The contract''s FIAS balance is zero at block 26,438,999 while totalAllocatedamount
    is 1,088,614.885 FIAS, showing it was initialized and used; no ERC-1271 path. A signer account taking real code
    stops recovering until replaced; an EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show custom proxy implementation recovers ECDSA signer for investor and withdrawal calls, owner can setSigner, signer code-less, no ERC-1271; header proxy facts backed."
  claims: "5214592fe2176d56e2cece22d5f420ce057fd42b3d52a63bc1a63cf40656a04d"
related: []
---

## What happens

FiasPublicVesting registers investors and pays vesting claims with an ECDSA signature from its stored signer key. If the signer's account takes real code, those calls revert until the owner replaces it with setSigner; an EIP-7702 delegation keeps working. Its FIAS balance is zero.

## Evidence

- The [verified implementation](https://etherscan.io/address/0xf33f3468026cc47141671a40e55107253cb2881f#code) recovers the whitelist signature with ECDSA and requires it to equal the stored signer.
- The [owner](https://etherscan.io/address/0x9915b9023ff3213651aee223a29335c9dbafc317) can call setSigner to replace the signer key, 0xeee499c5691439cd88d0419ec216d1c4bac942f7, which has no code.
- This address is a [proxy](https://etherscan.io/address/0xbd6202be3a7618f48b912b0f2f0e226005a81dc1#code) to that implementation and holds no FIAS.

## Reviewer notes

### Mechanism

The address is a custom proxy: implementation() reads keccak256("org.smartdefi.implementation.address") and returns FiasPublicVesting at 0xf33f3468026cc47141671a40e55107253cb2881f, and the proxy delegates every other call to it. FiasPublicVesting stores the signer in address public signer. getSigner hashes the whitelist struct (userAddress, contractAddress, id, timestamp) with EIP-712 and calls ECDSA.recover(digest, signature) in whitelistChecker._verify (line 1138). That reaches ecrecover at line 316 and reverts with "ECDSA: invalid signature" when the recovered address is zero (lines 160, 317-318). addInvestorDetails (line 1331) and withdrawTokenfunction (line 1382) both require getSigner(_signer) == signer. setSigner (lines 1302-1304) is onlyOwner (lines 873-876); owner() and proxyOwner() are both 0x9915b9023ff3213651aee223a29335c9dbafc317, an EOA with code empty and nonce 42. The signer is 0xeee499c5691439cd88d0419ec216d1c4bac942f7, an EOA with no code and nonce 0, presumed live. Under EIP-8151 ecrecover returns empty when the recovered account has real code (a 7702 delegation still recovers), so a signature by the signer's account no longer recovers and both calls revert until setSigner replaces it. The FIAS balance of the proxy is zero at block 26,438,999; totalAllocatedamount is 1,088,614.885 FIAS, so the contract was used.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the only recovery is ECDSA.recover at line 1138, and the runtime code has no ERC-1271 selector.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover directly at line 316, with no gas limit set in the code.
- Ruled out: another signature-rechecked path: the whitelist signature is supplied with the same call that uses it (addInvestorDetails, withdrawTokenfunction), not checked later for another party.
- Ruled out: a direct user path: withdrawTokenfunction is the only user withdrawal and needs the signer's signature (line 1382); addInvestorsbyadmin and recoverTokens are onlyOwner.
- Ruled out: a break with nobody migrating: the dossier has no replays or failing transaction for this address, and the signer's account has no code at the block.
- Ruled out: an unused implementation or retired copy: this address is the initialized proxy (owner set, signer set, totalAllocatedamount 1,088,614.885 FIAS), not the implementation; one other address runs the same proxy code (header copies 2), and this card covers this address alone.
- Ruled out: the owner cannot act: owner() is 0x9915b9023ff3213651aee223a29335c9dbafc317, an EOA with nonce 42, so setSigner is callable.
- Ruled out: a lock that migrating causes: the owner can replace the signer with setSigner, so users' calls resume; this is a rotation notice, not funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
