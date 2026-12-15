# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ArtToken's admin signer must be replaced before it takes real code

Contract: ArtToken 0x2a87f19dc4ff1633691813cca5b04690c3c22862
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code)

Why this severity: The admin key is unset; once set, that signer moving to real code stops buy, and the main account can replace it.

What happens: ArtToken's buy takes an ECDSA signature from its stored admin key. At the block the key is unset, so buy reverts; the contract is uninitialized and no NFT has been minted. The main account, a 2-of-3 Safe, can set it; a signer whose account takes real code stops working until replaced.

What the team can do: Replace the admin signer with transferUniqueRole before that signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code) recovers the permit signature with ECDSA and requires it to equal the stored ADMIN_ROLE account.
- [RoleSystem](https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code) leaves ADMIN_ROLE unset at the block; only MAIN, a 2-of-3 Safe, can set it with transferUniqueRole.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) stops a signature from an account with real code from recovering; an EIP-7702 delegation still recovers.

# Sentences of What happens

- what-1: ArtToken's buy takes an ECDSA signature from its stored admin key.  (checks: buy, recover, stored, role-storage)
- what-2: At the block the key is unset, so buy reverts; the contract is uninitialized and no NFT has been minted.  (checks: unset, unset-revert, uninit, supply, buy)
- what-3: The main account, a 2-of-3 Safe, can set it; a signer whose account takes real code stops working until replaced.  (checks: main, main-version, main-threshold, main-owners, setter, only-main, eip, ecrecover, invalid)

# Other parts and their checks

- evidence-1: checks buy, recover, stored, role-storage
- evidence-2: checks unset, unset-revert, main, main-threshold, main-owners, setter, only-main
- evidence-3: checks eip, ecrecover, invalid
- justification: checks unset, eip, recover, setter, only-main
- action: checks setter, only-main, main, main-threshold, main-owners
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"admin": "0x445458607007b26db4f80dcf0f26bd6e1a4af8a5"}

# The author's checks, as run

- [ok] buy: buy checks the permit signature against the ADMIN_ROLE unique role account
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/art-token/ArtToken.sol", "line": 109, "has": "_requireValidSignature(uniqueRoleAccount(ADMIN_ROLE), structHash, params.deadline, params.signature);"}
    found: contracts/art-token/ArtToken.sol lines 109-109: _requireValidSignature(uniqueRoleAccount(ADMIN_ROLE), structHash, params.deadline, params.signature);
- [ok] recover: the signature is recovered with ECDSA and must equal the signer
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/utils/EIP712.sol", "lines": [59, 62], "has": "address recovered = ECDSA.recover(digest, signature); if (recovered != signer)"}
    found: contracts/utils/EIP712.sol lines 59-62: address recovered = ECDSA.recover(digest, signature); if (recovered != signer) { revert EIP712InvalidSignature();
- [ok] ecrecover: the signer is recovered with the ecrecover precompile, and an empty result is an invalid signature
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [142, 145], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0))"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-145: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] invalid: an invalid recovery reverts the call
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [166, 167], "has": "else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 166-167: } else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
- [ok] stored: the signer is read from the stored unique role mapping
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/utils/role-system/RoleSystem.sol", "line": 115, "has": "account = $._uniqueRoles[uniqueRole];"}
    found: contracts/utils/role-system/RoleSystem.sol lines 115-115: account = $._uniqueRoles[uniqueRole];
- [ok] role-storage: the unique role account is kept in contract storage
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/utils/role-system/RoleSystemStorage.sol", "line": 18, "has": "mapping(bytes32 role => address account) _uniqueRoles;"}
    found: contracts/utils/role-system/RoleSystemStorage.sol lines 18-18: mapping(bytes32 role => address account) _uniqueRoles;
