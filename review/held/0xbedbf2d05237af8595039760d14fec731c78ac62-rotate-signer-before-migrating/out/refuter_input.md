# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bridge proxy never set up; validators moving to real code could not sign

Contract: EternalStorageProxy 0xbedbf2d05237af8595039760d14fec731c78ac62
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1fe164132a01281d2261e77f5f603c04b78f5359#code)

Why this severity: Breaks only if a validator moves its account to real code; the bridge has no validators set yet.

What happens: This bridge proxy's validators submit withdrawal signatures that must recover with ECDSA to the sender's own address. It has never been set up: no validator contract is set and it holds no ETH. A validator whose account takes real code could not submit; an EIP-7702 delegation keeps working.

What the team can do: Set up the bridge with validators that can be replaced, before relying on it.

Evidence:
- [submitSignature](https://etherscan.io/address/0x1fe164132a01281d2261e77f5f603c04b78f5359#code) requires the signature to recover with ECDSA to the validator that sends it.
- [The proxy](https://etherscan.io/address/0xbedbf2d05237af8595039760d14fec731c78ac62#readProxyContract) reports isInitialized false and no validator contract.
- [Its one upgrade](https://etherscan.io/tx/0xfdd5fb104582e0d11e2abedcbbbe8aaa34d0420e1da482b0067154ecff74f172), in October 2020, pointed it at the bridge code.

# Sentences of What happens

- what-1: This bridge proxy's validators submit withdrawal signatures that must recover with ECDSA to the sender's own address.  (checks: impl, slot8, fbsubmit, fbrecover, fbecrecover)
- what-2: It has never been set up: no validator contract is set and it holds no ETH.  (checks: init, vc, eth)
- what-3: A validator whose account takes real code could not submit; an EIP-7702 delegation keeps working.  (checks: fbrecover, fbecrecover)

# Other parts and their checks

- evidence-1: checks fbsubmit, fbrecover, fbecrecover
- evidence-2: checks init, vc
- evidence-3: checks upgtx, version, slot8
- justification: checks fbrecover, init, vc
- action: checks init, vc
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"proxy_of": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "upgradeable": "yes", "admin": "0x5b878ba97bae92fc0aa6133edbf2f58d52350d65"}

# The author's checks, as run

- [ok] impl: the proxy delegates to ForeignBridge 0x1fe16413
    {"call": "0xbedbf2d05237af8595039760d14fec731c78ac62", "fn": "implementation()(address)", "is": "0x1fe164132a01281d2261e77f5f603c04b78f5359"}
    found: 0x1fe164132a01281d2261e77f5f603c04b78f5359
- [ok] slot8: the implementation slot holds the ForeignBridge address
    {"storage": "0xbedbf2d05237af8595039760d14fec731c78ac62", "slot": "0x8", "is": "0x0000000000000000000000001fe164132a01281d2261e77f5f603c04b78f5359"}
    found: 0x0000000000000000000000001fe164132a01281d2261e77f5f603c04b78f5359
- [ok] pimpl: the proxy's fallback delegates to its stored implementation
    {"source": "0xbedbf2d05237af8595039760d14fec731c78ac62", "file": "EternalStorageProxy.sol", "line": 59, "has": "address _impl = implementation();"}
    found: EternalStorageProxy.sol lines 59-59: address _impl = implementation();
- [ok] pupgrade: the proxy owner can replace the implementation
    {"source": "0xbedbf2d05237af8595039760d14fec731c78ac62", "file": "EternalStorageProxy.sol", "line": 248, "has": "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"}
    found: EternalStorageProxy.sol lines 248-248: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
- [ok] owner: the proxy owner is 0x5b878ba9
    {"call": "0xbedbf2d05237af8595039760d14fec731c78ac62", "fn": "upgradeabilityOwner()(address)", "is": "0x5b878ba97bae92fc0aa6133edbf2f58d52350d65"}
    found: 0x5b878ba97bae92fc0aa6133edbf2f58d52350d65
- [ok] slot6: the owner slot holds 0x5b878ba9
    {"storage": "0xbedbf2d05237af8595039760d14fec731c78ac62", "slot": "0x6", "is": "0x0000000000000000000000005b878ba97bae92fc0aa6133edbf2f58d52350d65"}
    found: 0x0000000000000000000000005b878ba97bae92fc0aa6133edbf2f58d52350d65
- [ok] ownerlive: the owner is an account that has sent transactions
    {"nonce": "0x5b878ba97bae92fc0aa6133edbf2f58d52350d65", "min": 789}
    found: 789
- [ok] version: the proxy is at version 1: one upgrade
    {"storage": "0xbedbf2d05237af8595039760d14fec731c78ac62", "slot": "0x7", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] upgtx: the upgrade transaction to the proxy, block 11,050,945 (October 2020), succeeded
    {"tx": "0xfdd5fb104582e0d11e2abedcbbbe8aaa34d0420e1da482b0067154ecff74f172", "to": "0xbedbf2d05237af8595039760d14fec731c78ac62", "ok": true}
    found: block 11,050,945, to 0xbedbf2d05237af8595039760d14fec731c78ac62, succeeded
- [ok] init: the bridge has never been set up
    {"call": "0xbedbf2d05237af8595039760d14fec731c78ac62", "fn": "isInitialized()(bool)", "is": false}
    found: False
- [ok] vc: no validator contract is set
    {"call": "0xbedbf2d05237af8595039760d14fec731c78ac62", "fn": "validatorContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth: the proxy holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xbedbf2d05237af8595039760d14fec731c78ac62"], "is": 0}
    found: 0
- [ok] fbsubmit: a validator submits its withdrawal signature
    {"source": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "file": "ForeignBridge.sol", "line": 520, "has": "function submitSignature(bytes signature, bytes message) external onlyValidator {"}
    found: ForeignBridge.sol lines 520-520: function submitSignature(bytes signature, bytes message) external onlyValidator {
- [ok] fbrecover: the signature must recover to the validator sending it
    {"source": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "file": "ForeignBridge.sol", "line": 523, "has": "require(msg.sender == Message.recoverAddressFromSignedMessage(signature, message));"}
    found: ForeignBridge.sol lines 523-523: require(msg.sender == Message.recoverAddressFromSignedMessage(signature, message));
- [ok] fbecrecover: the recovery is a plain ecrecover
    {"source": "0x1fe164132a01281d2261e77f5f603c04b78f5359", "file": "ForeignBridge.sol", "line": 137, "has": "return ecrecover(hashMessage(message), uint8(v), r, s);"}
    found: ForeignBridge.sol lines 137-137: return ecrecover(hashMessage(message), uint8(v), r, s);
