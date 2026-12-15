# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
1INCH airdrop accounts must claim before taking real code

Contract: SignatureMerkleDrop128 0xe45007175249c645f28a8fff3eaeeceaada550cf
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe45007175249c645f28a8fff3eaeeceaada550cf#code)

Why this severity: A listed account that moves to real code before claiming loses its claim; the contract is empty now.

What happens: This airdrop pays a 1INCH allocation to the receiver a listed account signs for with ECDSA. An account that moves to real code can no longer claim; an EIP-7702 delegation keeps working. It holds no 1INCH and no ETH, so claims fail until someone refills it.

What the team can do: Claim any open allocation before moving the listed account to real code.

Evidence:
- [claim](https://etherscan.io/address/0xe45007175249c645f28a8fff3eaeeceaada550cf#code) recovers the account from the signature and checks it in the Merkle tree; rescueFunds is owner-only.

# Sentences of What happens

- what-1: This airdrop pays a 1INCH allocation to the receiver a listed account signs for with ECDSA.  (checks: recover, leaf, transfer, token)
- what-2: An account that moves to real code can no longer claim; an EIP-7702 delegation keeps working.  (checks: recover, leaf)
- what-3: It holds no 1INCH and no ETH, so claims fail until someone refills it.  (checks: bal, eth, transfer)

# Other parts and their checks

- evidence-1: checks recover, leaf, rescue-src, rescue-other
- justification: checks recover, leaf, bal, eth
- action: checks recover, leaf
- pattern PQ-16, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: claim recovers the account from an ECDSA signature over the receiver
    {"source": "0xe45007175249c645f28a8fff3eaeeceaada550cf", "file": "contracts/SignatureMerkleDrop128.sol", "lines": [36, 37], "has": "address account = ECDSA.recover(signedHash, signature);"}
    found: contracts/SignatureMerkleDrop128.sol lines 36-37: bytes32 signedHash = ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(receiver))); address account = ECDSA.recove
- [ok] leaf: the recovered account and amount must be a leaf of the Merkle tree
    {"source": "0xe45007175249c645f28a8fff3eaeeceaada550cf", "file": "contracts/SignatureMerkleDrop128.sol", "lines": [39, 41], "has": "bytes16 node = bytes16(keccak256(abi.encodePacked(account, amount)));"}
    found: contracts/SignatureMerkleDrop128.sol lines 39-41: bytes16 node = bytes16(keccak256(abi.encodePacked(account, amount))); (bool valid, uint256 index) = _verifyAsm(merklePro
- [ok] transfer: the allocation is paid from the contract's own balance to the receiver the account signed for
    {"source": "0xe45007175249c645f28a8fff3eaeeceaada550cf", "file": "contracts/SignatureMerkleDrop128.sol", "line": 43, "has": "IERC20(token).safeTransfer(receiver, amount);"}
    found: contracts/SignatureMerkleDrop128.sol lines 43-43: IERC20(token).safeTransfer(receiver, amount);
- [ok] token: the dropped token is 1INCH
    {"call": "0xe45007175249c645f28a8fff3eaeeceaada550cf", "fn": "token()(address)", "is": "0x111111111117dc0aa78b770fa6a738034120c302"}
    found: 0x111111111117dc0aa78b770fa6a738034120c302
- [ok] bal: the contract holds no 1INCH at the block
    {"call": "0x111111111117dc0aa78b770fa6a738034120c302", "fn": "balanceOf(address)(uint256)", "args": ["0xe45007175249c645f28a8fff3eaeeceaada550cf"], "is": 0}
    found: 0
- [ok] eth: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe45007175249c645f28a8fff3eaeeceaada550cf"], "is": 0}
    found: 0
- [ok] rescue-src: the owner can send out any amount of ETH or any token
    {"source": "0xe45007175249c645f28a8fff3eaeeceaada550cf", "file": "contracts/SignatureMerkleDrop128.sol", "lines": [107, 112], "has": "function rescueFunds(address token_, uint256 amount) external onlyOwner {"}
    found: contracts/SignatureMerkleDrop128.sol lines 107-112: function rescueFunds(address token_, uint256 amount) external onlyOwner { if (token_ == address(0)) { payable(msg.sender
- [ok] rescue-owner: the owner at the block can call rescueFunds
    {"call": "0xe45007175249c645f28a8fff3eaeeceaada550cf", "fn": "rescueFunds(address,uint256)()", "args": ["0x111111111117dc0aa78b770fa6a738034120c302", "0"], "from": "0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a", "is": ""}
    found: 
- [ok] rescue-other: anyone else is refused
    {"call": "0xe45007175249c645f28a8fff3eaeeceaada550cf", "fn": "rescueFunds(address,uint256)()", "args": ["0x111111111117dc0aa78b770fa6a738034120c302", "0"], "from": "0x0000000000000000000000000000000000000001", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the)
