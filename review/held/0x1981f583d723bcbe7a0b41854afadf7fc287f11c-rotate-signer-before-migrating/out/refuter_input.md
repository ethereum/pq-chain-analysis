# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
YGME staking stops paying YGIO if its withdraw signer takes real code

Contract: YgmeStaking 0x1981f583d723bcbe7a0b41854afadf7fc287f11c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code)

Why this severity: Breaks only if the withdraw signer moves to real code; the owner can set a new signer first.

What happens: YgmeStaking pays YGIO tokens to a user only against an ECDSA voucher from one stored withdraw signer, and holds 90,659 YGIO. If that signer's account takes real code, withdrawals stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Set a new withdraw signer with setWithdrawSigner before moving the current signer's account to real code.

Evidence:
- [withdrawERC20](https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code) recovers the voucher's signer with ECDSA and requires it to equal the stored withdrawSigner.
- [setWithdrawSigner](https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code) lets the owner, an account without code, replace the signer.

# Sentences of What happens

- what-1: YgmeStaking pays YGIO tokens to a user only against an ECDSA voucher from one stored withdraw signer, and holds 90,659 YGIO.  (checks: recover, compare, transfer, ygiobal, signer)
- what-2: If that signer's account takes real code, withdrawals stop until the owner sets a new signer; an EIP-7702 delegation keeps working.  (checks: compare, setter, owner, ownercode)

# Other parts and their checks

- evidence-1: checks recover, compare
- evidence-2: checks setter, owner, ownercode
- justification: checks recover, compare, setter, owner, ownercode
- action: checks setter, owner, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the voucher signature is recovered with ECDSA
    {"source": "0x1981f583d723bcbe7a0b41854afadf7fc287f11c", "file": "stake/stake.sol", "line": 308, "has": "address signer = hash.recover(signature);"}
    found: stake/stake.sol lines 308-308: address signer = hash.recover(signature);
- [ok] compare: the recovered address must equal the stored withdraw signer
    {"source": "0x1981f583d723bcbe7a0b41854afadf7fc287f11c", "file": "stake/stake.sol", "line": 310, "has": "require(signer == withdrawSigner, \"Invalid signature\");"}
    found: stake/stake.sol lines 310-310: require(signer == withdrawSigner, "Invalid signature");
- [ok] transfer: a valid voucher pays YGIO to the account
    {"source": "0x1981f583d723bcbe7a0b41854afadf7fc287f11c", "file": "stake/stake.sol", "line": 295, "has": "ygio.safeTransfer(account, amount);"}
    found: stake/stake.sol lines 295-295: ygio.safeTransfer(account, amount);
- [ok] setter: the owner can replace the withdraw signer
    {"source": "0x1981f583d723bcbe7a0b41854afadf7fc287f11c", "file": "stake/stake.sol", "lines": [84, 86], "has": "function setWithdrawSigner(address _withdrawSigner) external onlyOwner {"}
    found: stake/stake.sol lines 84-86: function setWithdrawSigner(address _withdrawSigner) external onlyOwner { withdrawSigner = _withdrawSigner; }
- [ok] owner: the owner that can replace the signer
    {"call": "0x1981f583d723bcbe7a0b41854afadf7fc287f11c", "fn": "owner()(address)", "is": "0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4"}
    found: 0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4
- [ok] ownercode: the owner is an account without code
    {"code": "0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent transactions
    {"nonce": "0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4", "is": 7}
    found: 7
- [ok] signer: the stored withdraw signer at the block
    {"call": "0x1981f583d723bcbe7a0b41854afadf7fc287f11c", "fn": "getWithdrawSigner()(address)", "from": "0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4", "is": "0x5ab85b15e0ed0009a8aa606cb07809230fc16eaa"}
    found: 0x5ab85b15e0ed0009a8aa606cb07809230fc16eaa
- [ok] signercode: the withdraw signer has no code today
    {"code": "0x5ab85b15e0ed0009a8aa606cb07809230fc16eaa", "is": "empty"}
    found: empty, 0 bytes
- [ok] ygiobal: the contract holds 90,659 YGIO
    {"call": "0x19c996c4e4596aadda9b7756b34bba614376fdd4", "fn": "balanceOf(address)(uint256)", "args": ["0x1981f583d723bcbe7a0b41854afadf7fc287f11c"], "is": "90659000000000000000000"}
    found: 90659000000000000000000
- [ok] ygmebal: the contract holds 5,077 staked YGME NFTs
    {"call": "0x1b489201d974d37ddd2faf6756106a7651914a63", "fn": "balanceOf(address)(uint256)", "args": ["0x1981f583d723bcbe7a0b41854afadf7fc287f11c"], "is": "5077"}
    found: 5077
- [ok] paused: the contract is not paused
    {"call": "0x1981f583d723bcbe7a0b41854afadf7fc287f11c", "fn": "paused()(bool)", "is": "false"}
    found: False
