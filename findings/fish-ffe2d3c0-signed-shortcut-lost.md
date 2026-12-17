---
id: fish-ffe2d3c0-signed-shortcut-lost
format: 2
title: FISH holders lose gasless approvals and delegation once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Accounts with real code lose permit and signed delegation; direct approve and delegate still work,
  so nothing locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffe2d3c06c5b1421df681a32d60366523603e52f'
  name: FISH
  project: p00ls
  code: verified
  code_url: https://etherscan.io/address/0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2#code
  proxy_of: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1711390da958a837c63b54a648b1e7c22360642f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve or delegate directly, or have a signed permit or delegation submitted, before
  their accounts take real code.
evidence_level: source
checks:
- id: proxy-beacon
  bytecode: '0xffe2d3c06c5b1421df681a32d60366523603e52f'
  has: 23b0c2381075df4002bc6d3b9baf52ab0acb1e9b
  says: the proxy code holds the beacon address 0x23b0c2381075df4002bc6d3b9baf52ab0acb1e9b
  for:
  - evidence-3
  - proxy_of
- id: beacon-impl
  call: '0x23b0c2381075df4002bc6d3b9baf52ab0acb1e9b'
  fn: implementation()(address)
  is: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  says: the beacon returns 0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2 as the implementation
  for:
  - evidence-3
  - proxy_of
- id: beacon-owner
  call: '0x23b0c2381075df4002bc6d3b9baf52ab0acb1e9b'
  fn: owner()(address)
  is: '0x7335dB10622eeCdEFfAdAee7F2454e37aedf7002'
  says: the beacon owner is 0x7335dB10622eeCdEFfAdAee7F2454e37aedf7002
  for:
  - upgradeable
- id: beacon-upgrade
  call: '0x23b0c2381075df4002bc6d3b9baf52ab0acb1e9b'
  fn: upgradeTo(address)()
  args:
  - '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  from: '0x7335dB10622eeCdEFfAdAee7F2454e37aedf7002'
  is: null
  says: a call from the beacon owner to upgradeTo succeeds, so the owner can replace the implementation
  for:
  - upgradeable
- id: beacon-source
  source: '0x23b0c2381075df4002bc6d3b9baf52ab0acb1e9b'
  file: contracts/utils/Beacon.sol
  lines:
  - 23
  - 25
  has: function upgradeTo(address newImplementation) public onlyOwner
  says: upgradeTo on the beacon is restricted to the beacon owner
  for:
  - upgradeable
- id: token-name
  call: '0xffe2d3c06c5b1421df681a32d60366523603e52f'
  fn: name()(string)
  is: FISH
  says: the token at this address answers name FISH
  for:
  - name
  - what
- id: token-supply
  call: '0xffe2d3c06c5b1421df681a32d60366523603e52f'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: the token has a non-zero total supply at the block
  for:
  - notes
- id: permit-recover
  source: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 62
  - 63
  has: 'address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid
    signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: _approve(owner, spender, value);
  says: permit sets the allowance of the owner named in the signature
  for:
  - evidence-1
  - what
- id: ecdsa-precompile
  source: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: direct-approve
  source: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount); return true; }
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-sig
  source: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 139
  - 155
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce"); _delegate(signer, delegatee);'
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - justification
  - what
- id: direct-delegate
  source: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 134
  has: function delegate(address delegatee) public virtual override { _delegate(_msgSender(), delegatee); }
  says: delegate delegates the caller's own votes directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc20
  source: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 36
  has: contract ERC20Upgradeable is Initializable, ContextUpgradeable, IERC20Upgradeable, IERC20MetadataUpgradeable
  says: the token implements the ERC-20 interface
  for:
  - what
- id: no-erc1271
  bytecode: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  has: '0x1626ba7e'
  absent: true
  says: the implementation bytecode contains no ERC-1271 selector
  for:
  - notes
- id: team
  source: '0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2'
  file: contracts/tokens/P00lsTokenCreator.sol
  lines:
  - 10
  - 11
  has: '@custom:security-contact security@p00ls.com contract P00lsTokenCreator'
  says: the verified source names P00ls as the project team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ffe2d3c0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''or to sign before moving their accounts to real code'' does not keep the signed path,
    because ECDSAUpgradeable.recover runs when permit or delegateBySig executes (draft-ERC20PermitUpgradeable.sol
    line 62; ERC20VotesUpgradeable.sol line 148), so a permit or delegation signed before the move but submitted
    after it reverts; the action should say to have the permit or delegation submitted, or call approve or delegate
    directly, before the account takes real code. (the card was edited after this answer)'
