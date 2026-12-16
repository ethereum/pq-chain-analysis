# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Minter signers must rotate their keys before moving to real code

Contract: Minter 0x2d16c3377e78f7df956d5d2eb297aca3ce28675b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d16c3377e78f7df956d5d2eb297aca3ce28675b#code)

Why this severity: Only breaks if a signer moves its account to real code; the admin can add a new signer first.

What happens: Private minting checks a waitlist voucher's ECDSA signer against the signer role. If a signer's account takes real code, vouchers it signed stop passing until the admin adds a new signer; an EIP-7702 delegation still works. The sale is closed at the block, but a live admin account can reopen it.

What the team can do: Add a new signer with addSigner before any current signer account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x2d16c3377e78f7df956d5d2eb297aca3ce28675b#code) recovers each voucher's signer with ECDSA and requires that account to hold the signer role.
- `addSigner` grants the signer role; the [admin](https://etherscan.io/address/0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8) has no code and can call it and `setStage`.
- The signer role is held by an [account](https://etherscan.io/address/0x9939e067aa953211962a9a48469951449e714b26) with no code that has never sent a transaction.

# Sentences of What happens

- what-1: Private minting checks a waitlist voucher's ECDSA signer against the signer role.  (checks: private, ecdsa, ecrecover, signerrole)
- what-2: If a signer's account takes real code, vouchers it signed stop passing until the admin adds a new signer; an EIP-7702 delegation still works.  (checks: ecdsa, ecrecover, signerrole, addsigner, admin, admincode, adminnonce, eip8151)
- what-3: The sale is closed at the block, but a live admin account can reopen it.  (checks: stage, setstage, admin, admincode, adminnonce)

# Other parts and their checks

- evidence-1: checks ecdsa, ecrecover, signerrole, private
- evidence-2: checks addsigner, setstage, admin, admincode, adminnonce
- evidence-3: checks signer, signercode, signernonce
- justification: checks ecdsa, ecrecover, signerrole, addsigner, admin, admincode, adminnonce
- action: checks addsigner, admin, admincode, adminnonce, signer, signercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: verifyTypedDataHash recovers the waitlist voucher signer with ECDSA
    {"source": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "file": "contracts/Minter.sol", "line": 248, "has": "address signer = ECDSA.recover(digest, _signature);"}
    found: contracts/Minter.sol lines 248-248: address signer = ECDSA.recover(digest, _signature);
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile
    {"source": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] signerrole: the recovered account must hold the stored signer role
    {"source": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "file": "contracts/Minter.sol", "line": 250, "has": "return hasRole(SIGNER_ROLE, signer);"}
    found: contracts/Minter.sol lines 250-250: return hasRole(SIGNER_ROLE, signer);
- [ok] private: privateMint requires the waitlist voucher signature
    {"source": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "file": "contracts/Minter.sol", "line": 159, "has": "require(verifyTypedDataHash(domainSeparator, _waitlist, _signature), \"bad sig\");"}
    found: contracts/Minter.sol lines 159-159: require(verifyTypedDataHash(domainSeparator, _waitlist, _signature), "bad sig");
- [ok] private2: privateMintERC20 uses the same waitlist voucher signature check
    {"source": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "file": "contracts/Minter.sol", "line": 214, "has": "require(verifyTypedDataHash(domainSeparator, _waitlist, _signature), \"bad sig\");"}
    found: contracts/Minter.sol lines 214-214: require(verifyTypedDataHash(domainSeparator, _waitlist, _signature), "bad sig");
- [ok] addsigner: addSigner lets the admin grant the signer role to a new account
    {"source": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "file": "contracts/Minter.sol", "lines": [97, 99], "has": "function addSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) { _grantRole(SIGNER_ROLE, _signer); }"}
    found: contracts/Minter.sol lines 97-99: function addSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) { _grantRole(SIGNER_ROLE, _signer); }
- [ok] setstage: setStage lets the admin change the sale stage
    {"source": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "file": "contracts/Minter.sol", "lines": [126, 129], "has": "function setStage(Stage _stage) public onlyRole(DEFAULT_ADMIN_ROLE) { stage = _stage; emit ChangeStage(_stage); }"}
    found: contracts/Minter.sol lines 126-129: function setStage(Stage _stage) public onlyRole(DEFAULT_ADMIN_ROLE) { stage = _stage; emit ChangeStage(_stage); }
- [ok] admin: 0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8 holds the admin role at the block
    {"call": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8"], "is": true}
    found: True
- [ok] admincode: the admin account has no code at the block
    {"code": "0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8", "is": "empty"}
    found: empty, 0 bytes
- [ok] adminnonce: the admin account has sent 101 transactions
    {"nonce": "0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8", "is": 101}
    found: 101
- [ok] signer: 0x9939e067aa953211962a9a48469951449e714b26 holds the signer role at the block
    {"call": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x9939e067aa953211962a9a48469951449e714b26"], "is": true}
    found: True
- [ok] signercode: the signer account has no code at the block
    {"code": "0x9939e067aa953211962a9a48469951449e714b26", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the signer account has never sent a transaction
    {"nonce": "0x9939e067aa953211962a9a48469951449e714b26", "is": 0}
    found: 0
- [ok] stage: the sale stage is CLOSED at the block
    {"call": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "fn": "stage()(uint8)", "is": 0}
    found: 0
- [ok] paused: the contract is not paused at the block
    {"call": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] erc20addr: the ERC-20 token address is zero at the block
    {"call": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "fn": "erc20Address()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] ethbal: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2d16c3377e78f7df956d5d2eb297aca3ce28675b"], "is": 0}
    found: 0
- [ok] tokensupply: the token this minter mints has no supply at the block
    {"call": "0xea1231fafc6180b249deab8faedec2620dc37bea", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] noproxy: the EIP-1967 implementation slot is empty, so this address is not a proxy
    {"storage": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] mintercode: the address holds 12,227 bytes of contract code at the block
    {"code": "0x2d16c3377e78f7df956d5d2eb297aca3ce28675b", "is": "contract", "bytes": 12227}
    found: contract, 12,227 bytes
- [skip] eip8151: the EIP-8151 specification keeps recovering an EIP-7702 delegation indicator
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
