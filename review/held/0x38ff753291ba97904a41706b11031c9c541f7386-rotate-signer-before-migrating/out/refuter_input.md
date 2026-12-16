# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
High scores stop if the score signer's account moves to real code

Contract: RetroRollers 0x38ff753291ba97904a41706b11031c9c541f7386
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code)

Why this severity: Breaks only if the score signer moves to real code; the owner can set a new signer, and none is set now.

What happens: A Roller's holder records a high score only with an ECDSA signature from the stored score signer. A signer whose account has real code stops counting; an EIP-7702 delegation keeps working. Today no signer or game token is set and no Roller exists, so no score can be recorded; the owner can set them.

What the team can do: Set a new score signer with setScoreSignerAddress before the signer's account moves to real code.

Evidence:
- [recordHighScore](https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code) recovers the signer with ecrecover and requires it to equal the stored scoreSigner.
- [setScoreSignerAddress](https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code) lets the owner or an operator replace the signer; at the block the signer is unset.

# Sentences of What happens

- what-1: A Roller's holder records a high score only with an ECDSA signature from the stored score signer.  (checks: ecdsa, match, holder)
- what-2: A signer whose account has real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, match)
- what-3: Today no signer or game token is set and no Roller exists, so no score can be recorded; the owner can set them.  (checks: signer, rolltoken, supply, attempt, setter, operator, owner)

# Other parts and their checks

- evidence-1: checks ecdsa, match
- evidence-2: checks setter, operator, owner, signer
- justification: checks ecdsa, match, setter, operator, owner, signer
- action: checks setter, operator, owner, ownereoa, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the score signature is recovered with ecrecover
    {"source": "0x38ff753291ba97904a41706b11031c9c541f7386", "file": "contracts/Scorekeeper.sol", "line": 92, "has": "address signer = ecrecover(digest, v, r, s);"}
    found: contracts/Scorekeeper.sol lines 92-92: address signer = ecrecover(digest, v, r, s);
- [ok] match: the recovered address must equal the stored scoreSigner and be non-zero
    {"source": "0x38ff753291ba97904a41706b11031c9c541f7386", "file": "contracts/Scorekeeper.sol", "lines": [94, 95], "has": "require(signer == scoreSigner, \"InvalidSignature\");"}
    found: contracts/Scorekeeper.sol lines 94-95: require(signer == scoreSigner, "InvalidSignature"); require(signer != address(0), "ECDSAInvalidSignature");
- [ok] holder: only the Roller's holder can record its score
    {"source": "0x38ff753291ba97904a41706b11031c9c541f7386", "file": "contracts/RetroRollers.sol", "line": 347, "has": "require(ownerOf(record.rollerId) == msg.sender, \"NotOwner\");"}
    found: contracts/RetroRollers.sol lines 347-347: require(ownerOf(record.rollerId) == msg.sender, "NotOwner");
- [ok] setter: setScoreSignerAddress replaces the stored score signer
    {"source": "0x38ff753291ba97904a41706b11031c9c541f7386", "file": "contracts/RetroRollers.sol", "lines": [282, 283], "has": "scoreSigner = _scoreSigner;"}
    found: contracts/RetroRollers.sol lines 282-283: function setScoreSignerAddress(address _scoreSigner) external onlyOperator { scoreSigner = _scoreSigner;
- [ok] operator: onlyOperator admits the owner and holders of OPERATOR_ROLE
    {"source": "0x38ff753291ba97904a41706b11031c9c541f7386", "file": "contracts/RetroRollers.sol", "line": 86, "has": "if(!(hasRole(OPERATOR_ROLE, msg.sender)||owner()==msg.sender)) revert CallerIsNotOperator();"}
    found: contracts/RetroRollers.sol lines 86-86: if(!(hasRole(OPERATOR_ROLE, msg.sender)||owner()==msg.sender)) revert CallerIsNotOperator();
- [ok] owner: the owner at the block
    {"call": "0x38ff753291ba97904a41706b11031c9c541f7386", "fn": "owner()(address)", "is": "0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d"}
    found: 0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d
- [ok] ownereoa: the owner is an account without code
    {"code": "0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent transactions
    {"nonce": "0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d", "min": 28}
    found: 28
- [ok] signer: no score signer is set at the block
    {"call": "0x38ff753291ba97904a41706b11031c9c541f7386", "fn": "scoreSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] rolltoken: no roll token is set at the block
    {"call": "0x38ff753291ba97904a41706b11031c9c541f7386", "fn": "rollToken()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] supply: no Roller has been minted
    {"call": "0x38ff753291ba97904a41706b11031c9c541f7386", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] attempt: recording a score for Roller 1 reverts NotOwner at the block
    {"call": "0x38ff753291ba97904a41706b11031c9c541f7386", "data": "0x7d6dc627000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000053dd6e48a503275b9e6c16c272ee96bbd5aee6d", "from": "0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d", "reverts_with": "NotOwner"}
    found: reverted (eth_call: {'message': 'execution reverted: NotOwner', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000)
