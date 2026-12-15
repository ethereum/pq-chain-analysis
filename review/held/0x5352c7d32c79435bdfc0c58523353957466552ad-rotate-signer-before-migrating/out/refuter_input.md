# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
tLTC gateway stops minting if its mint key moves to real code

Contract: TornomyTokenGateway 0x5352c7d32c79435bdfc0c58523353957466552ad
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code)

Why this severity: Breaks only if the mint key's account moves to real code; the owner or the key can set a new key first.

What happens: This gateway owns tLTC and mints it when a request carries an ECDSA signature from one stored mint authority key. If that key's account moves to real code, mint requests fail; an EIP-7702 delegation keeps working. No tLTC has been minted yet, and the owner or the key itself can set a new key.

What the team can do: Replace the mint authority with updateMintAuthority before moving that key's account to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code) recovers the signer with ecrecover and compares it with the stored mintAuthority; mint reverts otherwise.
- [updateMintAuthority](https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code) lets the owner or the mint authority replace the key; both are accounts without code.

# Sentences of What happens

- what-1: This gateway owns tLTC and mints it when a request carries an ECDSA signature from one stored mint authority key.  (checks: tokenowner, symbol, mints, recover, compare, mintcall)
- what-2: If that key's account moves to real code, mint requests fail; an EIP-7702 delegation keeps working.  (checks: recover, compare, mintcall)
- what-3: No tLTC has been minted yet, and the owner or the key itself can set a new key.  (checks: supply, nextn, setter, guard, owner)

# Other parts and their checks

- evidence-1: checks recover, compare, mintcall
- evidence-2: checks setter, guard, authority, authcode, owner, ownercode
- justification: checks compare, setter, guard, owner
- action: checks setter, guard, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the mint signature is recovered with ECDSA
    {"source": "0x5352c7d32c79435bdfc0c58523353957466552ad", "file": "TornomyTokenGateway.sol", "line": 1662, "has": "address signer = ECDSA.recover(ethSignedMessageHash, _sig);"}
    found: TornomyTokenGateway.sol lines 1662-1662: address signer = ECDSA.recover(ethSignedMessageHash, _sig);
- [ok] compare: the recovered address must equal the stored mint authority
    {"source": "0x5352c7d32c79435bdfc0c58523353957466552ad", "file": "TornomyTokenGateway.sol", "line": 1663, "has": "return mintAuthority == signer;"}
    found: TornomyTokenGateway.sol lines 1663-1663: return mintAuthority == signer;
- [ok] mintcall: mint reverts when the signature check fails
    {"source": "0x5352c7d32c79435bdfc0c58523353957466552ad", "file": "TornomyTokenGateway.sol", "line": 1569, "has": "if (!verifySignature(signedMessageHash, _sig)) {"}
    found: TornomyTokenGateway.sol lines 1569-1569: if (!verifySignature(signedMessageHash, _sig)) {
- [ok] mints: a valid request mints tokens to the recipient
    {"source": "0x5352c7d32c79435bdfc0c58523353957466552ad", "file": "TornomyTokenGateway.sol", "line": 1598, "has": "token.mint(_recipient, receivedAmount);"}
    found: TornomyTokenGateway.sol lines 1598-1598: token.mint(_recipient, receivedAmount);
- [ok] setter: updateMintAuthority stores a new mint authority
    {"source": "0x5352c7d32c79435bdfc0c58523353957466552ad", "file": "TornomyTokenGateway.sol", "lines": [1498, 1508], "has": "mintAuthority = _nextMintAuthority;"}
    found: TornomyTokenGateway.sol lines 1498-1508: function updateMintAuthority(address _nextMintAuthority) public onlyOwnerOrMintAuthority { // The mint authority should 
- [ok] guard: the owner or the current mint authority may call updateMintAuthority
    {"source": "0x5352c7d32c79435bdfc0c58523353957466552ad", "file": "TornomyTokenGateway.sol", "line": 1445, "has": "msg.sender == mintAuthority || msg.sender == owner(),"}
    found: TornomyTokenGateway.sol lines 1445-1445: msg.sender == mintAuthority || msg.sender == owner(),
- [ok] authority: the mint authority at the block
    {"call": "0x5352c7d32c79435bdfc0c58523353957466552ad", "fn": "mintAuthority()(address)", "is": "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8"}
    found: 0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8
- [ok] authcode: the mint authority has no code at the block
    {"code": "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner at the block
    {"call": "0x5352c7d32c79435bdfc0c58523353957466552ad", "fn": "owner()(address)", "is": "0x77c102a83f13d0f9824a1e3831c01756862940f8"}
    found: 0x77c102a83f13d0f9824a1e3831c01756862940f8
- [ok] ownercode: the owner has no code at the block
    {"code": "0x77c102a83f13d0f9824a1e3831c01756862940f8", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 36 transactions
    {"nonce": "0x77c102a83f13d0f9824a1e3831c01756862940f8", "is": 36}
    found: 36
- [ok] tokenowner: the gateway owns the token, so it is the one that mints it
    {"call": "0xf2645964c1701d62d960010fc6d036ae3c37d0ba", "fn": "owner()(address)", "is": "0x5352c7d32c79435bdfc0c58523353957466552ad"}
    found: 0x5352c7d32c79435bdfc0c58523353957466552ad
- [ok] symbol: the token is tLTC
    {"call": "0xf2645964c1701d62d960010fc6d036ae3c37d0ba", "fn": "symbol()(string)", "is": "tLTC"}
    found: tLTC
- [ok] supply: no tLTC exists
    {"call": "0xf2645964c1701d62d960010fc6d036ae3c37d0ba", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] nextn: no mint or burn has been recorded
    {"call": "0x5352c7d32c79435bdfc0c58523353957466552ad", "fn": "nextN()(uint256)", "is": "0"}
    found: 0
- [ok] eth: the gateway holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5352c7d32c79435bdfc0c58523353957466552ad"], "is": "0"}
    found: 0
- [ok] tltcbal: the gateway holds no tLTC
    {"call": "0xf2645964c1701d62d960010fc6d036ae3c37d0ba", "fn": "balanceOf(address)(uint256)", "args": ["0x5352c7d32c79435bdfc0c58523353957466552ad"], "is": "0"}
    found: 0
