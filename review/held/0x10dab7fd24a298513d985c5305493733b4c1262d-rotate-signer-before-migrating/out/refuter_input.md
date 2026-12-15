# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token whitelist signer must be replaced before its account takes real code

Contract: LendOperation 0x10dab7fd24a298513d985c5305493733b4c1262d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code)

Why this severity: Signed whitelisting stops only if the signer's account takes real code; the owner's Safe can replace the signer first.

What happens: This token moves only between whitelisted addresses. Anyone can whitelist an address with a backend signer's ECDSA signature; that signer has no code at the block. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can still whitelist by minting.

What the team can do: Have the owner diamond's Safe add a facet that calls updateBackendSigner, and replace the signer before it takes real code.

Evidence:
- [whitelistUser](https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code) recovers the signature with ecrecover and requires it to equal the stored backendSigner.
- [updateBackendSigner](https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code) is for the owner only; the owner is a diamond contract run by a Safe that needs 2 signatures.

# Sentences of What happens

- what-1: This token moves only between whitelisted addresses.  (checks: gate)
- what-2: Anyone can whitelist an address with a backend signer's ECDSA signature; that signer has no code at the block.  (checks: recover, compare, whitelist, slot, signercode)
- what-3: If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can still whitelist by minting.  (checks: compare, mintpath)

# Other parts and their checks

- evidence-1: checks recover, compare, whitelist
- evidence-2: checks setter, owner, ownercode, ownerdiamond, diamond-owner, safe-threshold
- justification: checks compare, setter, owner, ownerdiamond, diamond-owner
- action: checks setter, owner, ownerdiamond, diamond-owner, safe-threshold, facet-route
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the signature is recovered with the ecrecover precompile
    {"source": "0x10dab7fd24a298513d985c5305493733b4c1262d", "file": "src/opLend.sol", "line": 88, "has": "return ecrecover(ethSignedMessageHash, v, r, s);"}
    found: src/opLend.sol lines 88-88: return ecrecover(ethSignedMessageHash, v, r, s);
- [ok] compare: the recovered address must equal the stored backendSigner
    {"source": "0x10dab7fd24a298513d985c5305493733b4c1262d", "file": "src/opLend.sol", "line": 64, "has": "bool isValid = recovered == backendSigner;"}
    found: src/opLend.sol lines 64-64: bool isValid = recovered == backendSigner;
- [ok] whitelist: whitelistUser, open to anyone, whitelists the user when the signature is valid
    {"source": "0x10dab7fd24a298513d985c5305493733b4c1262d", "file": "src/opLend.sol", "lines": [50, 54], "has": "whitelisted[user] = true;"}
    found: src/opLend.sol lines 50-54: function whitelistUser(address user, string calldata nonce, bytes memory signature) public { bool isSignatureValid = ver
- [ok] gate: transfers require both addresses to be whitelisted
    {"source": "0x10dab7fd24a298513d985c5305493733b4c1262d", "file": "src/opLend.sol", "lines": [91, 97], "has": "require(whitelisted[to] == true, \"Destination address is not whitelisted\");"}
    found: src/opLend.sol lines 91-97: function transfer(address to, uint256 value) public override returns (bool) { address owner = _msgSender(); require(whit
- [ok] setter: the owner can replace the backend signer
    {"source": "0x10dab7fd24a298513d985c5305493733b4c1262d", "file": "src/opLend.sol", "lines": [46, 48], "has": "function updateBackendSigner(address newSigner) public onlyOwner {"}
    found: src/opLend.sol lines 46-48: function updateBackendSigner(address newSigner) public onlyOwner { backendSigner = newSigner; }
- [ok] mintpath: the owner's mint whitelists the receiver without a signature
    {"source": "0x10dab7fd24a298513d985c5305493733b4c1262d", "file": "src/opLend.sol", "lines": [32, 36], "has": "whitelisted[to] = true;"}
    found: src/opLend.sol lines 32-36: function mint(address to, uint256 amount) public onlyOwner { require(totalSupply() + amount <= MAX_SUPPLY, "Total supply
- [ok] slot: backendSigner, slot 10, is 0x499603a70dc410c50a435d0cd40c656bef4685fd
    {"storage": "0x10dab7fd24a298513d985c5305493733b4c1262d", "slot": "0xa", "is": "0x000000000000000000000000499603a70dc410c50a435d0cd40c656bef4685fd"}
    found: 0x000000000000000000000000499603a70dc410c50a435d0cd40c656bef4685fd
- [ok] signercode: the stored signer has no code at the block
    {"code": "0x499603a70dc410c50a435d0cd40c656bef4685fd", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner who can replace the signer
    {"call": "0x10dab7fd24a298513d985c5305493733b4c1262d", "fn": "owner()(address)", "is": "0x38207c4961fcf6af22a47cea9109120a4b31823f"}
    found: 0x38207c4961fcf6af22a47cea9109120a4b31823f
- [ok] ownercode: the owner is a contract
    {"code": "0x38207c4961fcf6af22a47cea9109120a4b31823f", "is": "contract"}
    found: contract, 8,643 bytes
- [ok] supply: the token has a supply at the block, so the address is in use
    {"call": "0x10dab7fd24a298513d985c5305493733b4c1262d", "fn": "totalSupply()(uint256)", "is": "354176763497"}
    found: 354176763497
- [ok] ownerdiamond: the owner is an EIP-2535 diamond (diamondCut in its code)
    {"selector": "0x38207c4961fcf6af22a47cea9109120a4b31823f", "fn": "diamondCut((address,uint8,bytes4[])[],address,bytes)"}
    found: 0x1f931c1c present
- [ok] facet-route: the diamond's updateBackendSigner runs facet 0xAC3F
    {"call": "0x38207c4961fcf6af22a47cea9109120a4b31823f", "fn": "facetAddress(bytes4)(address)", "args": ["0x898cdb86"], "is": "0xAC3FC66A4BfA086B9f888cDb6e5f46bA7459E517"}
    found: 0xac3fc66a4bfa086b9f888cdb6e5f46ba7459e517
- [ok] facet-store: its updateBackendSigner handler loads, masks and stores the diamond's own slot ...3ac4 and returns, with no call
    {"bytecode": "0xac3fc66a4bfa086b9f888cdb6e5f46ba7459e517", "has": "7f59e0e729f2834cb0c17527364da274fd4616a74109d139d3cbf722794f6d3ac45416177f59e0e729f2834cb0c17527364da274fd4616a74109d139d3cbf722794f6d3ac4555f80f3"}
    found: present in 4,457 bytes
- [ok] diamond-owner: the diamond's owner
    {"call": "0x38207c4961fcf6af22a47cea9109120a4b31823f", "fn": "owner()(address)", "is": "0xC11f4C91a201461a22EEE735E7EF6f07cdecEcbF"}
    found: 0xc11f4c91a201461a22eee735e7ef6f07cdececbf
- [ok] safe-threshold: the diamond's owner is a Safe with threshold 2
    {"call": "0xc11f4c91a201461a22eee735e7ef6f07cdececbf", "fn": "getThreshold()(uint256)", "is": "2"}
    found: 2
