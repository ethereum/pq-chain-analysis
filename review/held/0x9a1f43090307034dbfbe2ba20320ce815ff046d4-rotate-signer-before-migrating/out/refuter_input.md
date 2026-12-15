# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Unlock key transfers stop if a locksmith account moves to real code

Contract: KeyManager 0x9a1f43090307034dbfbe2ba20320ce815ff046d4 · project unlock-protocol
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1d135f35fbae00f943b893627ee6440658c91ed9#code)

Why this severity: Breaks only if a locksmith moves its account to real code; the owner can add a new locksmith first.

What happens: Unlock's KeyManager lends a membership key to the caller only with a transfer code signed by a locksmith, a key the owner lists. If a locksmith moves its account to real code, its codes are refused until the owner adds another locksmith; an EIP-7702 delegation keeps working.

What the team can do: Add a new locksmith with addLocksmith, and remove the old one, before a locksmith's account moves to real code.

Evidence:
- [transfer](https://etherscan.io/address/0x1d135f35fbae00f943b893627ee6440658c91ed9#code) recovers the code's signer with ECDSA and reverts unless it is a listed locksmith.
- The [owner](https://etherscan.io/address/0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9), a multisig needing 4 confirmations, adds and removes locksmiths.

# Sentences of What happens

- what-1: Unlock's KeyManager lends a membership key to the caller only with a transfer code signed by a locksmith, a key the owner lists.  (checks: ecdsa, gate, lend, team)
- what-2: If a locksmith moves its account to real code, its codes are refused until the owner adds another locksmith; an EIP-7702 delegation keeps working.  (checks: ecdsa, gate, add, owner)

# Other parts and their checks

- evidence-1: checks ecdsa, gate
- evidence-2: checks add, remove, owner, required
- justification: checks ecdsa, gate, add, owner
- action: checks add, remove, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "unlock-protocol"}

# The author's checks, as run

- [ok] ecdsa: transfer recovers the signer of the transfer code with ECDSA
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "line": 63, "has": "address signer = ECDSAUpgradeable.recover(hash, transferCode);"}
    found: contracts/KeyManager.sol lines 63-63: address signer = ECDSAUpgradeable.recover(hash, transferCode);
- [ok] gate: transfer reverts unless the recovered signer is a listed locksmith
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "lines": [65, 67], "has": "if (!locksmiths[signer]) {"}
    found: contracts/KeyManager.sol lines 65-67: if (!locksmiths[signer]) { revert NOT_AUTHORIZED(signer); }
- [ok] lend: a valid code lends the key from its owner to the caller
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "line": 69, "has": "return IPublicLockForKeyManager(lock).lendKey(owner, msg.sender, token);"}
    found: contracts/KeyManager.sol lines 69-69: return IPublicLockForKeyManager(lock).lendKey(owner, msg.sender, token);
- [ok] add: only the owner adds a locksmith
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "lines": [75, 77], "has": "function addLocksmith(address _locksmith) public onlyOwner {"}
    found: contracts/KeyManager.sol lines 75-77: function addLocksmith(address _locksmith) public onlyOwner { locksmiths[_locksmith] = true; emit LocksmithAdded(_locksmi
- [ok] remove: only the owner removes a locksmith
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "lines": [83, 85], "has": "function removeLocksmith(address _locksmith) public onlyOwner {"}
    found: contracts/KeyManager.sol lines 83-85: function removeLocksmith(address _locksmith) public onlyOwner { locksmiths[_locksmith] = false; emit LocksmithRemoved(_l
- [ok] owner: the owner that can add and remove locksmiths
    {"call": "0x9a1f43090307034dbfbe2ba20320ce815ff046d4", "fn": "owner()(address)", "is": "0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9"}
    found: 0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9
- [ok] ownercode: the owner is a contract
    {"code": "0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9", "is": "contract"}
    found: contract, 9,021 bytes
- [ok] required: the owner multisig needs 4 confirmations
    {"call": "0xa39b44c4affbb56b76a1bf1d19eb93a5dfc2eba9", "fn": "required()(uint256)", "is": "4"}
    found: 4
- [ok] added: two LocksmithAdded events right after deployment
    {"logs": "0x9a1f43090307034dbfbe2ba20320ce815ff046d4", "topic": "0xc0525edd581a775612600892cf1f311c3e4f1c5ff871b5786b64097b3e824353", "from": 16494187, "to": 16494188, "count": 2}
    found: 2 logs in blocks 16,494,187 to 16,494,188, the last in block 16,494,188
- [ok] ls1: 0x22c0…2f4c is a listed locksmith
    {"call": "0x9a1f43090307034dbfbe2ba20320ce815ff046d4", "fn": "locksmiths(address)(bool)", "args": ["0x22c095c69c38b66afaad4efd4280d94ec9d12f4c"], "is": "true"}
    found: True
- [ok] ls1code: locksmith 0x22c0…2f4c has no code
    {"code": "0x22c095c69c38b66afaad4efd4280d94ec9d12f4c", "is": "empty"}
    found: empty, 0 bytes
- [ok] ls2: 0x9030…c2a9 is a listed locksmith
    {"call": "0x9a1f43090307034dbfbe2ba20320ce815ff046d4", "fn": "locksmiths(address)(bool)", "args": ["0x903073735bb6fdb802bd3cdd3b3a2b00c36bc2a9"], "is": "true"}
    found: True
- [ok] ls2code: locksmith 0x9030…c2a9 has no code
    {"code": "0x903073735bb6fdb802bd3cdd3b3a2b00c36bc2a9", "is": "empty"}
    found: empty, 0 bytes
- [ok] team: the verified source names Unlock Protocol as its security contact
    {"source": "0x1d135f35fbae00f943b893627ee6440658c91ed9", "file": "contracts/KeyManager.sol", "line": 17, "has": "hello@unlock-protocol.com"}
    found: contracts/KeyManager.sol lines 17-17: /// @custom:security-contact hello@unlock-protocol.com
