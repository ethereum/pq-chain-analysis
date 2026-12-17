# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
GRAIN holders whose accounts take real code lose permit

Contract: Grain 0xf88baf18fab7e330fa0c4f83949e23f52fececce
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The GRAIN token lets a holder approve a spender by ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its permit domain has no setter; only an admin upgrade changes it, and pausing stops transfers, not permit.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code) recovers the signer and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x12c26138b666360ab2b7a1b149df9cf6642cdfbf#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The GRAIN token lets a holder approve a spender by ECDSA-signed permit or a direct approve call.  (checks: permit-def, approve-def, permit-sel, approve-sel)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: recover, match, precompile, no-1271, no-1271-legacy)
- what-3: Its permit domain has no setter; only an admin upgrade changes it, and pausing stops transfers, not permit.  (checks: domain, upgrade-only, cooldown, pause-fn, pause-hook, pause-state)

# Other parts and their checks

- evidence-1: checks permit-def, recover, match, no-1271
- evidence-2: checks approve-def, approve-sel
- justification: checks recover, match, approve-def
- action: checks recover, approve-def
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-sel: the deployed code behind the token has the permit function
    {"selector": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-sel: the deployed code behind the token has a direct approve
    {"selector": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the deployed code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "has": "1626ba7e", "absent": true}
    found: absent in 11,481 bytes
- [ok] no-1271-legacy: the deployed code holds no legacy isValidSignature selector
    {"bytecode": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "has": "20c13b0b", "absent": true}
    found: absent in 11,481 bytes
- [ok] permit-typehash: the deployed code carries the Permit struct typehash the verified source declares
    {"bytecode": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "has": "6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 11,481 bytes
- [ok] permit-def: the whole permit body: deadline, digest, recovery, holder check, allowance; no pause gate
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "draft-ERC20PermitUpgradeable.sol", "lines": [56, 74], "has": "function permit("}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol lines 56-74: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "draft-ERC20PermitUpgradeable.sol", "line": 71, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol lines 71-71: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] match: the recovered address must be the holder
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "draft-ERC20PermitUpgradeable.sol", "line": 72, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol lines 72-72: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] precompile: the recovery calls the ecrecover precompile
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "ECDSAUpgradeable.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] approve-def: approve sets the caller's own allowance with no signature
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "ERC20Upgradeable.sol", "lines": [141, 145], "has": "function approve(address spender, uint256 amount) public virtual override returns (bool) {"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 141-145: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] domain: the permit domain separator read at this address at the block
    {"call": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0xaec1194946950fcc91c4a96356c7d9baeae4de54ca152154fc8024ab60d68c5c"}
    found: 0xaec1194946950fcc91c4a96356c7d9baeae4de54ca152154fc8024ab60d68c5c
- [ok] upgrade-only: only the admin role can authorize the code change behind the token
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "Grain.sol", "line": 103, "has": "function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {"}
    found: contracts/Grain.sol lines 103-103: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {
- [ok] cooldown: the code change also waits a cooldown before it can run
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "Grain.sol", "lines": [103, 105], "has": "cooldown not initiated or still active"}
    found: contracts/Grain.sol lines 103-105: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) { require(upgradePr
- [ok] pause-fn: the pause switch answers to the PAUSER_ROLE
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "Grain.sol", "line": 43, "has": "function pause() public onlyRole(PAUSER_ROLE) {"}
    found: contracts/Grain.sol lines 43-43: function pause() public onlyRole(PAUSER_ROLE) {
- [ok] pause-hook: the pause gate sits on the transfer hook
    {"source": "0x12c26138b666360ab2b7a1b149df9cf6642cdfbf", "file": "Grain.sol", "lines": [60, 63], "has": "whenNotPaused"}
    found: contracts/Grain.sol lines 60-63: function _beforeTokenTransfer(address from, address to, uint256 amount) internal whenNotPaused override(ERC20Upgradeable
- [ok] pause-state: the token is not paused at the block
    {"call": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] supply: 44,531,223.848418536886309338 GRAIN at 18 decimals: the token is live at this address
    {"call": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "fn": "totalSupply()(uint256)", "is": "44531223848418536886309338"}
    found: 44531223848418536886309338
- [ok] decimals: the token's decimals, which put the supply read at 44,531,223.848 GRAIN
    {"call": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] name: the token's name as read at the block
    {"call": "0xf88baf18fab7e330fa0c4f83949e23f52fececce", "fn": "name()(string)", "is": "Granary Token"}
    found: Granary Token
