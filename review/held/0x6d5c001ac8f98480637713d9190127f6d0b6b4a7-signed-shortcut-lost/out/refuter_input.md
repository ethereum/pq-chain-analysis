# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Permit and vote delegation stop working once a holder's account takes real code

Contract: Token_v3 0x6d5c001ac8f98480637713d9190127f6d0b6b4a7
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code)

Why this severity: A holder whose account takes real code loses the signed permit and delegation paths; approve and delegate still work.

What happens: Holders set allowances by signed permit and delegate votes by signature; both use ECDSA recovery. An account with real code loses both signed calls; approve and delegate by direct call still work (an EIP-7702 delegation still works). The token is not paused, with supply 131.59 CHEEMSON.

What the team can do: Tell holders that permit and delegateBySig stop working once their account takes real code; approve and delegate still work.

Evidence:
- [permit](https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code) and delegateBySig recover the signer with ECDSA; permit requires the signer to equal the holder.
- [approve](https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code) sets the caller's allowance and delegate sets the caller's delegate, with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x6d5c001ac8f98480637713d9190127f6d0b6b4a7#readContract) is 131.59 CHEEMSON and the token is not paused.

# Sentences of What happens

- what-1: Holders set allowances by signed permit and delegate votes by signature; both use ECDSA recovery.  (checks: permit, delegatesig, ecrecover)
- what-2: An account with real code loses both signed calls; approve and delegate by direct call still work (an EIP-7702 delegation still works).  (checks: permit, delegatesig, ecrecover, approve, delegate)
- what-3: The token is not paused, with supply 131.59 CHEEMSON.  (checks: paused, supply)

# Other parts and their checks

- evidence-1: checks permit, signercheck, delegatesig, ecrecover
- evidence-2: checks approve, delegate
- evidence-3: checks supply, paused
- justification: checks permit, signercheck, delegatesig, ecrecover, approve, delegate
- action: checks permit, delegatesig, ecrecover, approve, delegate
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit: permit recovers the signer of the permit hash with ECDSA
    {"source": "0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2", "file": "ERC20PermitUpgradeable.sol", "line": 66, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 66-66: address signer = ECDSA.recover(hash, v, r, s);
- [ok] signercheck: permit requires the recovered address to equal the holder argument
    {"source": "0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2", "file": "ERC20PermitUpgradeable.sol", "line": 67, "has": "if (signer != owner) {"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 67-67: if (signer != owner) {
- [ok] delegatesig: delegateBySig recovers the signer of the delegation message with ECDSA
    {"source": "0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2", "file": "VotesUpgradeable.sol", "line": 177, "has": "address signer = ECDSA.recover("}
    found: @openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol lines 177-177: address signer = ECDSA.recover(
- [ok] ecrecover: the recover helper calls the ecrecover precompile
    {"source": "0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2", "file": "ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] approve: approve sets the allowance for the calling account with no signature
    {"source": "0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2", "file": "ERC20Upgradeable.sol", "lines": [150, 153], "has": "address owner = _msgSender();"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 150-153: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] delegate: delegate sets the caller's delegate with no signature
    {"source": "0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2", "file": "VotesUpgradeable.sol", "lines": [158, 161], "has": "address account = _msgSender();"}
    found: @openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol lines 158-161: function delegate(address delegatee) public virtual { address account = _msgSender(); _delegate(account, delegatee); }
- [ok] noerc1271: the implementation code has no ERC-1271 signature check selector
    {"selector": "0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "absent": true}
    found: 0x1626ba7e absent
- [ok] domain: the token's permit domain separator is set
    {"call": "0x6d5c001ac8f98480637713d9190127f6d0b6b4a7", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x0951ef8838be0bf24db085a4dc8087aac9ee9ad7a999afe3cc85141c7dec390c"}
    found: 0x0951ef8838be0bf24db085a4dc8087aac9ee9ad7a999afe3cc85141c7dec390c
- [ok] supply: the token's total supply at the block
    {"call": "0x6d5c001ac8f98480637713d9190127f6d0b6b4a7", "fn": "totalSupply()(uint256)", "is": 131591444000000000000}
    found: 131591444000000000000
- [ok] paused: the token is not paused at the block
    {"call": "0x6d5c001ac8f98480637713d9190127f6d0b6b4a7", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] impl: the proxy's EIP-1967 slot points at the implementation whose source is cited
    {"storage": "0x6d5c001ac8f98480637713d9190127f6d0b6b4a7", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2"}
    found: 0x0000000000000000000000009a4f78ffcc33cae4302a7bb9896dd385f511a5b2
