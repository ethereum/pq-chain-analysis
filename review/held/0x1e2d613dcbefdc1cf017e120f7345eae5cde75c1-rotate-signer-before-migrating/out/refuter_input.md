# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bonfire signed burns stop if its signer key moves to real code

Contract: Bonfire 0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code)

Why this severity: Works until the signer key moves to real code; the admin, a 2-of-6 Safe, can replace that key first.

What happens: Bonfire burns old Dice and World Pass NFTs and mints new ones when a request carries an ECDSA signature of one stored signer key. If that key's account takes real code, signed burns stop; a delegation keeps working, and dice-only and Scarred burns need no signature.

What the team can do: Replace the burn signer with setAllowedSigner before that key's account moves to real code.

Evidence:
- [bonfireBurn](https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code) recovers the request's signer with ECDSA and accepts it only if it equals allowedSigner.
- [setAllowedSigner](https://etherscan.io/address/0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1#code) lets the admin role, held by a 2-of-6 Safe, replace the signer key.

# Sentences of What happens

- what-1: Bonfire burns old Dice and World Pass NFTs and mints new ones when a request carries an ECDSA signature of one stored signer key.  (checks: recover, match, process, mint, minterdice, minterwp, unpaused)
- what-2: If that key's account takes real code, signed burns stop; a delegation keeps working, and dice-only and Scarred burns need no signature.  (checks: recover, signer, dicedirect, scarreddirect, signercode)

# Other parts and their checks

- evidence-1: checks recover, match, process
- evidence-2: checks setter, admin, safe
- justification: checks recover, match, setter, admin, safe
- action: checks setter, admin, safe
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the burn request's signer is recovered with ECDSA from the EIP-712 digest
    {"source": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "file": "contracts/Bonfire.sol", "lines": [245, 248], "has": "_hashTypedDataV4(keccak256(_encodeRequest(_req))).recover("}
    found: contracts/Bonfire.sol lines 245-248: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover( _signature );
- [ok] match: the recovered address must equal the stored allowedSigner
    {"source": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "file": "contracts/Bonfire.sol", "line": 214, "has": "return _signer == allowedSigner;"}
    found: contracts/Bonfire.sol lines 214-214: return _signer == allowedSigner;
- [ok] process: a request whose signer does not match reverts
    {"source": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "file": "contracts/Bonfire.sol", "lines": [223, 226], "has": "revert(\"Invalid req\");"}
    found: contracts/Bonfire.sol lines 223-226: (success, signer) = verify(_req, _signature); if (!success) { revert("Invalid req");
- [ok] mint: after the signature check bonfireBurn burns the old NFTs and mints new ones with the signed houses
    {"source": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "file": "contracts/Bonfire.sol", "lines": [85, 122], "has": "newWP.mintWithHouseTo(_req.to, House(_req.wpHouses[i]));"}
    found: contracts/Bonfire.sol lines 85-122: signer = _processRequest(_req, _signature); // Burn the requested amount of original WPs // User needs to first approveA
- [ok] setter: setAllowedSigner, callable by DEFAULT_ADMIN_ROLE, replaces the signer key
    {"source": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "file": "contracts/Bonfire.sol", "lines": [189, 196], "has": "allowedSigner = _allowedSigner;"}
    found: contracts/Bonfire.sol lines 189-196: function setAllowedSigner(address _allowedSigner) public onlyRole(DEFAULT_ADMIN_ROLE) { require(_allowedSigner != addres
- [ok] admin: the Safe 0x106a3e1b holds DEFAULT_ADMIN_ROLE
    {"call": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x106a3e1b05ac5b8ef9cfd34fa02ffab11200ac0b"], "is": true}
    found: True
- [ok] safe: the admin is a Safe that needs 2 owner approvals
    {"call": "0x106a3e1b05ac5b8ef9cfd34fa02ffab11200ac0b", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] signer: the stored signer key at the block
    {"call": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "fn": "allowedSigner()(address)", "is": "0xd29ee320a42e7a14e4716e0b50dbc44113da8ba2"}
    found: 0xd29ee320a42e7a14e4716e0b50dbc44113da8ba2
- [ok] signercode: the signer account has no code at the block
    {"code": "0xd29ee320a42e7a14e4716e0b50dbc44113da8ba2", "is": "empty"}
    found: empty, 0 bytes
- [ok] unpaused: signed burns are not paused
    {"call": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] minterdice: Bonfire can still mint reforged Dice
    {"call": "0x5407a892147f6ee615b569dc4a86b2006ee4a56e", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1"], "is": true}
    found: True
- [ok] minterwp: Bonfire can still mint reforged World Passes
    {"call": "0x34af8323051544628d5440aaedb505a477799787", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1"], "is": true}
    found: True
- [ok] dicedirect: a holder can burn and re-mint dice without a signature
    {"source": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "file": "contracts/Bonfire.sol", "lines": [134, 160], "has": "function burnDiceOnly(uint256[] calldata diceIds)"}
    found: contracts/Bonfire.sol lines 134-160: function burnDiceOnly(uint256[] calldata diceIds) external nonReentrant whenNotPaused { require(diceIds.length > 0, "Not
- [ok] scarreddirect: a holder can burn World Passes for Scarred ones without a signature
    {"source": "0x1e2d613dcbefdc1cf017e120f7345eae5cde75c1", "file": "contracts/Bonfire.sol", "lines": [171, 184], "has": "newWP.mintWithHouseTo(msg.sender, House.Scarred);"}
    found: contracts/Bonfire.sol lines 171-184: function joinScarred(uint256 burnAmount) external nonReentrant whenNotPaused { require(burnAmount > 0, "Cannot burn noth