- [ok] unset-revert: uniqueRoleAccount reverts while the unique role account is unset
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/utils/role-system/RoleSystem.sol", "lines": [117, 118], "has": "if (account == address(0)) { revert RoleSystemZeroAddress();"}
    found: contracts/utils/role-system/RoleSystem.sol lines 117-118: if (account == address(0)) { revert RoleSystemZeroAddress();
- [ok] unset: the ADMIN_ROLE signer is unset at the block
    {"call": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "fn": "uniqueRoleAccount(bytes32)(address)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775"], "reverts_with": "0x9e66d53d"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x9e66d53d'})
- [ok] uninit: the contract's initializer has not been called at the block
    {"storage": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init: initialize sets the token name and symbol
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/art-token/ArtToken.sol", "lines": [74, 76], "has": "_initialize(\"DigitalOriginal\", \"DO\");"}
    found: contracts/art-token/ArtToken.sol lines 74-76: function initialize() external { _initialize("DigitalOriginal", "DO"); }
- [ok] init-base: the initializer only sets the ERC721 name and symbol
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/art-token/ArtTokenBase.sol", "lines": [20, 22], "has": "function _initialize(string memory _name, string memory _symbol) internal initializer { __ERC721_init(_name, _symbol); }"}
    found: contracts/art-token/ArtTokenBase.sol lines 20-22: function _initialize(string memory _name, string memory _symbol) internal initializer { __ERC721_init(_name, _symbol); }
- [ok] supply: no NFT has been minted at the block
    {"call": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] main: MAIN is the account that can set the admin role
    {"call": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "fn": "MAIN()(address)", "is": "0x445458607007b26db4f80dcf0f26bd6e1a4af8a5"}
    found: 0x445458607007b26db4f80dcf0f26bd6e1a4af8a5
- [ok] main-version: the main account is a Gnosis Safe 1.3.0
    {"call": "0x445458607007b26db4f80dcf0f26bd6e1a4af8a5", "fn": "VERSION()(string)", "is": "1.3.0"}
    found: 1.3.0
- [ok] main-threshold: the Safe needs 2 of its owners to execute a transaction
    {"call": "0x445458607007b26db4f80dcf0f26bd6e1a4af8a5", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] main-owners: the Safe has three owners
    {"call": "0x445458607007b26db4f80dcf0f26bd6e1a4af8a5", "fn": "getOwners()(address[])", "is": ["0x11aeb2f71da312fc538df8edd26834500747d17e", "0x1faffb49be6edbaeb5a83e7ee783e14241f4544d", "0xd0d79b245de9130a46d3f6a20af5d8b3fac9d848"]}
    found: ('0x11aeb2f71da312fc538df8edd26834500747d17e', '0x1faffb49be6edbaeb5a83e7ee783e14241f4544d', '0xd0d79b245de9130a46d3f6a20af5d8b3fac9d848')
- [ok] main-nonce: the Safe's transaction nonce is 16, so it is live
    {"call": "0x445458607007b26db4f80dcf0f26bd6e1a4af8a5", "fn": "nonce()(uint256)", "is": 16}
    found: 16
- [ok] owner1-code: this Safe owner has no code, so an ECDSA key controls it
    {"code": "0x11aeb2f71da312fc538df8edd26834500747d17e", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner2-code: this Safe owner has no code, so an ECDSA key controls it
    {"code": "0x1faffb49be6edbaeb5a83e7ee783e14241f4544d", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner3-code: this Safe owner has no code, so an ECDSA key controls it
    {"code": "0xd0d79b245de9130a46d3f6a20af5d8b3fac9d848", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-1271: the contract has no ERC-1271 signature check
    {"selector": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the contract has no legacy ERC-1271 signature check
    {"selector": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] mint: mint uses the canMint modifier
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/art-token/ArtToken.sol", "line": 84, "has": "function mint(address to, uint256 tokenId, string memory _tokenURI) external canMint"}
    found: contracts/art-token/ArtToken.sol lines 84-84: function mint(address to, uint256 tokenId, string memory _tokenURI) external canMint {
- [ok] mint-guard: only the auction house can mint
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/art-token/ArtToken.sol", "lines": [50, 56], "has": "if (msg.sender != address(AUCTION_HOUSE)) { revert ArtTokenUnauthorizedAccount(msg.sender); }"}
    found: contracts/art-token/ArtToken.sol lines 50-56: modifier canMint() { if (msg.sender != address(AUCTION_HOUSE)) { revert ArtTokenUnauthorizedAccount(msg.sender); } _; }
- [ok] constructor: the contract is deployed directly with a constructor, not as an implementation
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/art-token/ArtToken.sol", "line": 63, "has": "constructor(address main, address auctionHouse, address usdc) RoleSystem(main)"}
    found: contracts/art-token/ArtToken.sol lines 63-63: constructor(address main, address auctionHouse, address usdc) RoleSystem(main) {
- [ok] setter: transferUniqueRole sets the unique role account and only MAIN can call it
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/utils/role-system/RoleSystem.sol", "lines": [99, 104], "has": "function transferUniqueRole(bytes32 uniqueRole, address to) external onlyMain"}
    found: contracts/utils/role-system/RoleSystem.sol lines 99-104: function transferUniqueRole(bytes32 uniqueRole, address to) external onlyMain { RoleSystemStorage.Layout storage $ = Rol
- [ok] only-main: only the immutable main account can call transferUniqueRole
    {"source": "0x2a87f19dc4ff1633691813cca5b04690c3c22862", "file": "contracts/utils/role-system/RoleSystem.sol", "lines": [32, 38], "has": "if (msg.sender != MAIN) { revert RoleSystemNotMain(); }"}
    found: contracts/utils/role-system/RoleSystem.sol lines 32-38: modifier onlyMain() { if (msg.sender != MAIN) { revert RoleSystemNotMain(); } _; }
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
