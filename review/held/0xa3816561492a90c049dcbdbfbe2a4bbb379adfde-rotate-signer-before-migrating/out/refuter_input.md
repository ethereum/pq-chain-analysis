# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
StakingManager boost deposits stop if the signer's account takes real code

Contract: StakingManager 0xa3816561492a90c049dcbdbfbe2a4bbb379adfde
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code)

Why this severity: Breaks only if the trusted signer's account takes real code; the owner can replace the key first.

What happens: The proxy's depositBoost requires an ECDSA recovery to equal the stored trusted signer. The signer is unset; the live owner can set one and staking is open. If the signer's account takes real code, depositBoost reverts until the owner replaces it; an EIP-7702 delegation keeps working.

What the team can do: Set the trusted signer with setTrustedSigner, and replace it before that account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [StakingManager](https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code) recovers each boost signature with ecrecover and compares it with trustedSigner.
- [setTrustedSigner](https://etherscan.io/address/0x85cd626185e187a5b09f21b7507910c5652cca0b#code) is owner-only; the owner has no code and has sent transactions.
- [The proxy](https://etherscan.io/address/0xa3816561492a90c049dcbdbfbe2a4bbb379adfde#readContract) reports trustedSigner() zero, owner() 0xE9EE…, endBlock() 32,689,000 and holds the staked HGD tokens.

# Sentences of What happens

- what-1: The proxy's depositBoost requires an ECDSA recovery to equal the stored trusted signer.  (checks: impl-slot, deposit-boost-src, message-src, recover-src, split-src, compare-src, signer-src)
- what-2: The signer is unset; the live owner can set one and staking is open.  (checks: signer, signer-slot, owner, owner-code, owner-nonce, setter-src, setter-ok, end-block)
- what-3: If the signer's account takes real code, depositBoost reverts until the owner replaces it; an EIP-7702 delegation keeps working.  (checks: compare-src, recover-src, spec, setter-src, owner, owner-code, owner-nonce, setter-ok)

# Other parts and their checks

- evidence-1: checks deposit-boost-src, recover-src, split-src, compare-src, signer-src, probe-mismatch, probe-match
- evidence-2: checks setter-src, onlyowner-src, owner, owner-code, owner-nonce, setter-guard, setter-ok
- evidence-3: checks signer, owner, end-block, tokens-staked, hgd-balance, token-symbol
- justification: checks compare-src, recover-src, setter-src, owner, owner-code, owner-nonce, signer, end-block
- action: checks setter-src, onlyowner-src, owner, owner-code, owner-nonce, signer, setter-ok, setter-guard, end-block
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl-slot: the EIP-1967 implementation slot points at StakingManager 0x85cd6261
    {"storage": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000085cd626185e187a5b09f21b7507910c5652cca0b"}
    found: 0x00000000000000000000000085cd626185e187a5b09f21b7507910c5652cca0b
- [ok] admin-slot: the proxy admin is the ProxyAdmin contract 0xe71e254e
    {"storage": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x000000000000000000000000e71e254e06192d2fc5429a36acb5af34b0463d46"}
    found: 0x000000000000000000000000e71e254e06192d2fc5429a36acb5af34b0463d46
- [ok] admin-owner: the ProxyAdmin is owned by the same account as the proxy's owner
    {"call": "0xe71e254e06192d2fc5429a36acb5af34b0463d46", "fn": "owner()(address)", "is": "0xe9eee3b0396f1c5bf78224052342ab20e37b5551"}
    found: 0xe9eee3b0396f1c5bf78224052342ab20e37b5551
- [ok] owner: the owner that can call setTrustedSigner at the block
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "owner()(address)", "is": "0xe9eee3b0396f1c5bf78224052342ab20e37b5551"}
    found: 0xe9eee3b0396f1c5bf78224052342ab20e37b5551
- [ok] owner-code: the owner account has no code at the block
    {"code": "0xe9eee3b0396f1c5bf78224052342ab20e37b5551", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent transactions and is live
    {"nonce": "0xe9eee3b0396f1c5bf78224052342ab20e37b5551", "min": 1}
    found: 17
- [ok] signer: the stored trusted signer is unset at the block
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "trustedSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-slot: storage slot 117, the signer slot the probes override, is zero at the block
    {"storage": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "slot": "0x0000000000000000000000000000000000000000000000000000000000000075", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] end-block: staking ends at block 32,689,000, above the pinned block, so depositBoost is open
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "endBlock()(uint256)", "is": 32689000}
    found: 32689000
- [ok] deposit-boost-src: depositBoost is the signature-gated boost deposit entry
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "lines": [85, 96], "has": "function depositBoost(uint256 _amount, bytes memory signature) external"}
    found: contracts/StakingManager.sol lines 85-96: function depositBoost(uint256 _amount, bytes memory signature) external { require(block.number < endBlock, 'staking has 
- [ok] message-src: the signed message binds the caller and the amount
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "line": 90, "has": "keccak256(abi.encodePacked(msg.sender, _amount, \"Honggildong\"))"}
    found: contracts/StakingManager.sol lines 90-90: bytes32 messageHash = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(abi.encodePacked(msg.send
- [ok] compare-src: the recovered address must equal the stored trusted signer or the call reverts
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "line": 92, "has": "require(recoveredSigner == trustedSigner, \"Invalid signature\");"}
    found: contracts/StakingManager.sol lines 92-92: require(recoveredSigner == trustedSigner, "Invalid signature");
- [ok] recover-src: the signer is recovered with the ecrecover precompile
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "line": 232, "has": "return ecrecover(hash, v, r, s);"}
    found: contracts/StakingManager.sol lines 232-232: return ecrecover(hash, v, r, s);
- [ok] split-src: the signature must be 65 bytes
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "lines": [235, 243], "has": "require(sig.length == 65, \"Invalid signature length\");"}
    found: contracts/StakingManager.sol lines 235-243: function splitSignature(bytes memory sig) internal pure returns (uint8 v, bytes32 r, bytes32 s) { require(sig.length == 
- [ok] signer-src: the trusted signer is a storage variable
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "line": 43, "has": "address public trustedSigner;"}
    found: contracts/StakingManager.sol lines 43-43: address public trustedSigner; // Signer address for verifying boost deposits
- [ok] setter-src: setTrustedSigner, onlyOwner, replaces the stored signer
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "lines": [298, 300], "has": "function setTrustedSigner(address _trustedSigner) external onlyOwner"}
    found: contracts/StakingManager.sol lines 298-300: function setTrustedSigner(address _trustedSigner) external onlyOwner { trustedSigner = _trustedSigner; }
- [ok] onlyowner-src: onlyOwner rejects any caller other than owner()
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "lines": [55, 57], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 55-57: function _checkOwner() internal view virtual { require(owner() == _msgSender(), "Ownable: caller is not the owner"); }
- [ok] setter-guard: a non-owner cannot replace the signer
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "setTrustedSigner(address)", "args": ["0x000000000000000000000000000000000000dEaD"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] setter-ok: the owner's call to setTrustedSigner passes at the block
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "data": "0x56a1c701000000000000000000000000000000000000000000000000000000000000dead", "from": "0xE9EEE3b0396f1C5bF78224052342Ab20E37B5551", "reverts": false}
    found: 0x
- [skip] spec: the pinned EIP text returns empty output for an account with real code, except an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] boost-mult: the boosted reward multiplier is 0 at the block
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "boostedRewardMultiplier()(uint256)", "is": 0}
    found: 0
