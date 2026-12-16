# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token claims stop if the oracle key's account moves to real code

Contract: ETHClaim 0x2d8507079ddac96612a317aa4d9d54bfb402932b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d8507079ddac96612a317aa4d9d54bfb402932b#code)

Why this severity: Nothing breaks unless the oracle's account takes real code, and the owner can replace the oracle key first.

What happens: This contract pays out a token, named MockTEST, to a recipient when one stored oracle key signs the claim with ECDSA. If the oracle's account moves to real code, claims stop until the owner sets a new key; an EIP-7702 delegation keeps working. The owner can also withdraw the tokens.

What the team can do: Replace the oracle key with setOracle before the oracle's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0x2d8507079ddac96612a317aa4d9d54bfb402932b#code) recovers the signer with ECDSA and reverts unless it is the stored oracle.
- The [owner](https://etherscan.io/address/0xb590964de90e21279cd4638088efbbaa8cdaa56f) can replace the oracle with setOracle and withdraw any token with recoverERC20.

# Sentences of What happens

- what-1: This contract pays out a token, named MockTEST, to a recipient when one stored oracle key signs the claim with ECDSA.  (checks: ecdsa, cmp, pay, token, tokenname, oracle)
- what-2: If the oracle's account moves to real code, claims stop until the owner sets a new key; an EIP-7702 delegation keeps working.  (checks: ecdsa, cmp, rotate, owner)
- what-3: The owner can also withdraw the tokens.  (checks: recover, bal)

# Other parts and their checks

- evidence-1: checks ecdsa, cmp
- evidence-2: checks rotate, recover, owner
- justification: checks ecdsa, cmp, rotate, owner, ownernonce
- action: checks rotate, owner, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: claim recovers the signer of the EIP-712 claim with ECDSA
    {"source": "0x2d8507079ddac96612a317aa4d9d54bfb402932b", "file": "src/ETHClaim.sol", "line": 51, "has": "address signer = ECDSA.recover(hash, signature);"}
    found: src/ETHClaim.sol lines 51-51: address signer = ECDSA.recover(hash, signature);
- [ok] cmp: the recovered signer must be the stored oracle
    {"source": "0x2d8507079ddac96612a317aa4d9d54bfb402932b", "file": "src/ETHClaim.sol", "line": 52, "has": "if (signer != oracle) revert InvalidSignature();"}
    found: src/ETHClaim.sol lines 52-52: if (signer != oracle) revert InvalidSignature();
- [ok] pay: a valid claim transfers the token to the recipient
    {"source": "0x2d8507079ddac96612a317aa4d9d54bfb402932b", "file": "src/ETHClaim.sol", "line": 58, "has": "vultToken.safeTransfer(recipient, amount);"}
    found: src/ETHClaim.sol lines 58-58: vultToken.safeTransfer(recipient, amount);
- [ok] rotate: the owner can replace the oracle key
    {"source": "0x2d8507079ddac96612a317aa4d9d54bfb402932b", "file": "src/ETHClaim.sol", "lines": [34, 37], "has": "function setOracle(address _oracle) external onlyOwner"}
    found: src/ETHClaim.sol lines 34-37: function setOracle(address _oracle) external onlyOwner { if (_oracle == address(0)) revert ZeroAddress(); oracle = _orac
- [ok] recover: the owner can send any token amount held here to itself
    {"source": "0x2d8507079ddac96612a317aa4d9d54bfb402932b", "file": "src/ETHClaim.sol", "lines": [68, 70], "has": "function recoverERC20(address token, uint256 amount) external onlyOwner"}
    found: src/ETHClaim.sol lines 68-70: function recoverERC20(address token, uint256 amount) external onlyOwner { IERC20(token).safeTransfer(owner(), amount); }
- [ok] oracle: the stored oracle key at the block
    {"call": "0x2d8507079ddac96612a317aa4d9d54bfb402932b", "fn": "oracle()(address)", "is": "0xe3f0322f0ae9c1a8a23007a7b702947460ad382d"}
    found: 0xe3f0322f0ae9c1a8a23007a7b702947460ad382d
- [ok] oraclecode: the oracle account has no code at the block
    {"code": "0xe3f0322f0ae9c1a8a23007a7b702947460ad382d", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner who can call setOracle and recoverERC20
    {"call": "0x2d8507079ddac96612a317aa4d9d54bfb402932b", "fn": "owner()(address)", "is": "0xb590964de90e21279cd4638088efbbaa8cdaa56f"}
    found: 0xb590964de90e21279cd4638088efbbaa8cdaa56f
- [ok] ownernonce: the owner account has sent 22 transactions, so it is a live key
    {"nonce": "0xb590964de90e21279cd4638088efbbaa8cdaa56f", "is": 22}
    found: 22
- [ok] token: the token claims pay out
    {"call": "0x2d8507079ddac96612a317aa4d9d54bfb402932b", "fn": "vultToken()(address)", "is": "0x192396df2ffc53f7f1c0c9f8cf9415e0f2b41697"}
    found: 0x192396df2ffc53f7f1c0c9f8cf9415e0f2b41697
- [ok] tokenname: the payout token is named MockTEST
    {"call": "0x192396df2ffc53f7f1c0c9f8cf9415e0f2b41697", "fn": "name()(string)", "is": "MockTEST"}
    found: MockTEST
- [ok] bal: the contract holds 99,999,827 MockTEST
    {"call": "0x192396df2ffc53f7f1c0c9f8cf9415e0f2b41697", "fn": "balanceOf(address)(uint256)", "args": ["0x2d8507079ddac96612a317aa4d9d54bfb402932b"], "is": "99999827000000000000000000"}
    found: 99999827000000000000000000
