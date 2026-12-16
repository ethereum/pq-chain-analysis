# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Brawler minting stops if its signer's account takes real code

Contract: BrawlerUpgradeable 0x8767329789a2f93c16fdd5d69905de1c1101ec2a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8#code)

Why this severity: Breaks only if the stored signer's account takes real code; the admin can upgrade to replace that key first.

What happens: This contract's createNft and createNfts recover a signature with ECDSA and require it to equal the stored signer key. If that key's account takes real code, recovery fails and both revert until an admin upgrades the implementation to replace the key; an EIP-7702 delegation keeps working.

What the team can do: Use the admin role to upgrade the implementation and replace the stored signer key before the signer's account takes real code.

Evidence:
- [Verified source](https://etherscan.io/address/0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8#code) recovers the signer with ecrecover and requires it to equal the stored signer in createNft and createNfts.
- The stored signer is [0x395f…ba3d](https://etherscan.io/address/0x395f467a7feca8d5cc96d6af098cadbd5642ba3d), an account with no code and no transactions; initialize set it once and only an upgrade can change it.
- [0x88bc…5492](https://etherscan.io/address/0x88bcb49826fcb01e15373378f706307f214d5492), the withdraw address, holds the admin role that authorizes upgradeTo, so an upgrade can replace the signer.

# Sentences of What happens

- what-1: This contract's createNft and createNfts recover a signature with ECDSA and require it to equal the stored signer key.  (checks: recover, create-nft, create-nfts, signer-decl, signer-slot)
- what-2: If that key's account takes real code, recovery fails and both revert until an admin upgrades the implementation to replace the key; an EIP-7702 delegation keeps working.  (checks: recover, create-nft, create-nfts, upgrade-hook, upgrade-fn, admin-role)

# Other parts and their checks

- evidence-1: checks recover, create-nft, create-nfts, impl-proxy
- evidence-2: checks signer-slot, signer-code, signer-nonce, init-write, init-once, init-locked, upgrade-hook
- evidence-3: checks admin-role, admin-withdraw, upgrade-fn, upgrade-hook
- justification: checks recover, create-nft, create-nfts, signer-code, upgrade-hook, upgrade-fn, admin-role
- action: checks upgrade-hook, upgrade-fn, upgrade-src, admin-role, signer-slot
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl-proxy: the proxy delegates to BrawlerUpgradeable 0xd0a6…16c8
    {"storage": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8"}
    found: 0x000000000000000000000000d0a6ff6bd9861c6dd9928f9f9093dba165b616c8
- [ok] signer-decl: the signer is an internal address variable in storage
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "line": 3831, "has": "address internal _signer ;"}
    found: BrawlerUpgradeable.sol lines 3831-3831: address internal _signer ;
- [ok] signer-slot: storage slot 406, the signer variable, holds 0x395f…ba3d
    {"storage": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "slot": "0x196", "is": "0x395f467a7feca8d5cc96d6af098cadbd5642ba3d"}
    found: 0x000000000000000000000000395f467a7feca8d5cc96d6af098cadbd5642ba3d
- [ok] signer-code: the stored signer account has no code at the block
    {"code": "0x395f467a7feca8d5cc96d6af098cadbd5642ba3d", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the stored signer has never sent a transaction, so it is presumed live
    {"nonce": "0x395f467a7feca8d5cc96d6af098cadbd5642ba3d", "is": 0}
    found: 0
- [ok] recover: ECDSA.recover recovers the signer with the ecrecover precompile
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "line": 3613, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: BrawlerUpgradeable.sol lines 3613-3613: address signer = ecrecover(hash, v, r, s);
- [ok] create-nft: createNft requires the recovered signer to equal the stored signer
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "lines": [3976, 3978], "has": "require(msgHash.recover(signature_) == _signer , \"SIGNER_INVALID\");"}
    found: BrawlerUpgradeable.sol lines 3976-3978: bytes32 message = keccak256(abi.encodePacked(_network,_claimName,owner_,amount_,nftId_,source_,info_)); bytes32 msgHash 
- [ok] create-nfts: createNfts requires the recovered signer to equal the stored signer
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "lines": [4009, 4011], "has": "require(msgHash.recover(signature_) == _signer , \"SIGNER_INVALID\");"}
    found: BrawlerUpgradeable.sol lines 4009-4011: bytes32 message = keccak256(abi.encodePacked(_network,_claimName,msg.sender,packId_,string(output))); bytes32 msgHash = 
- [ok] init-write: __NFTUpgradeable_init writes the stored signer
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "line": 3851, "has": "_signer = signer_;"}
    found: BrawlerUpgradeable.sol lines 3851-3851: _signer = signer_;
- [ok] init-once: initialize is protected by the initializer modifier
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "line": 3952, "has": "initializer public {"}
    found: BrawlerUpgradeable.sol lines 3952-3952: initializer public {
- [ok] init-call: initialize passes its signer argument to the initializer helper
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "lines": [3951, 3953], "has": "__NFTUpgradeable_init(name_,symbol_,minPrice_,tokenAddress_,signer_);"}
    found: BrawlerUpgradeable.sol lines 3951-3953: function initialize(string memory network_,string memory name_, string memory symbol_,uint256 minPrice_, address tokenAd
- [ok] init-locked: initialize reverts now, so the signer cannot be set again
    {"call": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "fn": "initialize(string,string,string,uint256,address,address,address)", "args": ["", "", "", 0, "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002e49)
- [ok] upgrade-hook: only a holder of the default admin role may authorize an upgrade
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "line": 3859, "has": "function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}"}
    found: BrawlerUpgradeable.sol lines 3859-3859: function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
- [ok] upgrade-fn: the implementation's runtime code has the upgradeTo selector
    {"selector": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "fn": "upgradeTo(address)"}
    found: 0x3659cfe6 present
- [ok] upgrade-src: upgradeTo calls the authorization hook before changing the implementation
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "lines": [1753, 1755], "has": "_authorizeUpgrade(newImplementation);"}
    found: BrawlerUpgradeable.sol lines 1753-1755: function upgradeTo(address newImplementation) external virtual onlyProxy { _authorizeUpgrade(newImplementation); _upgrad
- [ok] admin-role: 0x88bc…5492 holds the default admin role at the block
    {"call": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x88bcb49826fcb01e15373378f706307f214d5492"], "is": true}
    found: True
- [ok] admin-withdraw: 0x88bc…5492 passes the admin-only getter and is the withdraw address
    {"call": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "fn": "getWithdrawAddress()(address)", "from": "0x88bcb49826fcb01e15373378f706307f214d5492", "is": "0x88bcb49826fcb01e15373378f706307f214d5492"}
    found: 0x88bcb49826fcb01e15373378f706307f214d5492
- [ok] admin-nonce: the admin account has sent transactions, so it is a live account
    {"nonce": "0x88bcb49826fcb01e15373378f706307f214d5492", "min": 1}
    found: 46
- [ok] paused: the contract is not paused
    {"call": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] minprice: minPrice is 0, so createNft accepts any amount
    {"call": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "fn": "minPrice()(uint256)", "is": 0}
    found: 0
- [ok] payment: createNft sends the payment from the caller to the withdraw address, not to this contract
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "line": 3981, "has": "IERC20(tokenAddress).transferFrom(msg.sender, _withdrawAddress, amount_),\"BALANCE_NOT_ENOUGH\""}
    found: BrawlerUpgradeable.sol lines 3981-3981: IERC20(tokenAddress).transferFrom(msg.sender, _withdrawAddress, amount_),"BALANCE_NOT_ENOUGH"
- [ok] packages-set: the admin can set package sizes and prices
    {"source": "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8", "file": "BrawlerUpgradeable.sol", "lines": [3963, 3969], "has": "function setPackageSize(uint32[] memory sizes_)"}
    found: BrawlerUpgradeable.sol lines 3963-3969: function setPackageSize(uint32[] memory sizes_) external onlyRole(DEFAULT_ADMIN_ROLE) { packageSize = sizes_; } function
- [ok] package-size: no package size is set, so createNfts reverts at the block
    {"call": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "fn": "packageSize(uint256)(uint32)", "args": [0], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] package-price: no package price is set at the block
    {"call": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "fn": "packagePrice(uint256)(uint256)", "args": [0], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] supply: no Brawler NFT has been minted at the block
    {"call": "0x8767329789a2f93c16fdd5d69905de1c1101ec2a", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] eth-balance: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8767329789a2f93c16fdd5d69905de1c1101ec2a"], "is": 0}
    found: 0
- [ok] usdt-balance: the contract holds no USDT at the block
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x8767329789a2f93c16fdd5d69905de1c1101ec2a"], "is": 0}
    found: 0
