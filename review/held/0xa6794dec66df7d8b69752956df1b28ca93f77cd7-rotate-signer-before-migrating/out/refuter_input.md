# The author proposes: not-affected

The signed path is closed for good: the only signature this contract checks is the presale mint, and that mint can no longer produce a token. At block 26,438,999 the two faction counters hold 4,444 each, past the 4,400 caps the presale passes to its mint routine, whose first check is that the counter is below the cap it is given; even the owner's own mint, which passes the higher 4,444 caps, reverts with 'Community has been fully minted' and 'Theos has been fully minted'. The caps are set once in the constructor and the counters only rise, so nothing in the contract reopens the path. The presale is also switched off at the block because the main-sale flag is on, and the signer's account taking real code changes nothing.

# The author's checks, as run

- [ok] code-at: the address runs 24,165 bytes of its own contract code, not a proxy
    {"code": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "is": "contract", "bytes": 24165}
    found: contract, 24,165 bytes
- [ok] mint-recover: the presale mint is where a signature is recovered and compared with the stored signer
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "line": 148, "has": "require(ECDSA.recover(message, sig) == signVerifier, \"Permission to call this function failed\");"}
    found: /contracts/SavageDroids.sol lines 148-148: require(ECDSA.recover(message, sig) == signVerifier, "Permission to call this function failed");
- [ok] stored-signer: the stored signer is still the key the constructor set
    {"storage": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "slot": "0x16", "is": "0x000000000000000000000000d974c841ff9ad100a992555f4587ca61c838e6aa"}
    found: 0x000000000000000000000000d974c841ff9ad100a992555f4587ca61c838e6aa
- [ok] set-signer: the owner can replace the stored signer
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "lines": [115, 118], "has": "function setSignVerifier(address verifier) external onlyOwner { signVerifier = verifier; }"}
    found: /contracts/SavageDroids.sol lines 115-118: function setSignVerifier(address verifier) external onlyOwner { signVerifier = verifier; }
- [ok] owner: the owner is 0xC5e38233Cc0D7CFf9340e6139367aBA498EC9b18
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "owner()(address)", "is": "0xC5e38233Cc0D7CFf9340e6139367aBA498EC9b18"}
    found: 0xc5e38233cc0d7cff9340e6139367aba498ec9b18
- [ok] owner-nonce: the owner account has sent transactions
    {"nonce": "0xc5e38233cc0d7cff9340e6139367aba498ec9b18", "min": 1}
    found: 4071
- [ok] presale-caps: the presale passes the two mint caps to the mint routine
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "lines": [153, 159], "has": "_handleFactionMint( tokenCount, factionId, msg.sender, COMMUNITY_MINT_SUPPLY, THEOS_MINT_SUPPLY );"}
    found: /contracts/SavageDroids.sol lines 153-159: _handleFactionMint( tokenCount, factionId, msg.sender, COMMUNITY_MINT_SUPPLY, THEOS_MINT_SUPPLY );
- [ok] cap-community: the community cap is 4,400
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "COMMUNITY_MINT_SUPPLY()(uint256)", "is": 4400}
    found: 4400
- [ok] cap-theos: the theos cap is 4,400
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "THEOS_MINT_SUPPLY()(uint256)", "is": 4400}
    found: 4400
- [ok] count-community: 4,444 community tokens have been minted
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "communityMintCount()(uint256)", "is": 4444}
    found: 4444
- [ok] count-theos: 4,444 theos tokens have been minted
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "theosMintCount()(uint256)", "is": 4444}
    found: 4444
- [ok] guard-community: the mint routine refuses a faction whose counter has reached the cap it is given
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "line": 291, "has": "require(communityMintCount < communityTotalSupply, \"Community has been fully minted\");"}
    found: /contracts/SavageDroids.sol lines 291-291: require(communityMintCount < communityTotalSupply, "Community has been fully minted");
- [ok] guard-theos: the same check guards the theos faction
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "line": 297, "has": "require(theosMintCount < theosTotalSupply, \"Theos has been fully minted\");"}
    found: /contracts/SavageDroids.sol lines 297-297: require(theosMintCount < theosTotalSupply, "Theos has been fully minted");
