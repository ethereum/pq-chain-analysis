# The author proposes: not-affected

No signature can pass the check in reduceStakingDays, today or under EIP-8151: the hash it recovers from includes the signature itself (lines 126-127), so no key can sign it; the stored signer is also unset (zero), and recover reverts rather than return zero. Setting a signer (the owner is a live account) does not reopen it, since the circular hash stays. The function also writes the reduced days only to a memory copy (line 136), so even a passing call changes no stake. Withdrawals (lines 91-109) need no signature.

# The author's checks, as run

- [ok] hash-includes-sig: the signed hash includes the signature bytes themselves
    {"source": "0x2a42a8768e1160f61efe53e7900bd4231feab70b", "file": "project:/contracts/DigiNationNFTStake.sol", "line": 126, "has": "bytes32 message = keccak256(abi.encodePacked(_msgSender(), _stakingToken, _tokenId, _orderId, _reduceDays, _time, _sig));"}
    found: project:/contracts/DigiNationNFTStake.sol lines 126-126: bytes32 message = keccak256(abi.encodePacked(_msgSender(), _stakingToken, _tokenId, _orderId, _reduceDays, _time, _sig))
- [ok] recover-same-sig: the same signature is recovered against that hash and compared with the stored signer
    {"source": "0x2a42a8768e1160f61efe53e7900bd4231feab70b", "file": "project:/contracts/DigiNationNFTStake.sol", "line": 127, "has": "require(message.recover(_sig) == _msgSigner, \"Signature verification failed\");"}
    found: project:/contracts/DigiNationNFTStake.sol lines 127-127: require(message.recover(_sig) == _msgSigner, "Signature verification failed");
- [ok] signer-unset: the stored signer is unset at the block
    {"call": "0xac78e155800adc32b511a1a499111ffadbfdbfe7", "fn": "_msgSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] recover-reverts: recover reverts on an invalid signature instead of returning the zero address
    {"source": "0x2a42a8768e1160f61efe53e7900bd4231feab70b", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [26, 27], "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 26-27: } else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");
- [ok] owner: the contract's owner at the block
    {"call": "0xac78e155800adc32b511a1a499111ffadbfdbfe7", "fn": "owner()(address)", "is": "0x3dbf55dffc10ae14ee0467394ca00ad970793ab5"}
    found: 0x3dbf55dffc10ae14ee0467394ca00ad970793ab5
- [ok] owner-live: the owner is an account that has sent transactions
    {"nonce": "0x3dbf55dffc10ae14ee0467394ca00ad970793ab5", "is": 165}
    found: 165
- [ok] setter: the owner can set the signer
    {"source": "0x2a42a8768e1160f61efe53e7900bd4231feab70b", "file": "project:/contracts/DigiNationNFTStake.sol", "lines": [62, 67], "has": "function setMsgSigner(address newMsgSigner) public onlyOwner {"}
    found: project:/contracts/DigiNationNFTStake.sol lines 62-67: function setMsgSigner(address newMsgSigner) public onlyOwner { require(newMsgSigner != address(0), "msgSigner can't be a
- [ok] memory-only: reduceStakingDays changes only a memory copy of the stake
    {"source": "0x2a42a8768e1160f61efe53e7900bd4231feab70b", "file": "project:/contracts/DigiNationNFTStake.sol", "lines": [129, 136], "has": "StakedTokenData memory tokenData = _stakedTokens[_stakingToken][_tokenId];"}
    found: project:/contracts/DigiNationNFTStake.sol lines 129-136: StakedTokenData memory tokenData = _stakedTokens[_stakingToken][_tokenId]; require(tokenData.staker == _stakeMsgSender()
- [ok] withdraw: withdraw checks only the caller, with no signature
    {"source": "0x2a42a8768e1160f61efe53e7900bd4231feab70b", "file": "project:/contracts/DigiNationNFTStake.sol", "lines": [91, 109], "has": "function withdraw(address _stakingToken, uint256[] calldata _tokenIds) external nonReentrant {"}
    found: project:/contracts/DigiNationNFTStake.sol lines 91-109: function withdraw(address _stakingToken, uint256[] calldata _tokenIds) external nonReentrant { require(address(_stakingT
