---
id: eur0-3c89cd18-signed-shortcut-lost
format: 2
title: EUR0 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost, and only once a holder's account takes real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  name: Eur0
  project: usual
  code: verified
  code_url: https://etherscan.io/address/0xc3b20caff0bd32c8835659f0c48e0ed341d2016d#code
  proxy_of: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd0fae00123a2e778c078c2691c6cb81a9db08577'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call instead of signing a permit once their accounts take real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  says: the proxy's EIP-1967 implementation slot holds the Eur0 code's address
  for:
  - what
- id: symbol
  call: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  fn: symbol()(string)
  is: EUR0
  says: the token at this address is initialized and its symbol is EUR0
  for:
  - evidence-3
  - what
- id: supply
  call: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  fn: totalSupply()(uint256)
  is: '191548855877237163248268'
  says: the supply at this address is 191,548.86 EUR0 at 18 decimals, so the token is in use here
  for:
  - evidence-3
- id: paused
  call: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: adminowner
  call: '0xd0fae00123a2e778c078c2691c6cb81a9db08577'
  fn: owner()(address)
  is: '0x68bffb0fcd08aa9967297a63e5dee4767f44cae1'
  says: the ProxyAdmin's owner, who can upgrade the token, is the address the source names
  for:
  - notes
- id: adminimm
  bytecode: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  has: d0fae00123a2e778c078c2691c6cb81a9db08577
  says: the proxy's code holds this ProxyAdmin address as its fixed admin
  for:
  - notes
- id: no-1271
  bytecode: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: recover
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of its EIP-712 hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: setallow
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: after the match permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: deadline
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 58
  - 60
  has: if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); }
  says: the only time guard of permit is the deadline the caller passes
  for:
  - notes
- id: nonce
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 62
  has: _useNonce(owner)
  says: the signed message carries the owner's next nonce, which permit uses up
  for:
  - notes
- id: ecrecover
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile and nothing else
  for:
  - evidence-1
  - what
- id: norecover
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 145
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that returns no address is an invalid signature, which recover reverts on
  for:
  - what
- id: ozversion
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.0.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 5.0.0
  for:
  - notes
- id: permitversion
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/extensions/ERC20Permit.sol)
  says: the permit extension is OpenZeppelin 5.0.0, which uses ECDSA.recover directly
  for:
  - notes
- id: approve
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approvebody
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 308
  - 320
  has: $._allowances[owner][spender] = value;
  says: _approve, which permit and approve share, writes the allowance and reads no pause flag
  for:
  - evidence-2
- id: decimals
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 103
  - 105
  has: return 18;
  says: the token has 18 decimals
  for:
  - evidence-3
- id: pausegate
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PausableUpgradeable.sol
  line: 37
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: only balance updates check pause, not approvals
  for:
  - notes
