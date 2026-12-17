# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT staking voucher signer must be replaced before it moves to real code

Contract: ERC721StakingUpgradeableV2 0x872b77628616c066b9506f23dfdb93bd1ba7f95f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code)

Why this severity: New stakes stop if the signer's account takes real code; the owner can replace that key first.

What happens: This staking contract takes Gemesis NFTs only with a voucher signed by one stored key; staking is open and it holds 1,138 NFTs. If that key's account takes real code, new stakes fail; an EIP-7702 delegation keeps working. Unstaking needs no signature.

What the team can do: Replace the signer with setSignerAddress, from an owner account with no code or delegation, before the signer's account takes code.

Evidence:
- [stakeBatch](https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code) recovers the voucher with ECDSA and requires the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code) lets the owner replace the signer key.

# Sentences of What happens

- what-1: This staking contract takes Gemesis NFTs only with a voucher signed by one stored key; staking is open and it holds 1,138 NFTs.  (checks: ecdsa, cmp, signer, open, nftbal)
- what-2: If that key's account takes real code, new stakes fail; an EIP-7702 delegation keeps working. Unstaking needs no signature.  (checks: ecdsa, unstake)

# Other parts and their checks

- evidence-1: checks ecdsa, cmp
- evidence-2: checks rotate, owner
- justification: checks ecdsa, cmp, rotate, owner, ownernonce
- action: checks rotate, eoaonly, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the voucher is recovered with ECDSA from (v, r, s)
    {"source": "0x97a268d4db491e4189c63974193d2578c16eb55a", "file": "ERC721StakingUpgradeableV2.sol", "lines": [2987, 2992], "has": "ECDSAUpgradeable.recover("}
    found: ERC721StakingUpgradeableV2.sol lines 2987-2992: ECDSAUpgradeable.recover( digest, signature.v, signature.r, signature.s );
- [ok] cmp: the recovered address must equal the stored signer
    {"source": "0x97a268d4db491e4189c63974193d2578c16eb55a", "file": "ERC721StakingUpgradeableV2.sol", "line": 2903, "has": "signer == signerAddress,"}
    found: ERC721StakingUpgradeableV2.sol lines 2903-2903: signer == signerAddress,
- [ok] rotate: the owner can replace the stored signer
    {"source": "0x97a268d4db491e4189c63974193d2578c16eb55a", "file": "ERC721StakingUpgradeableV2.sol", "lines": [3286, 3288], "has": "signerAddress = _signerAddress;"}
    found: ERC721StakingUpgradeableV2.sol lines 3286-3288: function setSignerAddress(address _signerAddress) external addressVerify onlyOwner{ signerAddress = _signerAddress; }
- [ok] eoaonly: functions with addressVerify, setSignerAddress included, revert for a caller with code
    {"source": "0x97a268d4db491e4189c63974193d2578c16eb55a", "file": "ERC721StakingUpgradeableV2.sol", "line": 2882, "has": "if (AddressUpgradeable.isContract(msg.sender)) revert(\"no bots here\");"}
    found: ERC721StakingUpgradeableV2.sol lines 2882-2882: if (AddressUpgradeable.isContract(msg.sender)) revert("no bots here");
- [ok] unstake: unstaking checks the caller, not a signature
    {"source": "0x97a268d4db491e4189c63974193d2578c16eb55a", "file": "ERC721StakingUpgradeableV2.sol", "line": 3006, "has": "if (stakedTokenInfo[tokenIds[i]].staker == msg.sender) {"}
    found: ERC721StakingUpgradeableV2.sol lines 3006-3006: if (stakedTokenInfo[tokenIds[i]].staker == msg.sender) {
- [ok] owner: the owner at the block
    {"call": "0x872b77628616c066b9506f23dfdb93bd1ba7f95f", "fn": "owner()(address)", "is": "0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e"}
    found: 0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e
- [ok] ownernonce: the owner key has sent transactions and is live
    {"nonce": "0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e", "is": 91}
    found: 91
- [ok] signer: the stored signer is 0x0f27...0944
    {"storage": "0x872b77628616c066b9506f23dfdb93bd1ba7f95f", "slot": "0x0000000000000000000000000000000000000000000000000000000000000139", "is": "0x0000000000000000000000000f2751db14175474c6852b58766df5a87cf60944"}
    found: 0x0000000000000000000000000f2751db14175474c6852b58766df5a87cf60944
- [ok] signercode: the signer's account has no code at the block
    {"code": "0x0f2751db14175474c6852b58766df5a87cf60944", "is": "empty"}
    found: empty, 0 bytes
- [ok] open: staking is open at the block
    {"call": "0x872b77628616c066b9506f23dfdb93bd1ba7f95f", "fn": "openStake()(bool)", "is": true}
    found: True
- [ok] end: the reward period ended on 2023-05-16
    {"call": "0x872b77628616c066b9506f23dfdb93bd1ba7f95f", "fn": "stakingEndTime()(uint256)", "is": 1684252800}
    found: 1684252800
- [ok] nftbal: the contract holds 1,138 Gemesis NFTs
    {"call": "0x85187e4d4681b06fa62338c54a61304057115a2f", "fn": "balanceOf(address)(uint256)", "args": ["0x872b77628616c066b9506f23dfdb93bd1ba7f95f"], "is": 1138}
    found: 1138
