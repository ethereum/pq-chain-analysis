# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Spores registry verifier must be replaced before its account takes real code

Contract: SporesRegistry 0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3 · project spores-network
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code)

Why this severity: Breaks only if the verifier key's account takes real code; the owner can replace the verifier first.

What happens: Spores' registry accepts a request only when it is signed by the stored verifier key, recovered with ECDSA. Its minter and market contracts check that verifier through it too. If the verifier's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

What the team can do: Install a new verifier with updateVerifier before the current verifier's account moves to real code.

Evidence:
- [_checkAuthorization](https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code) requires the recovered address to equal the stored verifier.
- [updateVerifier](https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code) lets the owner replace the verifier.

# Sentences of What happens

- what-1: Spores' registry accepts a request only when it is signed by the stored verifier key, recovered with ECDSA.  (checks: recover, cmp, verifier)
- what-2: Its minter and market contracts check that verifier through it too.  (checks: authorizer, cmp, minter, market)
- what-3: If the verifier's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: recover, ozzero, cmp, verifier-eoa)

# Other parts and their checks

- evidence-1: checks cmp, recover
- evidence-2: checks setter, owner
- justification: checks cmp, setter, owner, owner-eoa
- action: checks setter, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "spores-network"}

# The author's checks, as run

- [ok] recover: the signer of a collection request is recovered with ECDSA
    {"source": "0xd7c241cc3c97716fdf1f22ac6382fc645093c65e", "file": "contracts/SporesRegistry.sol", "line": 210, "has": "address _verifier = ECDSA.recover(_msgHash, _signature);"}
    found: contracts/SporesRegistry.sol lines 210-210: address _verifier = ECDSA.recover(_msgHash, _signature);
- [ok] cmp: the recovered address must equal the stored verifier
    {"source": "0xd7c241cc3c97716fdf1f22ac6382fc645093c65e", "file": "contracts/SporesRegistry.sol", "line": 348, "has": "require(_verifier == verifier, \"SporesRegistry: Invalid verifier\");"}
    found: contracts/SporesRegistry.sol lines 348-348: require(_verifier == verifier, "SporesRegistry: Invalid verifier");
- [ok] ozzero: a recovery that returns nothing reverts
    {"source": "0xd7c241cc3c97716fdf1f22ac6382fc645093c65e", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 80, "has": "require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 80-80: require(signer != address(0), "ECDSA: invalid signature");
- [ok] authorizer: checkAuthorization is open to the minter, the market and registered collections
    {"source": "0xd7c241cc3c97716fdf1f22ac6382fc645093c65e", "file": "contracts/SporesRegistry.sol", "lines": [73, 79], "has": "_msgSender() == minter ||"}
    found: contracts/SporesRegistry.sol lines 73-79: modifier onlyAuthorizer() { require( _msgSender() == minter || _msgSender() == market || collections[_msgSender()], "Spo
- [ok] setter: updateVerifier, owner-only, replaces the verifier
    {"source": "0xd7c241cc3c97716fdf1f22ac6382fc645093c65e", "file": "contracts/SporesRegistry.sol", "lines": [109, 113], "has": "verifier = _newVerifier;"}
    found: contracts/SporesRegistry.sol lines 109-113: function updateVerifier(address _newVerifier) external onlyOwner { require(_newVerifier != address(0), "SporesRegistry: 
- [ok] verifier: the verifier is set at the block
    {"call": "0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3", "fn": "verifier()(address)", "is": "0x39a3ddEFB47752a78a1d4Eb45945Ce628006c4C1"}
    found: 0x39a3ddefb47752a78a1d4eb45945ce628006c4c1
- [ok] verifier-eoa: the verifier account has no code
    {"code": "0x39a3ddefb47752a78a1d4eb45945ce628006c4c1", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the registry's owner at the block
    {"call": "0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3", "fn": "owner()(address)", "is": "0x04e58f623E6f3e98FE6dbC44bF7c2783bad0E8d5"}
    found: 0x04e58f623e6f3e98fe6dbc44bf7c2783bad0e8d5
- [ok] owner-eoa: the owner is a live account that has sent 29 transactions
    {"nonce": "0x04e58f623e6f3e98fe6dbc44bf7c2783bad0e8d5", "is": 29}
    found: 29
- [ok] minter: a minter contract is registered
    {"call": "0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3", "fn": "minter()(address)", "is": "0x9C9A98a25E47ccf42d4c9ABF85197eE6Fe3479CD"}
    found: 0x9c9a98a25e47ccf42d4c9abf85197ee6fe3479cd
- [ok] market: a market contract is registered
    {"call": "0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3", "fn": "market()(address)", "is": "0x065f006c9494541a92cB957d2cE77095F486B080"}
    found: 0x065f006c9494541a92cb957d2ce77095f486b080
- [ok] team: the verified source names Spores Network as the team
    {"source": "0xd7c241cc3c97716fdf1f22ac6382fc645093c65e", "file": "contracts/SporesRegistry.sol", "line": 44, "has": "Spores Network"}
    found: contracts/SporesRegistry.sol lines 44-44: // A map of Collections that was created by Spores Network
