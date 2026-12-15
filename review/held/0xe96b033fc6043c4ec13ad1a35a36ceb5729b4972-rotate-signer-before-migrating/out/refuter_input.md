# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
MERewards signer must be replaced before its account moves to real code

Contract: MERewards 0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972#code)

Why this severity: Claims stop once the signer's account takes real code; the owner can replace the signer first.

What happens: MERewards pays a reward token to holders of vouchers signed by one stored signer key, recovered with ECDSA. If the signer's account takes real code, claims fail; an EIP-7702 delegation keeps working. No reward token is set at this block; the owner can set one.

What the team can do: Replace the signer with setSigner before the signer's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972#code) requires the recovered voucher signer to equal the stored signer; setSigner lets the owner replace it.

# Sentences of What happens

- what-1: MERewards pays a reward token to holders of vouchers signed by one stored signer key, recovered with ECDSA.  (checks: ecdsa, match, signer)
- what-2: If the signer's account takes real code, claims fail; an EIP-7702 delegation keeps working.  (checks: ecdsa, match, signer-code)
- what-3: No reward token is set at this block; the owner can set one.  (checks: token-unset, settoken, owner)

# Other parts and their checks

- evidence-1: checks match, rotate
- justification: checks ecdsa, match, rotate, owner, owner-live
- action: checks rotate, owner, owner-live
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the voucher signature is recovered with ECDSA
    {"source": "0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972", "file": "contracts/MERewards/MERewards.sol", "line": 53, "has": "return ECDSA.recover(digest, voucher.signature);"}
    found: contracts/MERewards/MERewards.sol lines 53-53: return ECDSA.recover(digest, voucher.signature);
- [ok] match: claim requires the recovered address to be the stored signer, then transfers the token
    {"source": "0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972", "file": "contracts/MERewards/MERewards.sol", "lines": [38, 44], "has": "require(signer == _signer, \"Signature invalid or unauthorized\");"}
    found: contracts/MERewards/MERewards.sol lines 38-44: function claim(Voucher calldata voucher) external nonReentrant { address _signer = _verifyMintData(voucher); require(sig
- [ok] rotate: the owner can replace the signer
    {"source": "0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972", "file": "contracts/MERewards/MERewards.sol", "lines": [34, 36], "has": "function setSigner(address payable _signer) external onlyOwner {"}
    found: contracts/MERewards/MERewards.sol lines 34-36: function setSigner(address payable _signer) external onlyOwner { signer = _signer; }
- [ok] settoken: the owner can set the reward token
    {"source": "0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972", "file": "contracts/MERewards/MERewards.sol", "lines": [30, 32], "has": "function setERC20Token(address _ERC20Token) external onlyOwner {"}
    found: contracts/MERewards/MERewards.sol lines 30-32: function setERC20Token(address _ERC20Token) external onlyOwner { ERC20Token = IERC20(_ERC20Token); }
- [ok] signer: the stored signer is set at the block
    {"storage": "0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972", "slot": "0x2", "is": "0x000000000000000000000000194ea7ce80b510d6b872b1d221c6230ebf83bff9"}
    found: 0x000000000000000000000000194ea7ce80b510d6b872b1d221c6230ebf83bff9
- [ok] signer-code: the signer's account has no code at the block
    {"code": "0x194ea7ce80b510d6b872b1d221c6230ebf83bff9", "is": "empty"}
    found: empty, 0 bytes
- [ok] token-unset: no reward token is set at the block
    {"call": "0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972", "fn": "ERC20Token()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner: the owner is a set account
    {"call": "0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972", "fn": "owner()(address)", "args": [], "is": "0x53a804c4bdbb29ae1dfadac32aa2b37ad1093601"}
    found: 0x53a804c4bdbb29ae1dfadac32aa2b37ad1093601
- [ok] owner-live: the owner has sent transactions
    {"nonce": "0x53a804c4bdbb29ae1dfadac32aa2b37ad1093601", "min": 46}
    found: 46
