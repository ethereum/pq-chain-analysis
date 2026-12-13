---
id: elx-89a8c847-signed-shortcut-lost
format: 2
title: ELX holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses permit and delegateBySig; approve and delegate still work by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89a8c847f41c0dfa6c8b88638bacca8a0b777da7'
  name: ELX
  project: elixir
  code: verified
  code_url: https://etherscan.io/address/0x24184680645f5c3ebe98b3bb5ca0d878a0511d40#code
  proxy_of: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  copies: 1
  upgradeable: 'yes'
  admin: '0x738744237b7fd97af670d9ddf54390c24263cea8'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, once their accounts take
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0x89a8c847f41c0dfa6c8b88638bacca8a0b777da7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000024184680645f5c3ebe98b3bb5ca0d878a0511d40'
  says: the proxy's EIP-1967 implementation slot holds the verified ELX implementation
  for:
  - evidence-3
  - what
- id: name
  call: '0x89a8c847f41c0dfa6c8b88638bacca8a0b777da7'
  fn: name()(string)
  is: Elixir
  says: the proxy is initialized and answers as the Elixir token
  for:
  - evidence-3
  - what
- id: supply
  call: '0x89a8c847f41c0dfa6c8b88638bacca8a0b777da7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has supply outstanding at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x89a8c847f41c0dfa6c8b88638bacca8a0b777da7'
  fn: owner()(address)
  is: '0x738744237b7fd97af670d9ddf54390c24263cea8'
  says: the owner at the block, the one account that may upgrade the token
  for:
  - notes
- id: ownerbal
  call: '0x89a8c847f41c0dfa6c8b88638bacca8a0b777da7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x738744237b7fd97af670d9ddf54390c24263cea8'
  is: '0'
  says: the owner holds none of the supply, so holders other than the owner have all of it
  for:
  - whose
- id: no1271a
  bytecode: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  has: 1626ba7e
  absent: true
  says: the implementation's code does not hold the ERC-1271 selector
  for:
  - notes
- id: no1271b
  bytecode: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  has: 0b135d3f
  absent: true
  says: the implementation's code does not hold the shifted ERC-1271 magic value either
  for:
  - notes
- id: proxy
  source: '0x89a8c847f41c0dfa6c8b88638bacca8a0b777da7'
  file: lib/openzeppelin-contracts/contracts/proxy/ERC1967/ERC1967Proxy.sol
  lines:
  - 37
  - 39
  has: return ERC1967Utils.getImplementation();
  says: the proxy delegates every call to the implementation in its EIP-1967 slot
  for:
  - evidence-3
- id: elx
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: src/ELX.sol
  lines:
  - 17
  - 24
  has: ERC20PermitUpgradeable, ERC20VotesUpgradeable,
  says: ELX inherits OpenZeppelin's upgradeable permit and votes extensions
  for:
  - notes
- id: tokeninit
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: src/ELX.sol
  lines:
  - 39
  - 47
  has: __ERC20_init("Elixir", "ELX");
  says: initialize names the token Elixir with symbol ELX and mints the supply to the first owner
  for:
  - what