- [ok] harvest-lock: harvesting is locked at the block
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "harvestLock()(bool)", "is": true}
    found: True
- [ok] stake-token: the staked token is 0x01fdcf7e
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "stakeToken()(address)", "is": "0x01fdcf7efac83861ca12503c2acfbace99fea220"}
    found: 0x01fdcf7efac83861ca12503c2acfbace99fea220
- [ok] token-symbol: the staked token is HGD
    {"call": "0x01fdcf7efac83861ca12503c2acfbace99fea220", "fn": "symbol()(string)", "is": "HGD"}
    found: HGD
- [ok] tokens-staked: the proxy records staked tokens
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "tokensStaked()(uint256)", "is": 18214463379051000000000000000000}
    found: 18214463379051000000000000000000
- [ok] hgd-balance: the proxy holds the staked HGD tokens
    {"call": "0x01fdcf7efac83861ca12503c2acfbace99fea220", "fn": "balanceOf(address)(uint256)", "args": ["0xa3816561492a90c049dcbdbfbe2a4bbb379adfde"], "is": 18214463379051000000000000000000}
    found: 18214463379051000000000000000000
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "has": "1626ba7e", "absent": true}
    found: absent in 8,018 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy ERC-1271 selector
    {"bytecode": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "has": "20c13b0b", "absent": true}
    found: absent in 8,018 bytes
- [ok] probe-mismatch: with the signer slot set to another address, a zero signature is refused with Invalid signature
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "depositBoost(uint256,bytes)", "args": [1, "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"], "from": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "override": {"0xa3816561492a90c049dcbdbfbe2a4bbb379adfde": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000075": "0x000000000000000000000000000000000000000000000000000000000000dead"}}}, "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] probe-match: with the signer slot set to the test key, its signature passes the signer check and reaches the token transfer
    {"call": "0xa3816561492a90c049dcbdbfbe2a4bbb379adfde", "fn": "depositBoost(uint256,bytes)", "args": [1, "0x44d7018f7592917438550c4166324d77f3b6af4686b5cd7f56be1ef58366886110a607fc0d40686996b4c8a15b15d2239f8b70eeb5088ceb098ca8311a1dd0861c"], "from": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "override": {"0xa3816561492a90c049dcbdbfbe2a4bbb379adfde": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000075": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}}}, "reverts_with": "ERC20: insufficient allowance"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC20: insufficient allowance', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000)
- [ok] deposit-src: plain deposit needs no signature
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "line": 74, "has": "function deposit(uint256 _amount) external"}
    found: contracts/StakingManager.sol lines 74-74: function deposit(uint256 _amount) external {
- [ok] withdraw-src: withdraw needs no signature
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "line": 138, "has": "function withdraw() external"}
    found: contracts/StakingManager.sol lines 138-138: function withdraw() external {
- [ok] set-mult-src: the owner can set the boosted multiplier
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "lines": [293, 295], "has": "function setBoostedRewardMultiplier(uint256 _multiplier) external onlyOwner"}
    found: contracts/StakingManager.sol lines 293-295: function setBoostedRewardMultiplier(uint256 _multiplier) external onlyOwner { require(_multiplier >= 1, "Multiplier must
- [ok] set-end-src: the owner can reopen or close the deposit window
    {"source": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "file": "contracts/StakingManager.sol", "lines": [261, 263], "has": "function setEndBlock(uint _endBlock) external onlyOwner"}
    found: contracts/StakingManager.sol lines 261-263: function setEndBlock(uint _endBlock) external onlyOwner { endBlock = _endBlock; }
- [ok] impl-locked: the implementation's initializers are disabled at its own address
    {"storage": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] impl-owner: the implementation was never initialized itself
    {"call": "0x85cd626185e187a5b09f21b7507910c5652cca0b", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
