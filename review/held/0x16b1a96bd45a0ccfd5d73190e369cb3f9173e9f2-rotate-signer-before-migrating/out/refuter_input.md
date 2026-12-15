# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Verified stories stop for a token holder whose account takes real code

Contract: TRACE 0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a102edcfbcf077762945651efc820fca9929fba#code)

Why this severity: Breaks only if a holder moves its account to real code; the token can move to a new address first.

What happens: This collection has no tokens yet; its owner can mint them. A registered agent adds a verified story to a token only with the ECDSA signature of the token's holder. If the holder's account takes real code, its signature stops counting until the token moves; an EIP-7702 delegation keeps working.

What the team can do: Move a token to an address without real code, with transferToken, before its holder's account takes real code.

Evidence:
- [addVerifiedStory](https://etherscan.io/address/0x1a102edcfbcf077762945651efc820fca9929fba#code) checks the token holder's ECDSA signature and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x9e9eba7a3b39b913ee88e3eed761e8509b5475ee) can mint tokens and move any token to another address with transferToken.

# Sentences of What happens

- what-1: This collection has no tokens yet; its owner can mint them.  (checks: supply, no-token, mint, admin-mod, owner, owner-live)
- what-2: A registered agent adds a verified story to a token only with the ECDSA signature of the token's holder.  (checks: recover, owner-of, agent, registry)
- what-3: If the holder's account takes real code, its signature stops counting until the token moves; an EIP-7702 delegation keeps working.  (checks: recover, transfer)

# Other parts and their checks

- evidence-1: checks recover, owner-of
- evidence-2: checks mint, transfer, admin-mod, owner
- justification: checks recover, owner-of, transfer, admin-mod, owner
- action: checks transfer, admin-mod, owner, owner-live
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the recovered address must equal the token holder
    {"source": "0x1a102edcfbcf077762945651efc820fca9929fba", "file": "src/erc-721/trace/TRACE.sol", "line": 448, "has": "if (tokenOwner != ECDSA.recover(digest, signature)) revert InvalidSignature();"}
    found: src/erc-721/trace/TRACE.sol lines 448-448: if (tokenOwner != ECDSA.recover(digest, signature)) revert InvalidSignature();
- [ok] owner-of: the address compared is the token's current holder
    {"source": "0x1a102edcfbcf077762945651efc820fca9929fba", "file": "src/erc-721/trace/TRACE.sol", "line": 446, "has": "address tokenOwner = ownerOf(tokenId);"}
    found: src/erc-721/trace/TRACE.sol lines 446-446: address tokenOwner = ownerOf(tokenId);
- [ok] agent: with a registry set, only a registered agent may submit a verified story
    {"source": "0x1a102edcfbcf077762945651efc820fca9929fba", "file": "src/erc-721/trace/TRACE.sol", "lines": [436, 439], "has": "if (!isRegisteredAgent) revert Unauthorized();"}
    found: src/erc-721/trace/TRACE.sol lines 436-439: if (address(tracersRegistry) != address(0)) { bool isRegisteredAgent; (isRegisteredAgent, registeredAgentName) = tracers
- [ok] registry: the agent registry is set at the block
    {"call": "0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2", "fn": "tracersRegistry()(address)", "is": "0xdFE07d3dA805d645a2ec2A83EC5F25763f7C0D25"}
    found: 0xdfe07d3da805d645a2ec2a83ec5f25763f7c0d25
- [ok] supply: no token has been minted
    {"call": "0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-token: token 1 does not exist, so no holder can sign today
    {"call": "0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2", "fn": "ownerOf(uint256)(address)", "args": [1], "reverts": true}
    found: reverted (eth_call: {'data': '0x7e27328900000000000000000000000000000000000000000000000000)
- [ok] mint: the owner or an admin can mint a token
    {"source": "0x1a102edcfbcf077762945651efc820fca9929fba", "file": "src/erc-721/trace/TRACE.sol", "lines": [176, 180], "has": "function mint(address recipient, string calldata uri) external onlyRoleOrOwner(ADMIN_ROLE) {"}
    found: src/erc-721/trace/TRACE.sol lines 176-180: function mint(address recipient, string calldata uri) external onlyRoleOrOwner(ADMIN_ROLE) { if (bytes(uri).length == 0)
- [ok] transfer: transferToken moves a token from any holder to another address
    {"source": "0x1a102edcfbcf077762945651efc820fca9929fba", "file": "src/erc-721/trace/TRACE.sol", "lines": [225, 226], "has": "_transfer(from, to, tokenId);"}
    found: src/erc-721/trace/TRACE.sol lines 225-226: function transferToken(address from, address to, uint256 tokenId) external onlyRoleOrOwner(ADMIN_ROLE) { _transfer(from,
- [ok] admin-mod: the owner or a holder of the role may call mint and transferToken
    {"source": "0x1a102edcfbcf077762945651efc820fca9929fba", "file": "dependencies/tl-sol-tools-3.1.4/src/upgradeable/access/OwnableAccessControlUpgradeable.sol", "lines": [76, 79], "has": "if (!hasRole(role, msg.sender) && owner() != msg.sender) {"}
    found: dependencies/tl-sol-tools-3.1.4/src/upgradeable/access/OwnableAccessControlUpgradeable.sol lines 76-79: modifier onlyRoleOrOwner(bytes32 role) { if (!hasRole(role, msg.sender) && owner() != msg.sender) { revert NotRoleOrOwne
- [ok] owner: the owner at the block
    {"call": "0x16b1a96bd45a0ccfd5d73190e369cb3f9173e9f2", "fn": "owner()(address)", "is": "0x9e9EbA7a3B39B913EE88E3eeD761e8509b5475Ee"}
    found: 0x9e9eba7a3b39b913ee88e3eed761e8509b5475ee
- [ok] owner-live: the owner is a live account that sends transactions
    {"nonce": "0x9e9eba7a3b39b913ee88e3eed761e8509b5475ee", "min": 624}
    found: 624
