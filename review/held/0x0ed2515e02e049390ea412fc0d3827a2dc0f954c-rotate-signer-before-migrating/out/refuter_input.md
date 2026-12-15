# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Red envelope claims stop if the signer key's account moves to real code

Contract: RedEnvelope 0x0ed2515e02e049390ea412fc0d3827a2dc0f954c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code)

Why this severity: Nothing breaks unless the signer's account moves to real code, and the owner can replace the signer first.

What happens: Claimants open its ETH envelopes with a password and an ECDSA signature from one stored signer key. If that key's account moves to real code, claims fail until the owner sets a new signer; an EIP-7702 delegation still works. Creators reclaim their ETH after a day unsigned. It holds no ETH now.

What the team can do: Replace the signer with setSigner before the signer's account moves to real code.

Evidence:
- [openEnvelope](https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code) requires that the signature recovers to the stored signer.
- [setSigner](https://etherscan.io/address/0x0ed2515e02e049390ea412fc0d3827a2dc0f954c#code) lets the owner, an account with no code, replace the signer.

# Sentences of What happens

- what-1: Claimants open its ETH envelopes with a password and an ECDSA signature from one stored signer key.  (checks: open, cmp, signer)
- what-2: If that key's account moves to real code, claims fail until the owner sets a new signer; an EIP-7702 delegation still works.  (checks: cmp, setter, owner)
- what-3: Creators reclaim their ETH after a day unsigned. It holds no ETH now.  (checks: return, eth)

# Other parts and their checks

- evidence-1: checks open, cmp
- evidence-2: checks setter, owner, ownercode
- justification: checks cmp, setter, owner
- action: checks setter, owner
- whose (users): checks deposit, return
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] open: openEnvelope requires the signature check to pass before paying out
    {"source": "0x0ed2515e02e049390ea412fc0d3827a2dc0f954c", "file": "contracts/RedEnvelope.sol", "line": 46, "has": "require(recover(signature, unhashedPassword), \"signature does not seem to be provided by signer\");"}
    found: contracts/RedEnvelope.sol lines 46-46: require(recover(signature, unhashedPassword), "signature does not seem to be provided by signer");
- [ok] cmp: the recovered address must equal the stored signer
    {"source": "0x0ed2515e02e049390ea412fc0d3827a2dc0f954c", "file": "contracts/IEnvelope.sol", "lines": [206, 207], "has": "return (addr == signer_);"}
    found: contracts/IEnvelope.sol lines 206-207: address addr = keccak256(abi.encode(msg.sender, unhashedPassword)).toEthSignedMessageHash().recover(signature); return (
- [ok] setter: the owner can replace the stored signer
    {"source": "0x0ed2515e02e049390ea412fc0d3827a2dc0f954c", "file": "contracts/IEnvelope.sol", "lines": [197, 199], "has": "function setSigner(address signer) public onlyOwner {"}
    found: contracts/IEnvelope.sol lines 197-199: function setSigner(address signer) public onlyOwner { signer_ = signer; }
- [ok] owner: the owner that can call setSigner
    {"call": "0x0ed2515e02e049390ea412fc0d3827a2dc0f954c", "fn": "owner()(address)", "is": "0xa66b1193a21be7ff7a5fd50f11a890401a5f1ed8"}
    found: 0xa66b1193a21be7ff7a5fd50f11a890401a5f1ed8
- [ok] ownercode: the owner is an account with no code
    {"code": "0xa66b1193a21be7ff7a5fd50f11a890401a5f1ed8", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer: signer_ (slot 2, after Ownable and ReentrancyGuard) is set
    {"storage": "0x0ed2515e02e049390ea412fc0d3827a2dc0f954c", "slot": "0x2", "is": "0x000000000000000000000000fd4ec0090fc665f013e4c5bc6b05822034397c39"}
    found: 0x000000000000000000000000fd4ec0090fc665f013e4c5bc6b05822034397c39
- [ok] deposit: an envelope holds the ETH its creator deposited
    {"source": "0x0ed2515e02e049390ea412fc0d3827a2dc0f954c", "file": "contracts/RedEnvelope.sol", "lines": [37, 42], "has": "envelope.balance = msg.value;"}
    found: contracts/RedEnvelope.sol lines 37-42: envelope.creator = msg.sender; envelope.timestamp = block.timestamp; for (uint i=0; i < hashedPassword.length; i++) { en
- [ok] return: the creator takes back an envelope's ETH after a day without a signature
    {"source": "0x0ed2515e02e049390ea412fc0d3827a2dc0f954c", "file": "contracts/RedEnvelope.sol", "lines": [11, 19], "has": "require(block.timestamp - env.timestamp > 86400, \"Need to wait for 1 day for the return!\");"}
    found: contracts/RedEnvelope.sol lines 11-19: function returnEnvelope(uint64 envelopeID) public nonReentrant { Envelope storage env = idToEnvelopes[envelopeID]; requi
- [ok] eth: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0ed2515e02e049390ea412fc0d3827a2dc0f954c"], "is": "0"}
    found: 0
