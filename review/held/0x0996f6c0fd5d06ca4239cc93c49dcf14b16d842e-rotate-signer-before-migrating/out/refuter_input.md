# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ReserveOracle reports stop for attesters whose accounts take real code

Contract: ReserveOracle 0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code)

Why this severity: A report needs an attester's ECDSA signature; the owner can replace the attester before it migrates.

What happens: ReserveOracle accepts a report only with ECDSA signatures from its attester set. A junk signature is refused; the owner sets the attesters with setAttester. An attester whose account takes real code stops counting; the owner can replace it. No report has ever been posted: the oracle is dormant.

What the team can do: Replace each attester with setAttester before its account takes real code, or reports stop.

Evidence:
- [postReserve](https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code) recovers each signature with ECDSA and requires it to be an attester's.
- [setAttester](https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code) is owner-gated and the owner is the attester set at this block.

# Sentences of What happens

- what-1: ReserveOracle accepts a report only with ECDSA signatures from its attester set.  (checks: post-body, recover, attester-check)
- what-2: A junk signature is refused; the owner sets the attesters with setAttester.  (checks: recover, setter)
- what-3: An attester whose account takes real code stops counting; the owner can replace it.  (checks: attester-check, setter)
- what-4: No report has ever been posted: the oracle is dormant.  (checks: epoch)

# Other parts and their checks

- evidence-1: checks recover, attester-check
- evidence-2: checks setter, attester
- justification: checks attester-check, setter
- action: checks recover, attester-check, setter
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "ReserveOracle"}

# The author's checks, as run

- [ok] name-line: the verified source names the contract ReserveOracle
    {"source": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "file": "src/ReserveOracle.sol", "line": 13, "has": "contract ReserveOracle is EIP712, Ownable {"}
    found: src/ReserveOracle.sol lines 13-13: contract ReserveOracle is EIP712, Ownable {
- [ok] code-here: the address runs its own 4,754 bytes of oracle code
    {"code": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "is": "contract", "bytes": 4754}
    found: contract, 4,754 bytes
- [ok] post-body: postReserve is defined here
    {"source": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "file": "src/ReserveOracle.sol", "line": 92, "has": "function postReserve(ReserveReport calldata r, bytes[] calldata sigs) external {"}
    found: src/ReserveOracle.sol lines 92-92: function postReserve(ReserveReport calldata r, bytes[] calldata sigs) external {
- [ok] enough: a report needs at least threshold signatures
    {"source": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "file": "src/ReserveOracle.sol", "line": 94, "has": "if (sigs.length < threshold) revert InsufficientSigners();"}
    found: src/ReserveOracle.sol lines 94-94: if (sigs.length < threshold) revert InsufficientSigners();
- [ok] recover: each signature is recovered with ECDSA
    {"source": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "file": "src/ReserveOracle.sol", "line": 99, "has": "address signer = ECDSA.recover(h, sigs[i]);"}
    found: src/ReserveOracle.sol lines 99-99: address signer = ECDSA.recover(h, sigs[i]);
- [ok] attester-check: the recovered address must be an attester
    {"source": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "file": "src/ReserveOracle.sol", "line": 100, "has": "if (!isAttester[signer]) revert UnknownSigner();"}
    found: src/ReserveOracle.sol lines 100-100: if (!isAttester[signer]) revert UnknownSigner();
- [ok] setter: the owner can add or remove an attester
    {"source": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "file": "src/ReserveOracle.sol", "line": 53, "has": "function setAttester(address a, bool enabled) external onlyOwner {"}
    found: src/ReserveOracle.sol lines 53-53: function setAttester(address a, bool enabled) external onlyOwner {
- [ok] threshold: one signature is enough for a report
    {"call": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "fn": "threshold()(uint256)", "is": "1"}
    found: 1
- [ok] attester: the owner is the attester at this block
    {"call": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "fn": "isAttester(address)(bool)", "args": ["0x33fef7d4a004db13b0b98284466bb629bab2f202"], "is": true}
    found: True
- [ok] owner: the owner is set at this block
    {"call": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "fn": "owner()(address)", "is": "0x33fef7d4a004db13b0b98284466bb629bab2f202"}
    found: 0x33fef7d4a004db13b0b98284466bb629bab2f202
- [ok] epoch: no report has ever been posted
    {"call": "0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e", "fn": "latestEpoch()(uint256)", "is": "0"}
    found: 0
