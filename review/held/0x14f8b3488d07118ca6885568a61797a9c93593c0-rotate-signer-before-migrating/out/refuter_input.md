# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
tDOGE gateway stops minting if its mint key moves to real code

Contract: TornomyTokenGateway 0x14f8b3488d07118ca6885568a61797a9c93593c0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code)

Why this severity: Breaks only if the mint key's account moves to real code; the owner or the key can set a new key first.

What happens: This gateway mints tDOGE when a request carries an ECDSA signature from one stored mint authority key. If that key's account moves to real code, mint requests fail; an EIP-7702 delegation keeps working, and the owner or the key itself can set a new key.

What the team can do: Replace the mint authority with updateMintAuthority before moving that key's account to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code) recovers the signer with ecrecover and compares it with the stored mintAuthority; mint reverts otherwise.
- [updateMintAuthority](https://etherscan.io/address/0x14f8b3488d07118ca6885568a61797a9c93593c0#code) lets the owner or the mint authority replace the key; both are accounts without code.

# Sentences of What happens

- what-1: This gateway mints tDOGE when a request carries an ECDSA signature from one stored mint authority key.  (checks: recover, compare, mintcall, mints, tokenowner, symbol)
- what-2: If that key's account moves to real code, mint requests fail; an EIP-7702 delegation keeps working, and the owner or the key itself can set a new key.  (checks: recover, compare, setter, guard, owner)

# Other parts and their checks

- evidence-1: checks recover, compare, mintcall
- evidence-2: checks setter, guard, authority, authcode, owner, ownercode
- justification: checks compare, setter, guard, owner
- action: checks setter, guard, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the mint signature is recovered with ECDSA
    {"source": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "file": "TornomyTokenGateway.sol", "line": 1662, "has": "address signer = ECDSA.recover(ethSignedMessageHash, _sig);"}
    found: TornomyTokenGateway.sol lines 1662-1662: address signer = ECDSA.recover(ethSignedMessageHash, _sig);
- [ok] compare: the recovered address must equal the stored mint authority
    {"source": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "file": "TornomyTokenGateway.sol", "line": 1663, "has": "return mintAuthority == signer;"}
    found: TornomyTokenGateway.sol lines 1663-1663: return mintAuthority == signer;
- [ok] mintcall: mint reverts when the signature check fails
    {"source": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "file": "TornomyTokenGateway.sol", "line": 1569, "has": "if (!verifySignature(signedMessageHash, _sig)) {"}
    found: TornomyTokenGateway.sol lines 1569-1569: if (!verifySignature(signedMessageHash, _sig)) {
- [ok] mints: a valid request mints tokens to the recipient
    {"source": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "file": "TornomyTokenGateway.sol", "line": 1598, "has": "token.mint(_recipient, receivedAmount);"}
    found: TornomyTokenGateway.sol lines 1598-1598: token.mint(_recipient, receivedAmount);
- [ok] setter: updateMintAuthority stores a new mint authority
    {"source": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "file": "TornomyTokenGateway.sol", "lines": [1498, 1508], "has": "mintAuthority = _nextMintAuthority;"}
    found: TornomyTokenGateway.sol lines 1498-1508: function updateMintAuthority(address _nextMintAuthority) public onlyOwnerOrMintAuthority { // The mint authority should 
- [ok] guard: the owner or the current mint authority may call updateMintAuthority
    {"source": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "file": "TornomyTokenGateway.sol", "line": 1445, "has": "msg.sender == mintAuthority || msg.sender == owner(),"}
    found: TornomyTokenGateway.sol lines 1445-1445: msg.sender == mintAuthority || msg.sender == owner(),
- [ok] authority: the mint authority at the block
    {"call": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "fn": "mintAuthority()(address)", "is": "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8"}
    found: 0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8
- [ok] authcode: the mint authority has no code at the block
    {"code": "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner at the block
    {"call": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "fn": "owner()(address)", "is": "0x77c102a83f13d0f9824a1e3831c01756862940f8"}
    found: 0x77c102a83f13d0f9824a1e3831c01756862940f8
- [ok] ownercode: the owner has no code at the block
    {"code": "0x77c102a83f13d0f9824a1e3831c01756862940f8", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 36 transactions
    {"nonce": "0x77c102a83f13d0f9824a1e3831c01756862940f8", "is": 36}
    found: 36
- [ok] tokenowner: the gateway owns the token, so it is the one that mints it
    {"call": "0x7e17c0247dfece6fa0f36396df4b46680c175156", "fn": "owner()(address)", "is": "0x14f8b3488d07118ca6885568a61797a9c93593c0"}
    found: 0x14f8b3488d07118ca6885568a61797a9c93593c0
- [ok] symbol: the token is tDOGE
    {"call": "0x7e17c0247dfece6fa0f36396df4b46680c175156", "fn": "symbol()(string)", "is": "tDOGE"}
    found: tDOGE
- [ok] supply: about 24.98 tDOGE exist
    {"call": "0x7e17c0247dfece6fa0f36396df4b46680c175156", "fn": "totalSupply()(uint256)", "is": "24977738750000000000"}
    found: 24977738750000000000
- [ok] nextn: four mints and burns have been recorded
    {"call": "0x14f8b3488d07118ca6885568a61797a9c93593c0", "fn": "nextN()(uint256)", "is": "4"}
    found: 4
- [ok] eth: the gateway holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x14f8b3488d07118ca6885568a61797a9c93593c0"], "is": "0"}
    found: 0
- [ok] tdogebal: the gateway holds no tDOGE
    {"call": "0x7e17c0247dfece6fa0f36396df4b46680c175156", "fn": "balanceOf(address)(uint256)", "args": ["0x14f8b3488d07118ca6885568a61797a9c93593c0"], "is": "0"}
    found: 0