- who: reader-154, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FISH BeaconProxy: permit and delegateBySig recover with ECDSA (draft-ERC20PermitUpgradeable 62-63;
    ERC20VotesUpgradeable 139-155), while approve and delegate act for the caller (ERC20Upgradeable 141-145; ERC20VotesUpgradeable
    132-134). No ERC-1271 selector; name FISH, supply 10,000,000,000e18. Re-rated LOW to INFORMATIONAL (PQ-19).
    Refuter agreed on all but the action; corrected it to say to call approve or delegate directly, or have a signed
    permit or delegation submitted, before the account takes real code.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: FISH is a BeaconProxy running P00lsTokenCreator; permit and delegateBySig recover with ECDSA, while direct approve and delegate act for the caller; no ERC-1271 selector is present and the token has supply."
  claims: "57fc4810de064fb45f396743c2a92d50b9487b88e8f3015bdba957f7c6174218"
related: []
---

## What happens

FISH is an ERC-20 token whose holder can set an allowance or delegate with an off-chain signature. Calling approve or delegate directly does the same. Under EIP-8151 a holder whose account has real code loses the signed paths but keeps the direct calls; an EIP-7702 delegation still works.

## Evidence

- The verified [permit](https://etherscan.io/address/0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2#code) recovers the signer with ECDSA, requires it to equal the owner, and sets the allowance.
- The token's direct [approve](https://etherscan.io/address/0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2#code) sets the caller's allowance with no signature, and delegate does the same for votes.
- This address is a [BeaconProxy](https://etherscan.io/address/0xffe2d3c06c5b1421df681a32d60366523603e52f#code) whose beacon returns that implementation.

## Reviewer notes

### Mechanism

The address is a BeaconProxy (OpenZeppelin Proxy.sol) that delegatecalls the implementation its beacon returns: beacon 0x23b0c2381075df4002bc6d3b9baf52ab0acb1e9b implementation() is 0x88c3e2ac77fcd790ffc2cbb0f10f20776851e2e2 (P00lsTokenCreator). permit (draft-ERC20PermitUpgradeable.sol lines 47-66) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover (ECDSAUpgradeable.sol line 169, the ecrecover precompile), requires signer == owner (line 63) and calls _approve(owner, spender, value). EIP-8151 makes ecrecover return nothing for an account with real code, so permit reverts for a holder whose account has real code; a 7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 141-145) sets the caller's allowance directly and delegate (ERC20VotesUpgradeable.sol lines 132-134) delegates the caller's own votes, beside delegateBySig (lines 139-156) which recovers the signer the same way. The beacon's owner can call upgradeTo (Beacon.sol lines 23-29). The token has a non-zero supply and answers name FISH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: no source file calls isValidSignature, and the implementation bytecode holds no ERC-1271 selector (no-erc1271).
- Ruled out: Not a fixed-gas recovery: the source calls Solidity ecrecover, which forwards all gas; the dossier has no replay and no fixed gas operand (ecdsa-precompile).
- Ruled out: Not a signature re-checked later after another party relied on it: permit and delegateBySig check the signature in the same call that uses it (permit-recover, delegate-sig).
- Ruled out: The act is not locked: approve and delegate need no signature and set the same state for the caller, so this is not a one-way exit (direct-approve, direct-delegate).
- Ruled out: In use: the proxy answers name FISH and a non-zero total supply at the block, so this is not an unused implementation (token-name, token-supply).
- Ruled out: The implementation is shared by other P00ls tokens; this card covers 0xffe2d3c06c5b1421df681a32d60366523603e52f alone. Its beacon owner 0x7335dB10622eeCdEFfAdAee7F2454e37aedf7002 can replace the implementation with upgradeTo, which does not change the notice (beacon-upgrade).
- Ruled out: The dossier has no scan or replay leads; the finding rests on verified source at block 26,438,999. The scaffold read value $0 (0 ETH, no priced tokens); the card makes no claim that the contract holds nothing or that any path is its only exit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