- id: permit
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: deadline
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 57
  - 62
  has: if (block.timestamp > deadline) {
  says: permit has no modifier; its time limit is the deadline given in the call, and it uses the owner's next nonce
  for:
  - what
- id: permitact
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: after the signer check permit sets the owner's allowance
  for:
  - evidence-1
  - what
- id: allowance
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 308
  - 320
  has: $._allowances[owner][spender] = value;
  says: _approve refuses a zero owner or spender and has no other guard before it writes the allowance
  for:
  - what
- id: approve
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegsig
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 176
  - 181
  has: address signer = ECDSA.recover( _hashTypedDataV4(keccak256(abi.encode(DELEGATION_TYPEHASH, delegatee, nonce,
    expiry))),
  says: delegateBySig recovers the signer of the delegation with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: delegact
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 182
  - 183
  has: _useCheckedNonce(signer, nonce); _delegate(signer, delegatee);
  says: delegateBySig checks the signer's nonce and delegates the signer's votes
  for:
  - evidence-2
  - what
- id: expiry
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 172
  - 175
  has: if (block.timestamp > expiry) {
  says: delegateBySig has no modifier; its time limit is the expiry given in the call
  for:
  - what
- id: delegate
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 160
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the built-in ecrecover, with no fixed gas amount and no ERC-1271 branch
  for:
  - what
- id: zero
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 145
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns the zero address is an invalid signature, which recover turns into a revert
  for:
  - what
- id: domain
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/EIP712Upgradeable.sol
  lines:
  - 89
  - 91
  has: block.chainid, address(this)));
  says: the EIP-712 domain is built with the address the code runs at, here the proxy
  for:
  - notes
- id: authorize
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: src/ELX.sol
  line: 76
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: an upgrade is authorised for the owner alone
  for:
  - notes
- id: uups
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/UUPSUpgradeable.sol
  lines:
  - 92
  - 95
  has: _authorizeUpgrade(newImplementation); _upgradeToAndCallUUPS(newImplementation, data);
  says: upgradeToAndCall, called through the proxy, replaces the implementation after the owner check
  for:
  - notes
- id: team
  source: '0x24184680645f5c3ebe98b3bb5ca0d878a0511d40'
  file: src/ELX.sol
  lines:
  - 14
  - 16
  has: '@author The Elixir Team'
  says: the verified source names the Elixir team as the token's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-89a8c847, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Elixir ELX token proxy: permit and delegateBySig are OpenZeppelin 5.0''s, ECDSA only, for the
    holder''s own allowance and votes; approve and delegate stay by a direct call; no pause or cap, so both signed
    paths are live at the block. PQ-19 INFORMATIONAL: a holder loses the signed paths only by moving its own account
    to real code. Fix: tell holders to use the direct calls. The team name rests on the verified source''s author
    line. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA and act for the signer (ERC20PermitUpgradeable 66-71, VotesUpgradeable 165-184); approve and delegate stay; no ERC-1271; stated live, no pause or cap"
  claims: "5cb4ae3d7f97b5943c4d6d8b98689e744a9c64291b78c64e6d6a6a1c51e562c5"
related: []
---

## What happens

ELX holders can approve a spender by an ECDSA permit and delegate votes by an ECDSA signature. Both signed paths are live, with no pause or cap on them. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and delegate still work by direct call.

## Evidence

- [permit](https://etherscan.io/address/0x24184680645f5c3ebe98b3bb5ca0d878a0511d40#code) approves only if the ECDSA signer equals the owner named in the call; approve needs no signature.
- [delegateBySig](https://etherscan.io/address/0x24184680645f5c3ebe98b3bb5ca0d878a0511d40#code) delegates the votes of the ECDSA signer; delegate does the same for the caller.
- The [proxy](https://etherscan.io/address/0x89a8c847f41c0dfa6c8b88638bacca8a0b777da7#code) runs this code with its own state: it is the initialized Elixir token, with supply outstanding.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin 5.0 ERC1967Proxy; it delegates every call to the implementation in the EIP-1967 slot (ERC1967Proxy.sol 37-39), at the block ELX 0x24184680645f5c3ebe98b3bb5ca0d878a0511d40. ELX (src/ELX.sol 17-24) inherits ERC20PermitUpgradeable and ERC20VotesUpgradeable. permit (ERC20PermitUpgradeable.sol 49-72) checks the caller-given deadline, hashes the Permit struct with the owner's next nonce, recovers with ECDSA.recover (66), reverts unless the signer equals owner (67-69), then calls _approve (71). delegateBySig (VotesUpgradeable.sol 165-184) checks the caller-given expiry, recovers the signer, checks its nonce and delegates its votes. ECDSA.recover (ECDSA.sol 142-145) calls the built-in ecrecover, all gas forwarded, and reverts on a zero result, so under EIP-8151 both revert for a holder whose account has real code. No pause, cap, phase or allow-list is on either path; the sources hold no isValidSignature. approve (ERC20Upgradeable.sol 155-159) and delegate (VotesUpgradeable.sol 157-160) do the same acts for msg.sender. State at the block, read through the proxy: name Elixir, totalSupply 1,000,000,000 ELX (18 decimals), of which the owner holds none. Upgrade path: upgradeToAndCall through the proxy (UUPSUpgradeable.sol 92-95), gated by _authorizeUpgrade onlyOwner (ELX.sol 76); owner() is 0x738744237b7fd97af670d9ddf54390c24263cea8, whose code was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: no isValidSignature in the implementation's or the proxy's sources; the implementation's code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: an unused implementation: this row is the proxy; through it name() is Elixir and totalSupply() is 1,000,000,000 ELX at the block.
- Ruled out: other code at this address: the EIP-1967 slot holds 0x24184680, the verified ELX whose lines are cited.
- Ruled out: a closed or dormant signed path: permit and delegateBySig have no modifier; their guards are the signer's own deadline or expiry and nonce, and _approve refuses only a zero owner or spender.
- Ruled out: no direct call for the same act: approve and delegate act for msg.sender with no signature.
- Ruled out: a signature another party holds and the contract checks later: both functions act in the same call on the signer's own allowance or votes.
- Ruled out: a fixed gas amount: ECDSA.sol line 142 uses Solidity's ecrecover, which forwards all gas.
- Ruled out: something failing with nobody migrating: the row was added in review and its dossier has no replay or use table, so none was read; this rests on the code forwarding all gas.
- Ruled out: the owner holding the whole supply (ELX.sol line 46 mints it to the first owner): balanceOf(owner) is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
