# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FSushi airdrop signer must be replaced before its account takes real code

Contract: FSushiAirdrops 0xf0043cc3a57c420e7ae9d85999896db6348551a4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code)

Why this severity: Claims stop once the signer's account takes real code; the owner can set a new signer with updateSigner.

What happens: It mints FSushi to airdrop claimers whose claim carries an ECDSA signature from one stored signer key. If that key's account takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working. No airdrop is added yet, so no claim works now; the owner can add one.

What the team can do: Set a new signer with updateSigner before the current signer's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [updateSigner](https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code) lets the owner replace the signer with an address that has no code.

# Sentences of What happens

- what-1: It mints FSushi to airdrop claimers whose claim carries an ECDSA signature from one stored signer key.  (checks: recover, mint, minter)
- what-2: If that key's account takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.  (checks: recover, rotate)
- what-3: No airdrop is added yet, so no claim works now; the owner can add one.  (checks: no-airdrops, index, add)

# Other parts and their checks

- evidence-1: checks recover
- evidence-2: checks rotate
- justification: checks recover, rotate, owner-eoa, owner-nonce
- action: checks rotate, owner-eoa, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: claim recovers the signature with ECDSA and reverts unless it is the stored signer
    {"source": "0xf0043cc3a57c420e7ae9d85999896db6348551a4", "file": "contracts/FSushiAirdrops.sol", "lines": [70, 71], "has": "if (_signer != signer) revert InvalidSignature();"}
    found: contracts/FSushiAirdrops.sol lines 70-71: address _signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), v, r, s); if (_signer != signer) revert InvalidSigna
- [ok] mint: a valid claim mints FSushi to the beneficiary
    {"source": "0xf0043cc3a57c420e7ae9d85999896db6348551a4", "file": "contracts/FSushiAirdrops.sol", "line": 73, "has": "IFSushi(fSushi).mint(beneficiary, amount);"}
    found: contracts/FSushiAirdrops.sol lines 73-73: IFSushi(fSushi).mint(beneficiary, amount);
- [ok] minter: this contract is a minter of the FSushi token it names
    {"call": "0x8c0486eaa2a7e96da56db2da487a8ec01ba531a8", "fn": "isMinter(address)(bool)", "args": ["0xf0043cc3a57c420e7ae9d85999896db6348551a4"], "is": "true"}
    found: True
- [ok] rotate: the owner replaces the signer with an address that has no code
    {"source": "0xf0043cc3a57c420e7ae9d85999896db6348551a4", "file": "contracts/FSushiAirdrops.sol", "lines": [33, 36], "has": "function updateSigner(address _signer) external onlyOwner {"}
    found: contracts/FSushiAirdrops.sol lines 33-36: function updateSigner(address _signer) external onlyOwner { if (_signer.code.length > 0) revert NotEOA(); signer = _sign
- [ok] owner-eoa: the owner at the block
    {"call": "0xf0043cc3a57c420e7ae9d85999896db6348551a4", "fn": "owner()(address)", "is": "0x612ef87bfcd858687160294b0effaca0cba342e2"}
    found: 0x612ef87bfcd858687160294b0effaca0cba342e2
- [ok] owner-nonce: the owner key has sent transactions and is live
    {"nonce": "0x612ef87bfcd858687160294b0effaca0cba342e2", "is": 324}
    found: 324
- [ok] signer: the stored signer is the owner's address
    {"call": "0xf0043cc3a57c420e7ae9d85999896db6348551a4", "fn": "signer()(address)", "is": "0x612ef87bfcd858687160294b0effaca0cba342e2"}
    found: 0x612ef87bfcd858687160294b0effaca0cba342e2
- [ok] owner-code: the signer and owner account has no code at the block
    {"code": "0x612ef87bfcd858687160294b0effaca0cba342e2", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-airdrops: the airdrop list is empty at the block
    {"storage": "0xf0043cc3a57c420e7ae9d85999896db6348551a4", "slot": "0x2", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] index: claim reads the airdrop list, which reverts for any id while it is empty
    {"source": "0xf0043cc3a57c420e7ae9d85999896db6348551a4", "file": "contracts/FSushiAirdrops.sol", "line": 61, "has": "string memory name = airdrops[id];"}
    found: contracts/FSushiAirdrops.sol lines 61-61: string memory name = airdrops[id];
- [ok] add: the owner adds airdrops
    {"source": "0xf0043cc3a57c420e7ae9d85999896db6348551a4", "file": "contracts/FSushiAirdrops.sol", "lines": [41, 45], "has": "function addAirdrop(string memory name) external onlyOwner {"}
    found: contracts/FSushiAirdrops.sol lines 41-45: function addAirdrop(string memory name) external onlyOwner { if (bytes(name).length == 0) revert InvalidName(); uint256 
