# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USDte permit stops for holders whose accounts take real code

Contract: USDte 0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: USDte is a stablecoin minted against AUSD; a holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

What the team can do: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702 delegation keeps it.

Evidence:
- [permit](https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the allowance without one.
- [the token](https://etherscan.io/address/0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83#code) is not paused at the block; only the owner can pause, and only a proxy upgrade can change the permit domain.

# Sentences of What happens

- what-1: USDte is a stablecoin minted against AUSD; a holder approves a spender with an ECDSA-signed permit or a direct approve call.  (checks: symbol, mint-src, ausd-addr, permit-fn, recover, approve-fn, approve-direct)
- what-2: A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.  (checks: ecrecover, ecdsa-throw, recover, match, approve-direct)

# Other parts and their checks

- evidence-1: checks recover, match, approve-direct, permit-fn, approve-fn
- evidence-2: checks not-paused, pause-fn, domain-init, domain-note, admin-slot, admin-owner
- justification: checks ecrecover, recover, match, approve-direct
- action: checks approve-direct, approve-fn, recover, match
- whose (users): checks mint-src, redeem-src, ausd-bal
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl-slot: the proxy runs the USDte implementation 0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83
    {"storage": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000099fa1d1b2b9ce04b8c81190a18f7d7576557eb83"}
    found: 0x00000000000000000000000099fa1d1b2b9ce04b8c81190a18f7d7576557eb83
- [ok] admin-slot: the proxy's upgrade admin is 0xaa8e8b3590b750f153df781c816245c0d0cd131b
    {"storage": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x000000000000000000000000aa8e8b3590b750f153df781c816245c0d0cd131b"}
    found: 0x000000000000000000000000aa8e8b3590b750f153df781c816245c0d0cd131b
- [ok] admin-owner: the proxy admin is owned by the same account as the token
    {"call": "0xaa8e8b3590b750f153df781c816245c0d0cd131b", "fn": "owner()(address)", "is": "0x2d051d7cf887701cb23dc146dd315bcc630eba92"}
    found: 0x2d051d7cf887701cb23dc146dd315bcc630eba92
- [ok] owner: the token's owner at the block
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "owner()(address)", "is": "0x2d051d7cf887701cb23dc146dd315bcc630eba92"}
    found: 0x2d051d7cf887701cb23dc146dd315bcc630eba92
- [ok] owner-code: the owner key is a plain account with no code
    {"code": "0x2d051d7cf887701cb23dc146dd315bcc630eba92", "is": "empty"}
    found: empty, 0 bytes
- [ok] symbol: the token's symbol is USDte
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "symbol()(string)", "is": "USDte"}
    found: USDte
- [ok] supply: the token has a supply at this address (1,483,695 base units at 6 decimals): it is in use here
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "totalSupply()(uint256)", "is": "1483695"}
    found: 1483695
- [ok] not-paused: the token is not paused at the block
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "paused()(bool)", "is": "false"}
    found: False
- [ok] ausd-addr: the collateral the reserves are held in
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "AUSD()(address)", "is": "0x00000000efe302beaa2b3e6e1b18d08d69a9012a"}
    found: 0x00000000efe302beaa2b3e6e1b18d08d69a9012a
- [ok] ausd-bal: the proxy holds 1,483,695 base units of AUSD as reserves
    {"call": "0xcd4dccf8cbdd2c3f36437314aa5a813eeb3b62e5", "fn": "getAUSDBalance()(uint256)", "is": "1483695"}
    found: 1483695
- [ok] permit-fn: permit is in the deployed implementation
    {"selector": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: approve is in the deployed implementation
    {"selector": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 64, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 64-64: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: the recovered address must be the holder named in the call
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 65, "has": "if (signer != owner) {"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 65-65: if (signer != owner) {
- [ok] permit-approve: a valid permit sets the holder's allowance for the spender
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 69, "has": "_approve(owner, spender, value);"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 69-69: _approve(owner, spender, value);
- [ok] ecrecover: the recovery is the ecrecover precompile; an invalid signature recovers a zero address
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [148, 150], "has": "address signer = ecrecover(hash, v, r, s);"}
    found: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-150: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-throw: a zero recovery makes the permit call revert
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [172, 173], "has": "revert ECDSAInvalidSignature();"}
    found: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 172-173: } else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
