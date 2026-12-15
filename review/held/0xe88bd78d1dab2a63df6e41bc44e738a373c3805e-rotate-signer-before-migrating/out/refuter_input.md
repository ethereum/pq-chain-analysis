# The author proposes: not-affected

The signed mint can never pass here. It accepts a signature only if it recovers to whitelistSigner, which at the block is the placeholder 0xCcCC…cccC written in the source's declaration (the same placeholder the source uses as the domain's verifyingContract). No function of this contract sets whitelistSigner (the only owner functions are flipContractSaleState and setPaused), the code is not upgradeable, and the setter selectors of the sister token (setWLSignerAddress) and the common names are absent from the code. Nobody can produce a key for a chosen address, so no live key signs for this contract and none can be installed: the path is closed for good. A call with the sale forced open and a valid signature from another key reverts with 'Invalid Message Signer.'. The sale flag is also off and the address holds no ETH.

# The author's checks, as run

- [ok] signer: the stored signer is the placeholder address 0xCcCC…cccC
    {"call": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "fn": "whitelistSigner()(address)", "is": "0xCcCCccccCCCCcCCCCCCcCcCccCcCCCcCcccccccC"}
    found: 0xcccccccccccccccccccccccccccccccccccccccc
- [ok] slot3: slot 3 packs whitelistSigner (the placeholder) and friendsMintLive (false)
    {"storage": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "slot": "0x3", "is": "0x0000000000000000000000cccccccccccccccccccccccccccccccccccccccc00"}
    found: 0x0000000000000000000000cccccccccccccccccccccccccccccccccccccccc00
- [ok] decl: the signer is initialised to the placeholder in its declaration
    {"source": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "file": "ETHWalkersMiamiFriendsMint.sol", "line": 19, "has": "address public whitelistSigner = 0xCcCCccccCCCCcCCCCCCcCcCccCcCCCcCcccccccC;"}
    found: ETHWalkersMiamiFriendsMint.sol lines 19-19: address public whitelistSigner = 0xCcCCccccCCCCcCCCCCCcCcCccCcCCCcCcccccccC;
- [ok] cmp: the mint requires the recovered address to equal whitelistSigner
    {"source": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "file": "ETHWalkersMiamiFriendsMint.sol", "lines": [45, 46], "has": "require(claimSigner == whitelistSigner, \"Invalid Message Signer.\");"}
    found: ETHWalkersMiamiFriendsMint.sol lines 45-46: address claimSigner = ECDSA.recover(digest, signature); require(claimSigner == whitelistSigner, "Invalid Message Signer.
- [ok] domain: the same placeholder stands in the EIP-712 domain's verifyingContract: a template value
    {"source": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "file": "ETHWalkersMiamiFriendsMint.sol", "line": 32, "has": "address(0xCcCCccccCCCCcCCCCCCcCcCccCcCCCcCcccccccC)"}
    found: ETHWalkersMiamiFriendsMint.sol lines 32-32: address(0xCcCCccccCCCCcCCCCCCcCcCccCcCCCcCcccccccC)
- [ok] owner-fns: the contract's own owner functions are flipContractSaleState and setPaused; neither touches whitelistSigner
    {"source": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "file": "ETHWalkersMiamiFriendsMint.sol", "lines": [52, 59], "has": "function setPaused(bool _paused) external onlyOwner {"}
    found: ETHWalkersMiamiFriendsMint.sol lines 52-59: function flipContractSaleState() public onlyOwner { friendsMintLive = !friendsMintLive; } function setPaused(bool _pause
- [ok] no-setwl: the sister token's signer setter is not in this code
    {"selector": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "fn": "setWLSignerAddress(address)", "absent": true}
    found: 0xd4e994a1 absent
- [ok] no-setwhitelist: no setWhitelistSigner in this code
    {"selector": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "fn": "setWhitelistSigner(address)", "absent": true}
    found: 0xd3381438 absent
- [ok] no-setsigner: no setSigner in this code
    {"selector": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "fn": "setSigner(address)", "absent": true}
    found: 0x6c19e783 absent
- [ok] eip1967: the address is not a proxy, so its code cannot be swapped
    {"storage": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] forced: with the sale forced open, a valid signature from another key is refused at the signer comparison
    {"call": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "data": "0x8d63915f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000001111", "override": {"0xe88bd78d1dab2a63df6e41bc44e738a373c3805e": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000cccccccccccccccccccccccccccccccccccccccc01"}}}, "reverts_with": "Invalid Message Signer."}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid Message Signer.', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000)
- [ok] live: the signed mint is switched off at the block
    {"call": "0xe88bd78d1dab2a63df6e41bc44e738a373c3805e", "fn": "friendsMintLive()(bool)", "is": false}
    found: False
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe88bd78d1dab2a63df6e41bc44e738a373c3805e"], "is": 0}
    found: 0
