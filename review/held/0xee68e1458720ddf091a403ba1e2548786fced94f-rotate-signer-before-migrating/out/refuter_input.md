# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bread voucher signer must be replaced before its account takes real code

Contract: Bread 0xee68e1458720ddf091a403ba1e2548786fced94f · project hypnoduckz
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code)

Why this severity: Nothing breaks unless the voucher signer's account takes real code, and the owner can replace that key.

What happens: The Bread token mints BREAD to a caller who presents a voucher signed by one stored signer key, recovered with ECDSA. If that signer's account takes real code, no voucher is accepted until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Replace the voucher signer with setSigner before that signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [claim](https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code) mints only when the voucher's ECDSA signature recovers to the stored signer.
- [setSigner](https://etherscan.io/address/0xee68e1458720ddf091a403ba1e2548786fced94f#code) lets the owner, an account without code at the block, replace the signer.

# Sentences of What happens

- what-1: The Bread token mints BREAD to a caller who presents a voucher signed by one stored signer key, recovered with ECDSA.  (checks: claim-sig, claim-mint, verify, signer-slot)
- what-2: If that signer's account takes real code, no voucher is accepted until the owner sets a new signer; an EIP-7702 delegation keeps working.  (checks: verify, set-signer, owner, signer-code)

# Other parts and their checks

- evidence-1: checks claim-sig, claim-mint, verify
- evidence-2: checks set-signer, owner, owner-code
- justification: checks verify, set-signer, owner, owner-code
- action: checks set-signer, owner, owner-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "hypnoduckz"}

# The author's checks, as run

- [ok] claim-sig: claim requires the voucher to verify against the stored signer
    {"source": "0xee68e1458720ddf091a403ba1e2548786fced94f", "file": "contracts/HypnoDucks/Bread.sol", "line": 38, "has": "require(_verifySignature(signer, hash, _voucher), \"Invalid voucher\");"}
    found: contracts/HypnoDucks/Bread.sol lines 38-38: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
- [ok] claim-mint: claim mints the voucher's amount to the caller named in it
    {"source": "0xee68e1458720ddf091a403ba1e2548786fced94f", "file": "contracts/HypnoDucks/Bread.sol", "lines": [30, 42], "has": "_mint(_address, _amount);"}
    found: contracts/HypnoDucks/Bread.sol lines 30-42: function claim(uint256 _voucherId, address _address, uint256 _amount, bytes calldata _voucher) external { require(!claim
- [ok] verify: the check is an ECDSA recovery compared with the stored signer, with no ERC-1271 path
    {"source": "0xee68e1458720ddf091a403ba1e2548786fced94f", "file": "contracts/HypnoDucks/Bread.sol", "line": 51, "has": "return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);"}
    found: contracts/HypnoDucks/Bread.sol lines 51-51: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
- [ok] set-signer: the owner can replace the signer
    {"source": "0xee68e1458720ddf091a403ba1e2548786fced94f", "file": "contracts/HypnoDucks/Bread.sol", "lines": [26, 28], "has": "function setSigner(address _signer) public onlyOwner {"}
    found: contracts/HypnoDucks/Bread.sol lines 26-28: function setSigner(address _signer) public onlyOwner { signer = _signer; }
- [ok] owner: the owner at the block
    {"call": "0xee68e1458720ddf091a403ba1e2548786fced94f", "fn": "owner()(address)", "is": "0x6f719e51a3df14071be66f89b30731d624ceff81"}
    found: 0x6f719e51a3df14071be66f89b30731d624ceff81
- [ok] owner-code: the owner is an account without code
    {"code": "0x6f719e51a3df14071be66f89b30731d624ceff81", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent transactions
    {"nonce": "0x6f719e51a3df14071be66f89b30731d624ceff81", "is": 94}
    found: 94
- [ok] signer-slot: the stored signer is 0x9a93...3bf2
    {"storage": "0xee68e1458720ddf091a403ba1e2548786fced94f", "slot": "0x6", "is": "0x0000000000000000000000009a936666ba976722ddb109ba4eab82de2a253bf2"}
    found: 0x0000000000000000000000009a936666ba976722ddb109ba4eab82de2a253bf2
- [ok] paused-slot: slot 5 holds the owner with claimPaused packed at byte 20 as 0: claiming is open
    {"storage": "0xee68e1458720ddf091a403ba1e2548786fced94f", "slot": "0x5", "is": "0x0000000000000000000000006f719e51a3df14071be66f89b30731d624ceff81"}
    found: 0x0000000000000000000000006f719e51a3df14071be66f89b30731d624ceff81
- [ok] signer-code: the signer has no code at the block
    {"code": "0x9a936666ba976722ddb109ba4eab82de2a253bf2", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xee68e1458720ddf091a403ba1e2548786fced94f"], "is": 0}
    found: 0
- [ok] self-bal: the contract holds none of its own token
    {"call": "0xee68e1458720ddf091a403ba1e2548786fced94f", "fn": "balanceOf(address)(uint256)", "args": ["0xee68e1458720ddf091a403ba1e2548786fced94f"], "is": 0}
    found: 0
- [ok] team: the verified source names the Hypnoduckz project
    {"source": "0xee68e1458720ddf091a403ba1e2548786fced94f", "file": "contracts/HypnoDucks/Bread.sol", "line": 2, "has": "A Hypnoduckz Project"}
    found: contracts/HypnoDucks/Bread.sol lines 2-2: // A Hypnoduckz Project - BREAD IS A UTILITY TOKEN FOR THE HYPNODUCKZ ECOSYSTEM.
