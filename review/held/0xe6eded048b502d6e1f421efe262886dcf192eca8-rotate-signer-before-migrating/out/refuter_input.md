# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Stock router stops for users while its trusted signer account has real code

Contract: MasterRouterExtension 0xe6eded048b502d6e1f421efe262886dcf192eca8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3a8a98d341589734b23d841e2683e0a196c09634#code)

Why this severity: Works until the trusted signer's account takes real code; the stored governor can then install a new key.

What happens: A user mints or redeems tokenized stocks through this router, spending their own funds. Each action needs a signature recovered with ECDSA against the stored trusted signer. A signer whose account takes real code stops verifying until the governor sets another; a delegation keeps working.

What the team can do: Replace the trusted signer with setTrustedSigner before that signer's account takes real code; a delegation needs no change.

Evidence:
- The [verified source](https://sourcify.dev/server/repo-ui/1/0x3a8a98d341589734b23d841e2683e0a196c09634) recovers each action's signature and requires the stored trusted signer.
- [setTrustedSigner](https://sourcify.dev/server/repo-ui/1/0x3a8a98d341589734b23d841e2683e0a196c09634) replaces the signer; only the stored governor can call it.

# Sentences of What happens

- what-1: A user mints or redeems tokenized stocks through this router, spending their own funds.  (checks: route, route-redeem)
- what-2: Each action needs a signature recovered with ECDSA against the stored trusted signer.  (checks: recover, signer)
- what-3: A signer whose account takes real code stops verifying until the governor sets another; a delegation keeps working.  (checks: recover, signer-code, set-signer, governor, governor-live)

# Other parts and their checks

- evidence-1: checks recover, signer
- evidence-2: checks set-signer, governor, governor-live
- justification: checks recover, set-signer, signer-code, governor-live
- action: checks set-signer, governor-live
- whose (users): checks route, route-redeem
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] signer: the router stores the trusted signer whose authorization every action needs
    {"call": "0xe6eded048b502d6e1f421efe262886dcf192eca8", "fn": "trustedSigner()(address)", "is": "0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7"}
    found: 0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7
- [ok] governor: the stored governor, the only account that can replace that signer
    {"call": "0xe6eded048b502d6e1f421efe262886dcf192eca8", "fn": "governor()(address)", "is": "0x7c5e912e65f7498f002ede5fc0096b683317b7bd"}
    found: 0x7c5e912e65f7498f002ede5fc0096b683317b7bd
- [ok] recover: each action's signature is recovered with ECDSA and must match the stored trusted signer; there is no contract-signature check
    {"source": "0x3a8a98d341589734b23d841e2683e0a196c09634", "file": "src/MasterRouterExtension.sol", "lines": [242, 246], "has": "recovered != trustedSigner"}
    found: src/MasterRouterExtension.sol lines 242-246: (address recovered, ECDSA.RecoverError error,) = ECDSA.tryRecover(digest, signature); if (error == ECDSA.RecoverError.In
- [ok] set-signer: only the stored governor can replace the trusted signer
    {"source": "0x3a8a98d341589734b23d841e2683e0a196c09634", "file": "src/MasterRouterExtension.sol", "lines": [140, 144], "has": "function setTrustedSigner(address signer_) external onlyGovernor"}
    found: src/MasterRouterExtension.sol lines 140-144: function setTrustedSigner(address signer_) external onlyGovernor { _checkRoles(governor, pauseAdmin, signer_); emit Trus
- [ok] route: a mint pulls the caller's own funds from the caller straight to the adapter
    {"source": "0x3a8a98d341589734b23d841e2683e0a196c09634", "file": "src/MasterRouterExtension.sol", "lines": [178, 183], "has": "safeTransferFrom(msg.sender, info.adapter, action.amountIn)"}
    found: src/MasterRouterExtension.sol lines 178-183: AdapterRegistry.AdapterInfo memory info = _getOndoAdapter(adapterId, action.adapterAddress); IOndoStocksAdapter adapter 
- [ok] route-redeem: a redeem pulls the caller's own stocks from the caller straight to the adapter
    {"source": "0x3a8a98d341589734b23d841e2683e0a196c09634", "file": "src/MasterRouterExtension.sol", "lines": [196, 200], "has": "safeTransferFrom(msg.sender, info.adapter, action.amountIn)"}
    found: src/MasterRouterExtension.sol lines 196-200: AdapterRegistry.AdapterInfo memory info = _getOndoAdapter(adapterId, action.adapterAddress); IERC20(action.quote.asset).
- [ok] signer-code: the trusted signer's account holds no code, so its signature verifies today
    {"code": "0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the trusted signer's account has never sent a transaction, so its key is presumed live
    {"nonce": "0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7", "is": 0}
    found: 0
- [ok] governor-live: the governor's key has sent transactions, so it can act
    {"nonce": "0x7c5e912e65f7498f002ede5fc0096b683317b7bd", "min": 1}
    found: 52
- [ok] unpaused: the router is not paused at the block
    {"call": "0xe6eded048b502d6e1f421efe262886dcf192eca8", "fn": "paused()(bool)", "is": "false"}
    found: False