- [ok] approve-direct: approve sets the caller's own allowance with no signature
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol", "lines": [143, 145], "has": "_approve(owner, spender, value);"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 143-145: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] domain-init: the permit domain's name and version are written once at initialization
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol", "lines": [71, 74], "has": "$._name = name;"}
    found: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol lines 71-74: function __EIP712_init_unchained(string memory name, string memory version) internal onlyInitializing { EIP712Storage st
- [ok] domain-note: the domain parameters cannot be changed except through a smart contract upgrade
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol", "line": 64, "has": "cannot be changed except through a"}
    found: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/EIP712Upgradeable.sol lines 64-64: * NOTE: These parameters cannot be changed except through a xref:learn::upgrading-smart-contracts.adoc[smart
- [ok] permit-name: the permit domain is initialized with name USDte and version 1
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "line": 112, "has": "__ERC20Permit_init(\"USDte\");"}
    found: src/USDte.sol lines 112-112: __ERC20Permit_init("USDte");
- [ok] pause-fn: only the token's owner can pause
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "line": 195, "has": "function pause() external onlyOwner {"}
    found: src/USDte.sol lines 195-195: function pause() external onlyOwner {
- [ok] mint-pause: minting is gated by the pause
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "line": 134, "has": "whenNotPaused"}
    found: src/USDte.sol lines 134-134: function mint(uint256 amount) external nonReentrant whenNotPaused {
- [ok] redeem-pause: redemption is gated by the pause
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "line": 150, "has": "whenNotPaused"}
    found: src/USDte.sol lines 150-150: function redeem(uint256 amount) external nonReentrant whenNotPaused {
- [ok] mint-src: mint takes AUSD from the caller and mints USDte to it
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "lines": [138, 139], "has": "AUSD.safeTransferFrom(msg.sender, address(this), amount);"}
    found: src/USDte.sol lines 138-139: AUSD.safeTransferFrom(msg.sender, address(this), amount); _mint(msg.sender, amount);
- [ok] redeem-src: redeem burns the caller's USDte and pays AUSD back from the reserves
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "lines": [161, 162], "has": "AUSD.safeTransfer(msg.sender, ausdOut);"}
    found: src/USDte.sol lines 161-162: _burn(msg.sender, amount); AUSD.safeTransfer(msg.sender, ausdOut);
- [ok] withdraw-src: withdrawAUSD (line 242) lets the owner pay reserves to any address
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "line": 248, "has": "AUSD.safeTransfer(to, amount);"}
    found: src/USDte.sol lines 248-248: AUSD.safeTransfer(to, amount);
- [ok] ausd-decimals: the reserve token AUSD has 6 decimals, like the USDte supply it backs
    {"call": "0x00000000efe302beaa2b3e6e1b18d08d69a9012a", "fn": "decimals()(uint8)", "is": "6"}
    found: 6
- [ok] usdte-decimals: the token's decimals() returns 6
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "src/USDte.sol", "lines": [395, 396], "has": "return 6;"}
    found: src/USDte.sol lines 395-396: function decimals() public pure override returns (uint8) { return 6;
- [ok] domain-version: the permit domain's version is fixed to 1 at initialization
    {"source": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "file": "node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "lines": [40, 42], "has": "__EIP712_init_unchained(name, \"1\");"}
    found: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 40-42: function __ERC20Permit_init(string memory name) internal onlyInitializing { __EIP712_init_unchained(name, "1"); }
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "has": "1626ba7e", "absent": true}
    found: absent in 11,636 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "has": "20c13b0b", "absent": true}
    found: absent in 11,636 bytes
- [ok] no-1271-oz56: the code holds no compiled ERC-1271 selector check (PUSH4 0x0b135d3f, PUSH1 0xe1, SHL)
    {"bytecode": "0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83", "has": "630b135d3f60e11b", "absent": true}
    found: absent in 11,636 bytes
