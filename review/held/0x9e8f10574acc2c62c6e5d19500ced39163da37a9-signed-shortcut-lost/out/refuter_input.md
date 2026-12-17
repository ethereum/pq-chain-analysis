# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY-weETHs permit stops for holders whose accounts take real code

Contract: PendleWEEthsSY 0x9e8f10574acc2c62c6e5d19500ced39163da37a9
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code)

Why this severity: Only the signed approval stops, and only for a holder that takes real code; the direct approve still works.

What happens: SY-weETHs lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. The token is not paused, and permit and approve carry no pause or owner gate.

What the team can do: Tell share holders to call approve directly, not permit, once their account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x772079c143d9ef931a6df44963bfc37190b3400a#code) sets the caller's own allowance with no signature.

# Sentences of What happens

- what-1: SY-weETHs lets a holder approve a spender by ECDSA-signed permit or by calling approve.  (checks: permit-selector, permit-recover, approve-direct)
- what-2: A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working.  (checks: permit-owner, ecdsa-recover, approve-direct)
- what-3: The token is not paused, and permit and approve carry no pause or owner gate.  (checks: not-paused, permit-open, transfer-gate)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-owner, permit-approve
- evidence-2: checks approve-direct
- justification: checks permit-owner, approve-direct
- action: checks approve-direct, permit-owner
- whose (users): checks mint-to, burn-from, backing, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-selector: the code that runs has the permit function
    {"selector": "0x772079c143d9ef931a6df44963bfc37190b3400a", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-selector: the code has a direct approve function
    {"selector": "0x772079c143d9ef931a6df44963bfc37190b3400a", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-recover: permit recovers the signer with ECDSA
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 51, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 51-51: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-owner: the recovered address must equal the owner named in the call
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 52, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 52-52: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] permit-approve: a valid permit sets the owner's allowance for the spender
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 54, "has": "_approve(owner, spender, value);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 54-54: _approve(owner, spender, value);
- [ok] permit-open: permit carries no modifier, so no pause, owner or window gate stops it
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "lines": [36, 44], "has": ") public virtual override {"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 36-44: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] ecdsa-recover: the recovery is the ecrecover precompile; a zero result is an error that reverts
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-throws: the library reverts when the recovery gives no address back
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] approve-direct: approve sets the caller's own allowance with no signature
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol", "lines": [144, 146], "has": "address owner = _msgSender(); _approve(owner, spender, amount);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol lines 144-146: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
- [ok] no-1271: the code that runs holds no final ERC-1271 selector
    {"selector": "0x772079c143d9ef931a6df44963bfc37190b3400a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: it holds no legacy isValidSignature selector either
    {"selector": "0x772079c143d9ef931a6df44963bfc37190b3400a", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] pause-owner: only the token's owner can pause it
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol", "lines": [171, 173], "has": "function pause() external onlyOwner {"}
    found: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol lines 171-173: function pause() external onlyOwner { _pause(); }
- [ok] transfer-gate: the pause gates only token movements, not approve or permit
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol", "line": 179, "has": "function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}"}
    found: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol lines 179-179: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
- [ok] domain-init: the permit domain's name and version are set once at initialization, from the token's name and version 1
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol", "lines": [28, 31], "has": "__EIP712_init(name_, \"1\");"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol lines 28-31: function __ERC20PermitUpg_init(string memory name_, string memory symbol_) internal onlyInitializing { __ERC20Upg_init(n
- [ok] domain-fixed: the library's note: these domain parameters cannot be changed except through a contract upgrade
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol", "lines": [56, 57], "has": "cannot be changed except through"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol lines 56-57: * NOTE: These parameters cannot be changed except through a xref:learn::upgrading-smart-contracts.adoc[smart * contract 
- [ok] mint-to: deposit mints shares to the receiver the depositor names
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol", "line": 61, "has": "_mint(receiver, amountSharesOut);"}
    found: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol lines 61-61: _mint(receiver, amountSharesOut);
- [ok] burn-from: redeem burns the caller's own shares
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol", "line": 81, "has": "_burn(msg.sender, amountSharesToRedeem);"}
    found: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol lines 81-81: _burn(msg.sender, amountSharesToRedeem);
- [ok] weeths-const: the token's yield token constant is the Super Symbiotic LRT weETHs
    {"source": "0x772079c143d9ef931a6df44963bfc37190b3400a", "file": "contracts/pendle/contracts/core/StandardizedYield/implementations/EtherFi/PendleWEEthsSY.sol", "line": 15, "has": "address public constant weETHs = 0x917ceE801a67f933F2e6b33fC0cD1ED2d5909D88;"}
    found: contracts/pendle/contracts/core/StandardizedYield/implementations/EtherFi/PendleWEEthsSY.sol lines 15-15: address public constant weETHs = 0x917ceE801a67f933F2e6b33fC0cD1ED2d5909D88;
- [ok] name: the token's name at the block, which the permit domain carries
    {"call": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "fn": "name()(string)", "is": "SY Super Symbiotic LRT"}
    found: SY Super Symbiotic LRT
- [ok] yield-token: the token's yield token at the block
    {"call": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "fn": "yieldToken()(address)", "is": "0x917cee801a67f933f2e6b33fc0cd1ed2d5909d88"}
    found: 0x917cee801a67f933f2e6b33fc0cd1ed2d5909d88
- [ok] not-paused: the token is not paused at the block
    {"call": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] owner: the token's owner, who holds the pause, at the block
    {"call": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "fn": "owner()(address)", "is": "0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e"}
    found: 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e
- [ok] owner-contract: the owner that holds the pause is a contract at the block
    {"code": "0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e", "is": "contract"}
    found: contract, 170 bytes
- [ok] supply: shares are outstanding at the block, so holders exist and the address is in use
    {"call": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "fn": "totalSupply()(uint256)", "is": 8911412962089722229}
    found: 8911412962089722229
- [ok] backing: the weETHs held equals the shares outstanding: it backs the holders' shares
    {"call": "0x917cee801a67f933f2e6b33fc0cd1ed2d5909d88", "fn": "balanceOf(address)(uint256)", "args": ["0x9e8f10574acc2c62c6e5d19500ced39163da37a9"], "is": 8911412962089722229}
    found: 8911412962089722229
- [ok] impl-slot: the proxy's implementation slot names the code cited
    {"storage": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x772079c143d9ef931a6df44963bfc37190b3400a"}
    found: 0x000000000000000000000000772079c143d9ef931a6df44963bfc37190b3400a
- [ok] proxy-fallback: every caller except the admin is delegated to the implementation
    {"source": "0x9e8f10574acc2c62c6e5d19500ced39163da37a9", "file": "@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol", "lines": [84, 107], "has": "super._fallback();"}
    found: @openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol lines 84-107: function _fallback() internal virtual override { if (msg.sender == _getAdmin()) { bytes memory ret; bytes4 selector = ms
- [ok] impl-supply: the implementation address itself was never initialized: it holds no shares of its own
    {"call": "0x772079c143d9ef931a6df44963bfc37190b3400a", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-owner: the implementation address itself has no owner set
    {"call": "0x772079c143d9ef931a6df44963bfc37190b3400a", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
