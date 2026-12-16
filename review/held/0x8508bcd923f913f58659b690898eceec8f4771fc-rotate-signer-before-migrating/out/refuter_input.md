# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Shipping quote signer needs a new key before its account takes real code

Contract: OmniShippingWrapper 0x8508bcd923f913f58659b690898eceec8f4771fc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer first.

What happens: Shipping quotes and redeems require an ECDSA signature recovering to the stored signer. If that signer's account takes real code, recovery fails and those calls revert until the owner replaces it. At the block the signer and fee receiver are set; the signer has no code and sent no transactions.

What the team can do: Have the owner call setSigner with a new key before the signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code) checks each signed quote by recovering the signer with ECDSA and comparing it with the stored signer.
- [setSigner](https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code) is restricted to the owner, who can replace the stored signer.

# Sentences of What happens

- what-1: Shipping quotes and redeems require an ECDSA signature recovering to the stored signer.  (checks: signersrc, signercall, shipentry, shipsig, redeemsig, redeemsig1, ecrec)
- what-2: If that signer's account takes real code, recovery fails and those calls revert until the owner replaces it.  (checks: shipsig, redeemsig, ecrec, ecrecerr, setter, setterwrite, ownercall, ownercode, ownernonce)
- what-3: At the block the signer and fee receiver are set; the signer has no code and sent no transactions.  (checks: signercall, signercode, signernonce, feecall)

# Other parts and their checks

- evidence-1: checks shipsig, redeemsig, redeemsig1, ecrec
- evidence-2: checks setter, setterwrite, ownercall, ownercode, ownernonce
- justification: checks shipsig, redeemsig, ecrec, setter, setterwrite, ownercall, ownercode, ownernonce
- action: checks setter, setterwrite, ownercall, ownercode, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] signersrc: the contract stores a signer for the shipping quote
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "lines": [30, 31], "has": "Signer used to sign the quote for shipping"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 30-31: //Signer used to sign the quote for shipping address private $signer = 0xee5F2601fe23F7bD4A95ebdc8ee48b853a68Dd87;
- [ok] signercall: the stored signer at the block is 0xee5F2601fe23F7bD4A95ebdc8ee48b853a68Dd87
    {"call": "0x8508bcd923f913f58659b690898eceec8f4771fc", "fn": "signer()(address)", "is": "0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87"}
    found: 0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87
- [ok] shipentry: the purchase with shipping calls the shipping quote check
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "line": 107, "has": "_checkShippingSignature(calls, shippingParamsBytes, signature);"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 107-107: _checkShippingSignature(calls, shippingParamsBytes, signature);
- [ok] shipsig: the shipping quote check compares the recovered address with the stored signer
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "line": 285, "has": "if (hash.toEthSignedMessageHash().recover(signature) != $signer) {"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 285-285: if (hash.toEthSignedMessageHash().recover(signature) != $signer) {
- [ok] redeemsig: redeemUnlockedItems compares the recovered address with the stored signer
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "line": 218, "has": "if (hash.toEthSignedMessageHash().recover(signature) != $signer) {"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 218-218: if (hash.toEthSignedMessageHash().recover(signature) != $signer) {
- [ok] redeemsig1: redeemUnlockedItemSingleContract compares the recovered address with the stored signer
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "line": 171, "has": "if (hash.toEthSignedMessageHash().recover(signature) != $signer) {"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 171-171: if (hash.toEthSignedMessageHash().recover(signature) != $signer) {
- [ok] ecrec: the library recovers the signer with ecrecover
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] ecrecerr: recover reverts when ecrecover yields no valid signer
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "lines": [88, 92], "has": "_throwError(error);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 88-92: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] setter: setSigner is restricted to the owner
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "lines": [354, 356], "has": "function setSigner(address newSigner) external onlyOwner"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 354-356: function setSigner(address newSigner) external onlyOwner { $signer = newSigner; }
- [ok] setterwrite: setSigner replaces the stored signer
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "line": 355, "has": "$signer = newSigner;"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 355-355: $signer = newSigner;
- [ok] ownercall: the owner at the block is 0x6884efd53b2650679996D3Ea206D116356dA08a9
    {"call": "0x8508bcd923f913f58659b690898eceec8f4771fc", "fn": "owner()(address)", "is": "0x6884efd53b2650679996d3ea206d116356da08a9"}
    found: 0x6884efd53b2650679996d3ea206d116356da08a9
- [ok] ownercode: the owner account has no code
    {"code": "0x6884efd53b2650679996d3ea206d116356da08a9", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner account has sent transactions
    {"nonce": "0x6884efd53b2650679996d3ea206d116356da08a9", "min": 1}
    found: 689
- [ok] signercode: the stored signer account has no code at the block
    {"code": "0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the stored signer account has sent no transactions
    {"nonce": "0xee5f2601fe23f7bd4a95ebdc8ee48b853a68dd87", "is": 0}
    found: 0
- [ok] feecall: the fee receiver is set at the block
    {"call": "0x8508bcd923f913f58659b690898eceec8f4771fc", "fn": "omniFeeReceiver()(address)", "is": "0xf6df84cdc4f1a1cf98da10a96e73be1406111d98"}
    found: 0xf6df84cdc4f1a1cf98da10a96e73be1406111d98
- [ok] feesrc: the signed purchase path refuses to run while the fee receiver is unset
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "line": 292, "has": "if (_omniFeeReceiver == address(0)) {"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 292-292: if (_omniFeeReceiver == address(0)) {
- [ok] expiry: the shipping quote check refuses a quote only after its own expiry time
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "lines": [281, 283], "has": "if (block.timestamp > quoteExpirationTimestamp) {"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 281-283: if (block.timestamp > quoteExpirationTimestamp) { _revert(QuoteExpired.selector); }
- [ok] noship: the purchase without shipping takes no signature
    {"source": "0x8508bcd923f913f58659b690898eceec8f4771fc", "file": "src/OmniShippingWrapper/OmniShippingWrapper.sol", "line": 63, "has": "function batchPurchaseNoShipping(BatchPurchaseParams[] calldata calls, address paymentToken, address vault)"}
    found: src/OmniShippingWrapper/OmniShippingWrapper.sol lines 63-63: function batchPurchaseNoShipping(BatchPurchaseParams[] calldata calls, address paymentToken, address vault)
