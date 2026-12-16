# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
ProjectSale signer must rotate its key before moving to real code

Contract: ProjectSale 0x86b6ae1c53e737bb34ea3f275dcb750fd892e635 · project finceptor
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code)

Why this severity: Nothing breaks unless the signer moves its account to real code, and its admin can replace the key first.

What happens: The register and deposit functions need an ECDSA signature from a signer-role account. If that signer takes real code, its signatures fail and both calls revert until a new key gets the role; an EIP-7702 delegation still works. The sale ended in September 2025 and is sold out; admins can reopen it.

What the team can do: Grant the signer role to a new key and revoke the old one before moving the signer account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code) recovers each register and deposit signature with ECDSA and checks the signer role.
- [`grantRole` and `revokeRole`](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code) let the role's admin replace the signer; the admin can also set new sale times and raise the cap.
- The [sale rounds](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635) ran from 12 to 23 September 2025 and the sale is sold out, with 72 participants.

# Sentences of What happens

- what-1: The register and deposit functions need an ECDSA signature from a signer-role account.  (checks: recover, role, register, deposit)
- what-2: If that signer takes real code, its signatures fail and both calls revert until a new key gets the role; an EIP-7702 delegation still works.  (checks: ecrecover, empty, invalid, recover, role, grant, roleadmin)
- what-3: The sale ended in September 2025 and is sold out; admins can reopen it.  (checks: saletimes, sold, capvalue, times, cap, init, status, notfinal)

# Other parts and their checks

- evidence-1: checks recover, role, register, deposit
- evidence-2: checks grant, revoke, roleadmin, times, cap
- evidence-3: checks saletimes, sold, capvalue, participants
- justification: checks recover, role, grant, revoke, roleadmin
- action: checks grant, revoke, roleadmin, adminrole, signerrole
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "finceptor"}

# The author's checks, as run

- [ok] recover: verify recovers the signer from the signature with ECDSA
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 696, "has": "address signer = ECDSA.recover(digest, _signature);"}
    found: contracts/projectSale/ProjectSale.sol lines 696-696: address signer = ECDSA.recover(digest, _signature);
- [ok] role: verify requires the recovered address to hold the signer role
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 697, "has": "return hasRole(SIGNER, signer);"}
    found: contracts/projectSale/ProjectSale.sol lines 697-697: return hasRole(SIGNER, signer);
- [ok] register: register requires a valid signer signature
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 348, "has": "require(verify(msg.sender, _timestamp, _signature), \"ProjectSalePro: Invalid signature\");"}
    found: contracts/projectSale/ProjectSale.sol lines 348-348: require(verify(msg.sender, _timestamp, _signature), "ProjectSalePro: Invalid signature");
- [ok] deposit: deposit requires a valid signer signature
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 413, "has": "require(verify(msg.sender, _timestamp, _signature), \"ProjectSalePro: Invalid signature\");"}
    found: contracts/projectSale/ProjectSale.sol lines 413-413: require(verify(msg.sender, _timestamp, _signature), "ProjectSalePro: Invalid signature");
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] empty: an empty recovery result is treated as an invalid signature
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 140, "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 140-140: if (signer == address(0)) {
- [ok] invalid: an invalid recovery reverts the call
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] grant: grantRole lets the role's admin add a member
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 145, "has": "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 145-145: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] revoke: revokeRole lets the role's admin remove a member
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 160, "has": "function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 160-160: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] renounce: a signer can renounce its own role without migrating
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "@openzeppelin/contracts/access/AccessControl.sol", "line": 181, "has": "require(account == _msgSender(), \"AccessControl: can only renounce roles for self\");"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 181-181: require(account == _msgSender(), "AccessControl: can only renounce roles for self");
- [ok] roleadmin: the signer role's admin is the default admin role
    {"call": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] adminrole: the constructor grants the default admin role to the deployer
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 210, "has": "_grantRole(DEFAULT_ADMIN_ROLE, msg.sender);"}
    found: contracts/projectSale/ProjectSale.sol lines 210-210: _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