- id: blacklistgate
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: src/token/Eur0.sol
  lines:
  - 184
  - 194
  has: if ($.isBlacklisted[from] || $.isBlacklisted[to]) {
  says: the blacklist is checked in _update, on balance updates only
  for:
  - notes
- id: pauserole
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: src/token/Eur0.sol
  lines:
  - 111
  - 122
  has: $.registryAccess.onlyMatchingRole(UNPAUSING_CONTRACTS_ROLE);
  says: pause and unpause are gated by roles in the registry access contract
  for:
  - notes
- id: noinit
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: src/token/Eur0.sol
  lines:
  - 73
  - 75
  has: _disableInitializers();
  says: the implementation's constructor disables its own initializers
  for:
  - notes
- id: eur0name
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: src/token/Eur0.sol
  line: 42
  has: Manages the EUR0 token
  says: the verified source says this code manages the EUR0 token
  for:
  - what
- id: team
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: src/token/Eur0.sol
  line: 44
  has: Usual Tech team
  says: the verified source names the Usual team as its author
  for:
  - project
- id: proxygate
  source: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/TransparentUpgradeableProxy.sol
  lines:
  - 93
  - 103
  has: if (msg.sender == _proxyAdmin()) {
  says: only the proxy's admin reaches the upgrade and every other caller is forwarded to the code
  for:
  - notes
- id: adminfixed
  source: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/TransparentUpgradeableProxy.sol
  lines:
  - 77
  - 81
  has: _admin = address(new ProxyAdmin(initialOwner));
  says: the proxy's constructor deploys its own ProxyAdmin and fixes it as the admin
  for:
  - notes
- id: upgradefn
  source: '0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/ProxyAdmin.sol
  lines:
  - 38
  - 44
  has: ) public payable virtual onlyOwner {
  says: the ProxyAdmin's upgradeAndCall can be called by its owner only
  for:
  - notes
- id: ownername
  source: '0xc3b20caff0bd32c8835659f0c48e0ed341d2016d'
  file: src/constants.sol
  line: 70
  has: address constant USUAL_PROXY_ADMIN_MAINNET = 0x68bFFB0fcD08AA9967297A63E5DEE4767f44cae1;
  says: the source names 0x68bffb0f the Usual proxy admin on mainnet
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
- who: r-3c89cd18, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EUR0 token proxy: permit (OpenZeppelin 5.0) is ECDSA only and must recover to the holder; approve
    by a direct call stays; neither reads a flag, window or cap, and the token is not paused at the block, so permit
    is live. PQ-19 INFORMATIONAL: a holder loses permit only by moving its own account to real code. Fix: tell holders
    to approve by a direct call. The team name rests on the verified source naming the Usual proxy admin. No correction
    by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must match the owner (ERC20PermitUpgradeable 66), approve stays; no ERC-1271 in source or code; stated live: permit reads no flag, token not paused at the block"
  claims: "1be959ea476cd11f0f53a8ef20883c7bce768dfb20870cd1c937e9ec7eb6b49a"
related: []
---

## What happens

EUR0 lets a holder set a spender's allowance by a direct approve call or by a signed permit, which it recovers with ECDSA and compares with the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xc3b20caff0bd32c8835659f0c48e0ed341d2016d#code) recovers the signature with ECDSA, requires it to match the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0xc3b20caff0bd32c8835659f0c48e0ed341d2016d#code) sets the same allowance for the caller with no signature.
- [The token](https://etherscan.io/address/0x3c89cd1884e7bef73ca3ef08d2ef6ec338fd8e49#readProxyContract) is not paused and has a supply of about 191,549 EUR0.

## Reviewer notes

### Mechanism

The proxy (OpenZeppelin 5.0 TransparentUpgradeableProxy) delegates to Eur0, an ERC-20 with OpenZeppelin 5.0's ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol 49-72) checks the deadline the caller passes, uses the owner's nonce, recovers the EIP-712 hash with ECDSA.recover, which calls ecrecover (ECDSA.sol 142) with all remaining gas and treats the zero address as an invalid signature (143-145), and requires the result to equal owner before _approve. approve (ERC20Upgradeable.sol 155-159) sets the same allowance for msg.sender. Neither checks pause or the blacklist: only _update does (Eur0.sol 184-194, ERC20PausableUpgradeable.sol 37), so spending an allowance by transferFrom needs the token unpaused; paused() is false at the block. pause() needs PAUSING_CONTRACTS_ROLE and unpause() UNPAUSING_CONTRACTS_ROLE in the registry access contract (Eur0.sol 111-122). The signed path is live at the block: its only guards are the deadline and the nonce, which no setter changes. Only the proxy's admin, the ProxyAdmin 0xd0fae001 fixed in the proxy's code, reaches the upgrade (TransparentUpgradeableProxy.sol 93-103); its upgradeAndCall is owner-only (ProxyAdmin.sol 38-44), and its owner is 0x68bffb0f, which the source names the Usual proxy admin (constants.sol 70).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation's source has no isValidSignature, its code holds none of 1626ba7e, 0b135d3f and 20c13b0b, and OpenZeppelin 5.0's ECDSA.recover only calls ecrecover (ECDSA.sol 142).
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity built-in, which forwards all gas, so nothing fails with nobody migrating.
- Ruled out: another signed function: permit holds the only recovery in the implementation's source (ERC20PermitUpgradeable.sol 66); mint, burn, pause and blacklist check a role of the caller.
- Ruled out: a closed path: permit and approve read no flag, window or cap, and pause stops only balance updates; paused() is false at the block.
- Ruled out: the implementation 0xc3b20caf used alone: its constructor disables its initializers (Eur0.sol 73-75); the token in use is this proxy, whose symbol() is EUR0 and whose supply is 191,548.86 EUR0.
- Ruled out: a real transaction that fails under the change with nobody migrating: this row was added in review and its dossier lists no replay and no traced transaction, so none is cited and the evidence is the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
