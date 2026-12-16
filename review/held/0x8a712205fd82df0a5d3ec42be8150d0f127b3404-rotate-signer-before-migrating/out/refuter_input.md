# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Automator stops minting products if a maker account takes real code

Contract: CrvUSDAutomator 0x8a712205fd82df0a5d3ec42be8150d0f127b3404
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code)

Why this severity: Dormant at the block: totalSupply is 0, so mintProducts reverts; the owner can enable vaults and maker keys.

What happens: The automator mints products on a batch signature recovering to an owner-enabled maker. It is dormant: totalSupply is 0, so mintProducts reverts. A maker with real code stops recovering; a 7702 delegation still works. The owner can enable vaults and new maker keys; anyone can deposit for shares.

What the team can do: Enable a replacement maker key and disable the old one with enableMakers and disableMakers before that maker's account takes real code.

Evidence:
- The [source](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code) recovers the batch signature with ECDSA and requires the recovered address in the makers mapping.
- [enableMakers and disableMakers](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404#code) let the owner replace a maker key; the owner is a live account with a 7702 delegation.
- [The automator](https://etherscan.io/address/0x8a712205fd82df0a5d3ec42be8150d0f127b3404) is dormant: totalSupply is 0 and mintProducts divides by it; deposit is open and it holds no crvUSD or scrvUSD.

# Sentences of What happens

- what-1: The automator mints products on a batch signature recovering to an owner-enabled maker.  (checks: vault, mintcall, digest, recover, makers0)
- what-2: It is dormant: totalSupply is 0, so mintProducts reverts.  (checks: supply, divzero-src, divzero)
- what-3: A maker with real code stops recovering; a 7702 delegation still works.  (checks: recover, ozzero, makers0)
- what-4: The owner can enable vaults and new maker keys; anyone can deposit for shares.  (checks: setter, settrue, unsetter, setfalse, enable-vaults, onlyowner, owner, owner-code, owner-nonce, deposit-open)

# Other parts and their checks

- evidence-1: checks digest, recover, ozzero
- evidence-2: checks enable-src, disable-src, onlyowner-src, owner, owner-code, owner-nonce
- evidence-3: checks supply, divzero, deposit-open, crvusd, scrvusd
- justification: checks supply, divzero, recover, setter, owner, owner-code, owner-nonce
- action: checks setter, settrue, unsetter, setfalse, onlyowner, owner, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] digest: the signed digest is the XOR of each product's maker and maker signature hashes
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "line": 168, "has": "signatures = signatures ^ keccak256(abi.encodePacked(products[i].mintParams.maker, products[i].mintParams.makerSignature));"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 168-168: signatures = signatures ^ keccak256(abi.encodePacked(products[i].mintParams.maker, products[i].mintParams.makerSignature
- [ok] recover: the batch signature is recovered with ECDSA and the recovered address must be an enabled maker
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "lines": [171, 172], "has": "(address signer, ) = signatures.toEthSignedMessageHash().tryRecover(signature); require(makers[signer], \"Automator: invalid maker\");"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 171-172: (address signer, ) = signatures.toEthSignedMessageHash().tryRecover(signature); require(makers[signer], "Automator: inva
- [ok] vault: every product's vault must be owner-enabled
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "line": 160, "has": "require(vaults[products[i].vault], \"Automator: invalid vault\");"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 160-160: require(vaults[products[i].vault], "Automator: invalid vault");
- [ok] mintcall: mintProducts calls mint on each product's vault
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "lines": [161, 165], "has": "IVault(products[i].vault).mint("}
    found: contracts/vaults/CrvUSDAutomator.sol lines 161-165: IVault(products[i].vault).mint( products[i].totalCollateral, products[i].mintParams, referral );
- [ok] ozzero: a recovery that returns nothing gives the zero address in OpenZeppelin ECDSA
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [139, 142], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-142: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] makers0: the zero address is not an enabled maker at the block
    {"call": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "fn": "makers(address)(bool)", "args": ["0x0000000000000000000000000000000000000000"], "is": false}
    found: False
- [ok] setter: enableMakers is owner-only
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "lines": [246, 251], "has": "function enableMakers(address[] calldata makers_) external onlyOwner"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 246-251: function enableMakers(address[] calldata makers_) external onlyOwner { for (uint256 i = 0; i < makers_.length; i++) { ma
- [ok] settrue: enableMakers adds a maker key
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "line": 248, "has": "makers[makers_[i]] = true;"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 248-248: makers[makers_[i]] = true;
- [ok] unsetter: disableMakers is owner-only
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "lines": [253, 258], "has": "function disableMakers(address[] calldata makers_) external onlyOwner"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 253-258: function disableMakers(address[] calldata makers_) external onlyOwner { for (uint256 i = 0; i < makers_.length; i++) { m
- [ok] setfalse: disableMakers removes a maker key
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "line": 255, "has": "makers[makers_[i]] = false;"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 255-255: makers[makers_[i]] = false;
- [ok] onlyowner: only the owner passes the onlyOwner check
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "@openzeppelin/contracts/access/Ownable.sol", "line": 51, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 51-51: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] owner: the owner at the block is 0xCc19...22bd
    {"call": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "fn": "owner()(address)", "is": "0xcc19e60c86c396929e76a6a488848c9596de22bd"}
    found: 0xcc19e60c86c396929e76a6a488848c9596de22bd
- [ok] ownercode: the owner holds an EIP-7702 delegation, not real code
    {"code": "0xcc19e60c86c396929e76a6a488848c9596de22bd", "is": "delegation", "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] ownernonce: the owner has sent 2,593 transactions
    {"nonce": "0xcc19e60c86c396929e76a6a488848c9596de22bd", "is": 2593}
    found: 2593
- [ok] supply: the automator has no shares outstanding at the block
    {"call": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] collateral: totalCollateral is zero at the block
    {"call": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "fn": "totalCollateral()(uint256)", "is": 0}
    found: 0
- [ok] crvusd: the automator holds no crvUSD at the block
    {"call": "0xf939e0a03fb07f59a73314e73794be0e57ac1b4e", "fn": "balanceOf(address)(uint256)", "args": ["0x8a712205fd82df0a5d3ec42be8150d0f127b3404"], "is": 0}
    found: 0
- [ok] scrvusd: the automator holds no scrvUSD at the block
    {"call": "0x0655977feb2f289a4ab78af67bab0d17aab84367", "fn": "balanceOf(address)(uint256)", "args": ["0x8a712205fd82df0a5d3ec42be8150d0f127b3404"], "is": 0}
    found: 0
- [ok] no1271a: the ERC-1271 selector is absent from the runtime code
    {"selector": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: the legacy ERC-1271 selector is absent from the runtime code
    {"selector": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] divzero: with a maker enabled by state override and a valid batch signature, mintProducts still reverts division by zero at the block
    {"call": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "data": "0x1149ac030000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e82ed51b2b3964a6779171ee6589b1b2f5b5ebb77c1555626205d4619cb8df271a3f5c43f6b0ea3c76d852252d8a19539aa3ca2cb9fb66af3ac4dee7e846b4321c00000000000000000000000000000000000000000000000000000000000000", "override": {"0x8a712205fd82df0a5d3ec42be8150d0f127b3404": {"stateDiff": {"0x97de1e47b72f3681cfabddddef3e13a8b59ce5dd6ae1a2ee4cb8c1c9f590855c": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts_with": "0x4e487b71"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: division or modulo by zero', 'data': '0x4e487b710000000000000000000000000000000000000000000000000000000000)
- [ok] depositopen: anyone can call deposit to create shares
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "line": 108, "has": "function deposit(uint256 amount) external nonReentrant"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 108-108: function deposit(uint256 amount) external nonReentrant {
- [ok] creation: the owner's contract-creation transaction succeeded at block 21,462,602
    {"tx": "0x4792a5ba6b0ea1a421ca61f96f94f0db025cbc21254aac0bdf0217c225079e22", "ok": true}
    found: block 21,462,602, to None, succeeded
- [ok] eth0: the automator holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8a712205fd82df0a5d3ec42be8150d0f127b3404"], "is": 0}
    found: 0
- [ok] divzero-src: mintProducts divides by totalSupply at line 173, which reverts when totalSupply is zero
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "line": 173, "has": "totalPendingRedemptions * totalCollateral / totalSupply()"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 173-173: require(scrvUSD.balanceOf(address(this)) >= totalFee + totalPendingRedemptions * totalCollateral / totalSupply(), "Autom
- [ok] deposit-open: deposit is open to any caller and creates shares
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "line": 108, "has": "function deposit(uint256 amount) external nonReentrant"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 108-108: function deposit(uint256 amount) external nonReentrant {
- [ok] no1271: the ERC-1271 isValidSignature selector is absent from the runtime code
    {"selector": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271-legacy: the legacy ERC-1271 isValidSignature selector is absent from the runtime code
    {"selector": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] enable-src: enableMakers is owner-only and adds maker keys
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "lines": [246, 251], "has": "function enableMakers(address[] calldata makers_) external onlyOwner"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 246-251: function enableMakers(address[] calldata makers_) external onlyOwner { for (uint256 i = 0; i < makers_.length; i++) { ma
- [ok] disable-src: disableMakers is owner-only and removes maker keys
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "lines": [253, 258], "has": "function disableMakers(address[] calldata makers_) external onlyOwner"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 253-258: function disableMakers(address[] calldata makers_) external onlyOwner { for (uint256 i = 0; i < makers_.length; i++) { m
- [ok] enable-vaults: enableVaults is owner-only and enables product vaults
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "contracts/vaults/CrvUSDAutomator.sol", "lines": [230, 236], "has": "function enableVaults(address[] calldata vaults_) external onlyOwner"}
    found: contracts/vaults/CrvUSDAutomator.sol lines 230-236: function enableVaults(address[] calldata vaults_) external onlyOwner { for (uint256 i = 0; i < vaults_.length; i++) { va
- [ok] onlyowner-src: only the owner passes the onlyOwner check
    {"source": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "file": "@openzeppelin/contracts/access/Ownable.sol", "line": 51, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 51-51: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] owner-code: the owner holds an EIP-7702 delegation, not real code
    {"code": "0xcc19e60c86c396929e76a6a488848c9596de22bd", "is": "delegation", "bytes": 23, "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] owner-nonce: the owner has nonce 2593 at the block
    {"nonce": "0xcc19e60c86c396929e76a6a488848c9596de22bd", "is": 2593}
    found: 2593
- [ok] owner-enable: an enableMakers call from the owner succeeds at the block
    {"call": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "data": "0x7222d0b200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead", "from": "0xcc19e60c86c396929e76a6a488848c9596de22bd", "is": "0x"}
    found: 0x
- [ok] owner-disable: a disableMakers call from the owner succeeds at the block
    {"call": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "data": "0xd8d462f900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead", "from": "0xcc19e60c86c396929e76a6a488848c9596de22bd", "is": "0x"}
    found: 0x
- [ok] nonowner-enable: a non-owner call to enableMakers reverts with the Ownable reason
    {"call": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "data": "0x7222d0b200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] code: the address runs a 14,471-byte contract, not a proxy or clone
    {"code": "0x8a712205fd82df0a5d3ec42be8150d0f127b3404", "is": "contract", "bytes": 14471}
    found: contract, 14,471 bytes