- [ok] signerrole: the constructor grants the signer role to the deployer
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 211, "has": "_grantRole(SIGNER, msg.sender);"}
    found: contracts/projectSale/ProjectSale.sol lines 211-211: _grantRole(SIGNER, msg.sender);
- [ok] times: updateTimes is admin-only and sets new sale times
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "lines": [289, 304], "has": "function updateTimes(SaleTimes memory _saleTimes) external onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: contracts/projectSale/ProjectSale.sol lines 289-304: function updateTimes(SaleTimes memory _saleTimes) external onlyRole(DEFAULT_ADMIN_ROLE) { require(_saleStatus == SaleSta
- [ok] status: updateTimes requires the sale to be not finalized
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 290, "has": "require(_saleStatus == SaleStatus.NOT_FINALIZED, \"ProjectSale: sale is finalized\");"}
    found: contracts/projectSale/ProjectSale.sol lines 290-290: require(_saleStatus == SaleStatus.NOT_FINALIZED, "ProjectSale: sale is finalized");
- [ok] notfinal: storage slot 6 packs sale status 0 (not finalized), fees 0 and the allocation provider
    {"storage": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "slot": 6, "is": "0x000000000000008bf3ecc90b9c9456ed2dd0ba15d1c1f4ae9efcb30000000000"}
    found: 0x000000000000008bf3ecc90b9c9456ed2dd0ba15d1c1f4ae9efcb30000000000
- [ok] init: the constructor sets the sale status to not finalized
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 200, "has": "_saleStatus = SaleStatus.NOT_FINALIZED;"}
    found: contracts/projectSale/ProjectSale.sol lines 200-200: _saleStatus = SaleStatus.NOT_FINALIZED;
- [ok] cap: setSaleCap is admin-only and changes the sale cap
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "lines": [214, 216], "has": "function setSaleCap(uint256 _totalSaleValueCap) external onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: contracts/projectSale/ProjectSale.sol lines 214-216: function setSaleCap(uint256 _totalSaleValueCap) external onlyRole(DEFAULT_ADMIN_ROLE) { saleDetails.totalSaleValueCap = 
- [ok] saletimes: the sale rounds ran from 12 to 23 September 2025
    {"call": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "fn": "saleTimes()(uint256,uint256,uint256,uint256,uint256,uint256)", "is": [1757682000, 1758286800, 1758459600, 1758546000, 1758549600, 1758636000]}
    found: 1757682000, 1758286800, 1758459600, 1758546000, 1758549600, 1758636000
- [ok] sold: the total sale value is 199,999,996,000
    {"call": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "fn": "totalSaleValue()(uint256)", "is": 199999996000}
    found: 199999996000
- [ok] capvalue: the sale cap is 199,999,996,000, equal to the sale value
    {"call": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "fn": "totalSaleValueCap()(uint256)", "is": 199999996000}
    found: 199999996000
- [ok] participants: 72 addresses registered for the sale
    {"call": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "fn": "participantCount()(uint256)", "is": 72}
    found: 72
- [ok] paused: the contract is not paused at the block
    {"call": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] team: the verified source names Finceptor as the contract's author
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 19, "has": "@author Finceptor"}
    found: contracts/projectSale/ProjectSale.sol lines 19-19: * @author Finceptor
- [ok] directdeposit: deposit sends the USD token from the depositor to the sale claim address
    {"source": "0x86b6ae1c53e737bb34ea3f275dcb750fd892e635", "file": "contracts/projectSale/ProjectSale.sol", "line": 459, "has": "usdToken.safeTransferFrom(msg.sender, saleClaimAddress, _amount);"}
    found: contracts/projectSale/ProjectSale.sol lines 459-459: usdToken.safeTransferFrom(msg.sender, saleClaimAddress, _amount);
