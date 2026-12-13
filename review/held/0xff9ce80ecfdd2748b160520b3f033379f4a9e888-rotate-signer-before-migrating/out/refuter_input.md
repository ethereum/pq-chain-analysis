# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
New bond locks stop if the signer key's account moves to real code

Contract: LiquidityBondLockerV3 0xff9ce80ecfdd2748b160520b3f033379f4a9e888 · project energi-core
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code)

Why this severity: Nothing breaks unless the signer key's account takes real code; the owner Safe can replace the key first.

What happens: Users lock bond positions through an approval signed by the stored signer key. This contract accepted 10, none in the 1.88 million blocks before the finding's block. If that key's account takes real code, locking stops until the owner Safe sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer key with setSigner before moving that key's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code) recovers each lock approval with ECDSA and requires it to match the stored signer.
- setSigner replaces the key; a [Safe that needs 3 owners](https://etherscan.io/address/0x60ce6f9071462af38ad20aa22d9934a528d97ec5) owns this contract.
- [The same code](https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code) lets a user unlock a position by owning its bond NFT; no signature is checked.

# Sentences of What happens

- what-1: Users lock bond positions through an approval signed by the stored signer key.  (checks: recover, verify)
- what-2: This contract accepted 10, none in the 1.88 million blocks before the finding's block.  (checks: nonce-now, nonce-last, nonce-before)
- what-3: If that key's account takes real code, locking stops until the owner Safe sets a new key; an EIP-7702 delegation keeps working.  (checks: verify, ecdsa-op, setter, owner)

# Other parts and their checks

- evidence-1: checks recover, verify
- evidence-2: checks setter, owner, safe-threshold
- evidence-3: checks unlock, unlock-body
- justification: checks verify, setter, owner
- action: checks setter, owner
- whose (users): checks pull, rewards, gmi-balance
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "energi-core"}

# The author's checks, as run

- [ok] recover: each lock approval is recovered with ECDSA
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "line": 420, "has": "address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);"}
    found: contracts/LiquidityBondLockerV3.sol lines 420-420: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
- [ok] verify: the recovered address must equal the stored signer
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "line": 422, "has": "require(recoveredSigner == signer, \"LiquidityBondLocker: Invalid signature\");"}
    found: contracts/LiquidityBondLockerV3.sol lines 422-422: require(recoveredSigner == signer, "LiquidityBondLocker: Invalid signature");
- [ok] hashed: the signed message binds the bond's base position, the amounts, this contract, the nonce and the caller
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "lines": [416, 418], "has": "abi.encodePacked(basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.sender)"}
    found: contracts/LiquidityBondLockerV3.sol lines 416-418: bytes32 msgHash = keccak256( abi.encodePacked(basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.send
- [ok] ecdsa-op: the signature library recovers through the ecrecover opcode, which charges schedule gas and gives the precompile no fixed amount
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] erc1271: the final ERC-1271 selector is absent from the runtime code
    {"selector": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] setter: setSigner replaces the stored key and needs the owner
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "lines": [634, 641], "has": "function setSigner(address _newSigner) external onlyOwner {"}
    found: contracts/LiquidityBondLockerV3.sol lines 634-641: function setSigner(address _newSigner) external onlyOwner { require(_newSigner != address(0), "LiquidityBondLocker: Inva
- [ok] owner: the owner that can call setSigner is the Safe
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "owner()(address)", "is": "0x60Ce6F9071462af38Ad20aA22D9934A528D97ec5"}
    found: 0x60ce6f9071462af38ad20aa22d9934a528d97ec5
- [ok] safe-threshold: the owner Safe needs 3 of its owners
    {"call": "0x60ce6f9071462af38ad20aa22d9934a528d97ec5", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] signer: the stored signer key is set
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "signer()(address)", "is": "0x300b46f9dD871D2acA4f36a833f02274B3989912"}
    found: 0x300b46f9dd871d2aca4f36a833f02274b3989912
- [ok] signer-code: the signer's account has no code at the block
    {"code": "0x300b46f9dd871d2aca4f36a833f02274b3989912", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce-now: 10 signed lock approvals have been accepted in total
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "nonce()(uint256)", "is": 10}
    found: 10
- [ok] nonce-last: the nonce was already 10 at block 24,550,000, so no lock was accepted in the 1,888,999 blocks after it
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "nonce()(uint256)", "is": 10, "at": 24550000}
    found: 10
- [ok] nonce-before: the 10th lock was accepted between blocks 24,525,000 and 24,550,000
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "nonce()(uint256)", "is": 9, "at": 24525000}
    found: 9
- [ok] paused: the contract is not paused
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] base-1: bond 1 has the base position its lock path requires
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "basePositions(uint256)(uint256)", "args": ["1"], "is": 7}
    found: 7
- [ok] base-2: bond 2 has one too
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "basePositions(uint256)(uint256)", "args": ["2"], "is": 5}
    found: 5
