# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Automated swaps stop for session keys whose accounts take real code

Contract: PolicyExecutor 0xe5e0f024d8edc1f890e245be302402610c34da33
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code)

Why this severity: Breaks only if a session key's account moves to real code; its user can revoke that session and set a new key.

What happens: This contract lets an authorized keeper swap a user's tokens within the user's limits, if the session key the user chose signs the swap with ECDSA. If that key's account takes real code, its swaps stop; an EIP-7702 delegation keeps working.

What the team can do: Revoke the session and create one with a new session key before that key's account moves to real code.

Evidence:
- [_validateAndPrepare](https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code) recovers the signer with ECDSA and requires it to equal the session's stored key.
- [revokeSession and createSession](https://etherscan.io/address/0xe5e0f024d8edc1f890e245be302402610c34da33#code) let the user end a session and open one with another key.

# Sentences of What happens

- what-1: This contract lets an authorized keeper swap a user's tokens within the user's limits, if the session key the user chose signs the swap with ECDSA.  (checks: keeper, recover, pull)
- what-2: If that key's account takes real code, its swaps stop; an EIP-7702 delegation keeps working.  (checks: recover)

# Other parts and their checks

- evidence-1: checks recover
- evidence-2: checks revoke, create
- justification: checks recover, revoke, create
- action: checks revoke, create
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the swap signature is recovered with ECDSA and must equal the session's stored key
    {"source": "0xe5e0f024d8edc1f890e245be302402610c34da33", "file": "src/PolicyExecutor.sol", "lines": [374, 375], "has": "require(signer == session.sessionKey, \"Invalid signature\");"}
    found: src/PolicyExecutor.sol lines 374-375: address signer = digest.recover(signature); require(signer == session.sessionKey, "Invalid signature");
- [ok] pull: the swap pulls the tokens from the session's user
    {"source": "0xe5e0f024d8edc1f890e245be302402610c34da33", "file": "src/PolicyExecutor.sol", "line": 400, "has": "IERC20(tokenIn).safeTransferFrom(session.user, address(this), amountIn);"}
    found: src/PolicyExecutor.sol lines 400-400: IERC20(tokenIn).safeTransferFrom(session.user, address(this), amountIn);
- [ok] keeper: only an authorized keeper can execute a swap, when the contract is not paused
    {"source": "0xe5e0f024d8edc1f890e245be302402610c34da33", "file": "src/PolicyExecutor.sol", "line": 418, "has": "external nonReentrant notPaused onlyKeeper returns (uint256 amountOut)"}
    found: src/PolicyExecutor.sol lines 418-418: ) external nonReentrant notPaused onlyKeeper returns (uint256 amountOut) {
- [ok] revoke: the session's user can deactivate it
    {"source": "0xe5e0f024d8edc1f890e245be302402610c34da33", "file": "src/PolicyExecutor.sol", "lines": [330, 334], "has": "session.active = false;"}
    found: src/PolicyExecutor.sol lines 330-334: function revokeSession(bytes32 sessionId) external { Session storage session = sessions[sessionId]; require(session.user
- [ok] create: createSession stores a session key the caller chooses, with the caller as its user
    {"source": "0xe5e0f024d8edc1f890e245be302402610c34da33", "file": "src/PolicyExecutor.sol", "lines": [311, 313], "has": "sessionKey: sessionKey,"}
    found: src/PolicyExecutor.sol lines 311-313: sessions[sessionId] = Session({ user: msg.sender, sessionKey: sessionKey,
- [ok] paused: the contract is not paused at the block
    {"call": "0xe5e0f024d8edc1f890e245be302402610c34da33", "fn": "paused()(bool)", "is": false}
    found: False