- [ok] owner-mint-community: the owner's own mint of one community token reverts at the cap
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "mintToAddress(address,uint256,uint256)()", "args": ["0x0000000000000000000000000000000000000001", 1, 0], "from": "0xc5e38233cc0d7cff9340e6139367aba498ec9b18", "reverts_with": "Community has been fully minted"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Community has been fully minted', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000)
- [ok] owner-mint-theos: the owner's own mint of one theos token reverts at the cap
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "mintToAddress(address,uint256,uint256)()", "args": ["0x0000000000000000000000000000000000000001", 1, 1], "from": "0xc5e38233cc0d7cff9340e6139367aba498ec9b18", "reverts_with": "Theos has been fully minted"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Theos has been fully minted', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000)
- [ok] sale-flag: the main-sale flag is on at the block
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "getSaleState()(bool)", "is": true}
    found: True
- [ok] presale-flag: the presale flag is on at the block
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "getPreSaleState()(bool)", "is": true}
    found: True
- [ok] presale-blocked: the presale mint reverts at the block before it checks any signature
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "mintPresale(uint256,uint256,uint256,bytes)()", "args": [1, 1, 0, "0x"], "reverts_with": "Cannot mint while main sale is active"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Cannot mint while main sale is active', 'data': '0x08c379a000000000000000000000000000000000000000000000000)
- [ok] constructor-caps: the four supply variables are written once, in the constructor
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "lines": [71, 74], "has": "COMMUNITY_MINT_SUPPLY = communityMintSupply; THEOS_MINT_SUPPLY = theosMintSupply; COMMUNITY_STAFF_SUPPLY = communityStaffSupply; THEOS_STAFF_SUPPLY = theosStaffSupply;"}
    found: /contracts/SavageDroids.sol lines 71-74: COMMUNITY_MINT_SUPPLY = communityMintSupply; THEOS_MINT_SUPPLY = theosMintSupply; COMMUNITY_STAFF_SUPPLY = communityStaf
- [ok] constructor-signer: the constructor sets that signer
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "line": 79, "has": "signVerifier = 0xd974C841FF9ad100a992555F4587CA61c838E6Aa;"}
    found: /contracts/SavageDroids.sol lines 79-79: signVerifier = 0xd974C841FF9ad100a992555F4587CA61c838E6Aa;
- [ok] owner-mint-caps: the owner's mint passes each cap plus its staff supply
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "lines": [193, 199], "has": "COMMUNITY_MINT_SUPPLY + COMMUNITY_STAFF_SUPPLY, THEOS_MINT_SUPPLY + THEOS_STAFF_SUPPLY"}
    found: /contracts/SavageDroids.sol lines 193-199: _handleFactionMint( tokenCount, factionId, recipient, COMMUNITY_MINT_SUPPLY + COMMUNITY_STAFF_SUPPLY, THEOS_MINT_SUPPLY 
- [ok] staff-community: the community staff supply is 44
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "COMMUNITY_STAFF_SUPPLY()(uint256)", "is": 44}
    found: 44
- [ok] staff-theos: the theos staff supply is 44
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "THEOS_STAFF_SUPPLY()(uint256)", "is": 44}
    found: 44
- [ok] count-up-community: the community counter only rises
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "line": 293, "has": "communityMintCount += tokenCount;"}
    found: /contracts/SavageDroids.sol lines 293-293: communityMintCount += tokenCount;
- [ok] count-up-theos: the theos counter only rises
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "line": 299, "has": "theosMintCount += tokenCount;"}
    found: /contracts/SavageDroids.sol lines 299-299: theosMintCount += tokenCount;
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "has": "1626ba7e", "absent": true}
    found: absent in 24,165 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "has": "20c13b0b", "absent": true}
    found: absent in 24,165 bytes
- [ok] signer-code: the signer is an account with no code at the block
    {"code": "0xd974c841ff9ad100a992555f4587ca61c838e6aa", "is": "empty"}
    found: empty, 0 bytes
- [ok] total-supply: 4,970 tokens are outstanding
    {"call": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "totalSupply()(uint256)", "is": 4970}
    found: 4970
- [ok] module-mint: mintToken is open only to a module the owner enables, and checks no signature
    {"source": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "file": "contracts/SavageDroids.sol", "lines": [227, 233], "has": "require(moduleContracts[msg.sender]);"}
    found: /contracts/SavageDroids.sol lines 227-233: function mintToken(address recipient, uint256 tokenId, uint256 factionId) external { require(moduleContracts[msg.sender]
- [ok] mint-selector: the deployed code carries the presale mint
    {"selector": "0xa6794dec66df7d8b69752956df1b28ca93f77cd7", "fn": "mintPresale(uint256,uint256,uint256,bytes)"}
    found: 0x5abc5632 present