- [ok] bond-1: bond 1 is active on this copy
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "bonds(uint256)(uint256,address,address,address,uint256,uint256,int24,int24,uint256,uint256,uint256,uint256,uint256,bool,address,bool)", "args": ["1"], "is": [1, "0xaf05a0f6cae12da1a1d5967938e6f44cf46e1099", "0x044e874f23f9a7e5dad696554a116c4bb62fecb7", "0x411099c0b413f4feddb10edf6a8be63bd321311c", 50000000, 3000, -887220, 887220, 0, 0, 1, 2395699200, 10000, true, "0x3b5b6861b6bcbf898f7286bd330589059e7acdfb", true]}
    found: 1, 0xaf05a0f6cae12da1a1d5967938e6f44cf46e1099, 0x044e874f23f9a7e5dad696554a116c4bb62fecb7, 0x411099c0b413f4feddb10edf6a8be63bd321311c, 50000000, 3000, -887220, 887220, 0, 0, 1, 2395699200, 10000, True
- [ok] bond-2: bond 2 is active too
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "bonds(uint256)(uint256,address,address,address,uint256,uint256,int24,int24,uint256,uint256,uint256,uint256,uint256,bool,address,bool)", "args": ["2"], "is": [2, "0x318161d4d892003479bcd8aec6319f6a5939fe98", "0x044e874f23f9a7e5dad696554a116c4bb62fecb7", "0xdac17f958d2ee523a2206206994597c13d831ec7", 50000000, 3000, -887220, 887220, 0, 0, 1, 2395699200, 10000, true, "0x2d30c2b3e4168d8d46526f657717781aff61fd25", true]}
    found: 2, 0x318161d4d892003479bcd8aec6319f6a5939fe98, 0x044e874f23f9a7e5dad696554a116c4bb62fecb7, 0xdac17f958d2ee523a2206206994597c13d831ec7, 50000000, 3000, -887220, 887220, 0, 0, 1, 2395699200, 10000, True
- [ok] unlock: unlocking checks the caller owns the position's bond NFT
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "lines": [312, 316], "has": "require(lpBond.ownerOf(_lpBondTokenId) == _msgSender(), \"LiquidityBondLocker: Not owner\");"}
    found: contracts/LiquidityBondLockerV3.sol lines 312-316: function unlockPosition(uint256 _lpBondTokenId, uint256 _bondId) external nonReentrant whenNotPaused { Bond storage bond
- [ok] unlock-body: the whole unlock body, pinned from its first line to this last statement, never verifies a signature
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "lines": [312, 348], "has": "emit PositionUnlocked(_lpBondTokenId, uniswapV3PositionId, bond.bondId, _msgSender());"}
    found: contracts/LiquidityBondLockerV3.sol lines 312-348: function unlockPosition(uint256 _lpBondTokenId, uint256 _bondId) external nonReentrant whenNotPaused { Bond storage bond
- [ok] pull: a lock pulls the caller's own tokens through the contract
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "line": 270, "has": "curToken0.transferFrom(_msgSender(), address(this), _amount0 * numberOfBonds);"}
    found: contracts/LiquidityBondLockerV3.sol lines 270-270: curToken0.transferFrom(_msgSender(), address(this), _amount0 * numberOfBonds);
- [ok] rewards: rewards are paid from the contract's GMI to the caller
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "line": 340, "has": "gmi.transfer(_msgSender(), rewards0);"}
    found: contracts/LiquidityBondLockerV3.sol lines 340-340: gmi.transfer(_msgSender(), rewards0);
- [ok] gmi-token: the rewards token this copy pays is the GMI at 0x044e874f
    {"call": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "fn": "gmi()(address)", "is": "0x044E874f23F9a7e5Dad696554A116C4Bb62fEcB7"}
    found: 0x044e874f23f9a7e5dad696554a116c4bb62fecb7
- [ok] gmi-balance: the copy holds 886,565,421,157,917 of GMI's smallest units, the pool rewards are paid from
    {"call": "0x044e874f23f9a7e5dad696554a116c4bb62fecb7", "fn": "balanceOf(address)(uint256)", "args": ["0xff9ce80ecfdd2748b160520b3f033379f4a9e888"], "is": 886565421157917}
    found: 886565421157917
- [ok] gmi-decimals: GMI has 18 decimals, so the balance is about 0.0009 GMI
    {"call": "0x044e874f23f9a7e5dad696554a116c4bb62fecb7", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] eth-balance: the copy holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xff9ce80ecfdd2748b160520b3f033379f4a9e888"], "is": 0}
    found: 0
- [ok] team: the verified source names Energi Core as its author
    {"source": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "file": "contracts/LiquidityBondLockerV3.sol", "line": 25, "has": "@author Energi Core"}
    found: contracts/LiquidityBondLockerV3.sol lines 25-25: * @author Energi Core
- [ok] impl-owner: the implementation alone is uninitialized
    {"call": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-signer: no signer is set on the implementation itself
    {"call": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "fn": "signer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-nonce: the implementation itself has accepted no locks
    {"call": "0x314b600280591d72d6070c5a5793b587fd7f5bfc", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] impl-slot: the proxy's implementation slot points to LiquidityBondLockerV3
    {"storage": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x314b600280591d72d6070c5a5793b587fd7f5bfc"}
    found: 0x000000000000000000000000314b600280591d72d6070c5a5793b587fd7f5bfc
