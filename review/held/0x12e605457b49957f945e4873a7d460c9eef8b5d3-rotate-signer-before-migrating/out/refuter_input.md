# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pool withdrawal signers must be replaced before moving to real code

Contract: MultiSigPoolV5 0x12e605457b49957f945e4873a7d460c9eef8b5d3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code)

Why this severity: Works until two signers move to real code; a 3-of-5 Safe can replace the signer set first.

What happens: This pool pays out ETH, tokens and fast withdrawals when two of its three stored signers sign with ECDSA. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. At the block it holds no ETH and no USDT.

What the team can do: Replace a signer key through the Safe with changeSigners before that signer's account moves to real code.

Evidence:
- [withdrawETH](https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code) recovers each signature with ECDSA and requires the signer to be in the stored list.
- [changeSigners](https://etherscan.io/address/0x12e605457b49957f945e4873a7d460c9eef8b5d3#code) replaces the three signers; only a 3-of-5 Safe may call it.

# Sentences of What happens

- what-1: This pool pays out ETH, tokens and fast withdrawals when two of its three stored signers sign with ECDSA.  (checks: recover-eth, recover-erc20, recover-fast, two, s0, s1, s2)
- what-2: A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.  (checks: recover-eth, allowed)
- what-3: At the block it holds no ETH and no USDT.  (checks: eth, usdt)

# Other parts and their checks

- evidence-1: checks recover-eth, allowed
- evidence-2: checks rotate, safe, threshold
- justification: checks recover-eth, two, rotate, safe, threshold, owners, s0code, s1code, s2code
- action: checks rotate, safe
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover-eth: withdrawETH recovers each signature with ECDSA
    {"source": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "file": "contracts/core/MultiSigPoolV5.sol", "line": 215, "has": "address signer = ECDSA.recover(operationHash, signatures[index]);"}
    found: contracts/core/MultiSigPoolV5.sol lines 215-215: address signer = ECDSA.recover(operationHash, signatures[index]);
- [ok] allowed: the recovered address must be one of the stored signers
    {"source": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "file": "contracts/core/MultiSigPoolV5.sol", "line": 217, "has": "require(isAllowedSigner(signer), \"not allowed signer\");"}
    found: contracts/core/MultiSigPoolV5.sol lines 217-217: require(isAllowedSigner(signer), "not allowed signer");
- [ok] recover-erc20: withdrawErc20 recovers each signature with ECDSA
    {"source": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "file": "contracts/core/MultiSigPoolV5.sol", "line": 260, "has": "address signer = ECDSA.recover(operationHash, signatures[index]);"}
    found: contracts/core/MultiSigPoolV5.sol lines 260-260: address signer = ECDSA.recover(operationHash, signatures[index]);
- [ok] recover-fast: factTransferErc20 recovers each signature with ECDSA
    {"source": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "file": "contracts/core/MultiSigPoolV5.sol", "line": 306, "has": "address signer = ECDSA.recover(operationHash, signatures[index]);"}
    found: contracts/core/MultiSigPoolV5.sol lines 306-306: address signer = ECDSA.recover(operationHash, signatures[index]);
- [ok] two: a withdrawal needs at least two signatures from two different signers
    {"source": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "file": "contracts/core/MultiSigPoolV5.sol", "lines": [206, 208], "has": "require(allSigners[0] != allSigners[1],\"can not be same signer\");"}
    found: contracts/core/MultiSigPoolV5.sol lines 206-208: require(allSigners.length >= 2, "invalid allSigners length"); require(allSigners.length == signatures.length, "invalid s
- [ok] rotate: changeSigners replaces the signer list and only SAFE_ADDRESS may call it
    {"source": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "file": "contracts/core/MultiSigPoolV5.sol", "lines": [89, 96], "has": "require(msg.sender == SAFE_ADDRESS, \"caller is not the SAFE_ADDRESS\");"}
    found: contracts/core/MultiSigPoolV5.sol lines 89-96: function changeSigners(address[] calldata allowedSigners) external { require(msg.sender == SAFE_ADDRESS, "caller is not 
- [ok] safe: the Safe that may replace the signers
    {"call": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "fn": "SAFE_ADDRESS()(address)", "is": "0xbe310053134c0ebba9ba8f084a5e6e289fc7fe0c"}
    found: 0xbe310053134c0ebba9ba8f084a5e6e289fc7fe0c
- [ok] threshold: the Safe needs 3 owner confirmations
    {"call": "0xbe310053134c0ebba9ba8f084a5e6e289fc7fe0c", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] owners: the Safe has five owners
    {"call": "0xbe310053134c0ebba9ba8f084a5e6e289fc7fe0c", "fn": "getOwners()(address[])", "is": ["0xa52bb0bebfadeda9dfffa3ba5ebfe86d9f6db321", "0xba430e784fe11adbc20fa1a99193eed87acd68c7", "0xc7f81b58ec3937d11bf4ba74c04ff69e944423f2", "0x86141432ba8f0ecf4d1180c728236674445b3a02", "0x27f05308f4b80242d3dca1d5e9c3ae976098e9c8"]}
    found: ('0xa52bb0bebfadeda9dfffa3ba5ebfe86d9f6db321', '0xba430e784fe11adbc20fa1a99193eed87acd68c7', '0xc7f81b58ec3937d11bf4ba74c04ff69e944423f2', '0x86141432ba8f0ecf4d1180c728236674445b3a02', '0x27f05308f4b8
- [ok] s0: first stored signer
    {"call": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "fn": "signers(uint256)(address)", "args": [0], "is": "0xf86aa0c8d9ba9c58382458c2c9920f5de7bcd750"}
    found: 0xf86aa0c8d9ba9c58382458c2c9920f5de7bcd750
- [ok] s1: second stored signer
    {"call": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "fn": "signers(uint256)(address)", "args": [1], "is": "0x150e44fbc63e41e11ce64b781de20a100d5a3a30"}
    found: 0x150e44fbc63e41e11ce64b781de20a100d5a3a30
- [ok] s2: third stored signer
    {"call": "0x12e605457b49957f945e4873a7d460c9eef8b5d3", "fn": "signers(uint256)(address)", "args": [2], "is": "0x61b08bcd54d86c678c753c39842da59bd47457ea"}
    found: 0x61b08bcd54d86c678c753c39842da59bd47457ea
- [ok] s0code: the first signer has no code
    {"code": "0xf86aa0c8d9ba9c58382458c2c9920f5de7bcd750", "is": "empty"}
    found: empty, 0 bytes
- [ok] s1code: the second signer has no code
    {"code": "0x150e44fbc63e41e11ce64b781de20a100d5a3a30", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2code: the third signer has no code
    {"code": "0x61b08bcd54d86c678c753c39842da59bd47457ea", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the pool holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x12e605457b49957f945e4873a7d460c9eef8b5d3"], "is": 0}
    found: 0
- [ok] usdt: the pool holds no USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x12e605457b49957f945e4873a7d460c9eef8b5d3"], "is": 0}
    found: 0
