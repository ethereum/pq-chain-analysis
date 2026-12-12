---
id: dexrouter-07e05a22-rotate-signer-before-migrating
format: 2
title: Uninitialized DexRouter would refuse swaps once its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks today: no signer is set. Once started, a signer moving to real code stops counting
  until replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  name: DexRouter
  code: verified
  code_url: https://etherscan.io/address/0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2#code
  copies: 2
  family: 593d9b2cc6d7910f0afd698144a8b48c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer key with setValidSigner before that signer's account moves to real code, if this router
  is ever initialized.
evidence_level: source
checks:
- id: ecdsa
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/libraries/SigVerify.sol
  lines:
  - 96
  - 103
  has: 0x01,
  says: the ticket's signer is recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: msg
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/libraries/SigVerify.sol
  lines:
  - 77
  - 81
  has: mstore(freePtr, caller())
  says: the signed message is the caller, a router flag, a deadline and the chain id
  for:
  - evidence-1
- id: require
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/libraries/SigVerify.sol
  lines:
  - 111
  - 114
  has: signer != address(0) && validSigner[signer],
  says: a zero or unlisted signer reverts with Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: commission-sig
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/libraries/CommissionLib.sol
  line: 52
  has: SigVerify._verify_sig();
  says: _getCommissionInfo checks the signature before anything else
  for:
  - evidence-1
  - what
- id: v3-sig
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/DexRouter.sol
  line: 705
  has: CommissionInfo memory commissionInfo = _getCommissionInfo();
  says: the Uniswap V3 swap paths call _getCommissionInfo
  for:
  - what
- id: smart-sig
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/DexRouter.sol
  line: 796
  has: CommissionInfo memory commissionInfo = _getCommissionInfo();
  says: the smart swap paths call _getCommissionInfo
  for:
  - what
- id: unx-sig
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/DexRouter.sol
  line: 864
  has: CommissionInfo memory commissionInfo = _getCommissionInfo();
  says: the Unxswap paths call _getCommissionInfo
  for:
  - what
- id: setter
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/DexRouter.sol
  lines:
  - 435
  - 438
  has: require(msg.sender == admin || msg.sender == owner(), "na");
  says: setValidSigner lets the owner or the admin add or remove a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-src
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/DexRouter.sol
  lines:
  - 66
  - 69
  has: __Ownable_init();
  says: initialize makes its caller the owner and has no caller check
  for:
  - action
  - evidence-2
  - justification
- id: init-flag
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 63
  has: uint8 private _initialized;
  says: the initializer flag is the first variable, in slot 0
  for:
  - evidence-2
- id: slot0
  storage: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the initializer flag is zero: initialize has never run'
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the router has no owner
  for:
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the router has no admin
  for:
  - evidence-2
  - justification
  - what
- id: init-open
  call: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  data: '0x8129fc1c'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize() succeeds for an arbitrary caller at the block
  for:
  - action
  - evidence-2
  - justification
- id: swap-reverts
  call: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  data: '0x0d5f0e3b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: a uniswapV3SwapTo call without a valid ticket reverts with Invalid signature
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  has: 1626ba7e
  absent: true
  says: the router never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: not-yet
  code: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  is: empty
  at: 22216126
  says: no code at block 22,216,126
  for:
  - what
- id: deployed
  code: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  is: contract
  at: 22216127
  says: the router was deployed at block 22,216,127
  for:
  - what
- id: twin-code
  bytecode: '0x4aaff823c74a3c0548ab871c77fc4e99a92bb5c7'
  has: a2646970667358221220464d1ec06b0f0e4220572e82ed836d3e571269ae4133e0d581201a2dabdcc91064736f6c63430008110033
  says: 0x4aAFF823 carries this router's compiler metadata hash, so it is built from the same source
  for:
  - evidence-3
- id: twin-bytes
  code: '0x4aaff823c74a3c0548ab871c77fc4e99a92bb5c7'
  is: contract
  bytes: 22292
  says: 0x4aAFF823 runs 22,292 bytes of code, the size of this router's
  for:
  - evidence-3
- id: twin-not-yet
  code: '0x4aaff823c74a3c0548ab871c77fc4e99a92bb5c7'
  is: empty
  at: 22216128
  says: no code at 0x4aAFF823 at block 22,216,128
  for:
  - evidence-3
- id: twin-deployed
  code: '0x4aaff823c74a3c0548ab871c77fc4e99a92bb5c7'
  is: contract
  at: 22216129
  says: 0x4aAFF823 was deployed at block 22,216,129
  for:
  - evidence-3
- id: twin-owner
  call: '0x4aaff823c74a3c0548ab871c77fc4e99a92bb5c7'
  fn: owner()(address)
  is: '0xc64715599f5910ae6fd5c3900850c561a44bd413'
  says: 0x4aAFF823 is owned by 0xC6471559
  for:
  - evidence-3
- id: twin-1967
  storage: '0x4aaff823c74a3c0548ab871c77fc4e99a92bb5c7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 0x4aAFF823 is not an EIP-1967 proxy
  for:
  - notes
- id: dep-eoa
  code: '0xc64715599f5910ae6fd5c3900850c561a44bd413'
  is: empty
  says: the twin's owner is an account without code
  for:
  - evidence-3
- id: dep-nonce
  nonce: '0xc64715599f5910ae6fd5c3900850c561a44bd413'
  min: 91
  says: that account has sent 91 transactions
  for:
  - notes
- id: ap-const
  source: '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  file: contracts/8/libraries/CommonUtils.sol
  line: 53
  has: _APPROVE_PROXY = 0xBb686278C6EB5B0a9Cc4406F8Db5A79BfaF53a99;
  says: the token-approval contract is a constant
  for:
  - notes
- id: ap-off
  call: '0xbb686278c6eb5b0a9cc4406f8db5a79bfaf53a99'
  fn: allowedApprove(address)(bool)
  args:
  - '0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2'
  is: false
  says: the token-approval contract does not allow this router
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-07e05a22, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DexRouter (OKX deployer 0xc6471559, standalone): ticketed swaps run only if ECDSA recovers a
    key listed in validSigner, which owner or admin replace with setValidSigner. Never initialized (slot 0, owner
    and admin zero), so no signer was ever set; initialize is still open, so it can be started here (lane ruling
    1: OKX runs DexRouter without proxies; the twin 0x4aaff823 was initialized directly two blocks later). LOW ->
    INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: SigVerify and setValidSigner establish PQ-17; pinned checks confirm the disclosed dormant, restartable state, and brief.md lists no duplicate."
  claims: "0429f9ff7804fc8433085135422e3642661d3d49f45835f7ca66bb8a916a274f"
related: []
---

## What happens

This DexRouter accepts a swap only with a ticket from a stored signer key. Deployed at block 22,216,127 and never initialized, it has no owner or signer, so every swap reverts. Once started, a signer whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- The [source](https://etherscan.io/address/0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2#code) recovers the ticket's signer with ecrecover; unless validSigner lists it, the swap reverts "Invalid signature".
- [initialize](https://etherscan.io/address/0x07e05a221ab1faf503c41e0a2f927b3b93ec46e2#code) has never run and is open to anyone; owner() and admin() are zero, and setValidSigner needs one of them.
- A router with the same code at [0x4aAFF823](https://etherscan.io/address/0x4aaff823c74a3c0548ab871c77fc4e99a92bb5c7), deployed at block 22,216,129, is owned by account 0xC6471559, which has no code.

## Reviewer notes

### Mechanism

Every swap entry point (smartSwapTo, unxswapTo, uniswapV3SwapTo and their order-id, permit and XBridge variants, swapWrap) reaches _getCommissionInfo, which calls _verify_sig first; smartSwapByInvestWithRefund calls _verify_sig directly. _verify_sig reads a flagged word near the end of the calldata, builds the personal-sign hash of (caller, a fixed router flag, deadline, chain id), calls the ecrecover precompile with all remaining gas, and requires a non-zero signer that validSigner marks true, else it reverts with "Invalid signature". Under EIP-8151 a signer whose account has real code recovers nothing and the swap gets that revert; there is no ERC-1271 path. setValidSigner, callable by the owner or the admin, adds or removes a signer. At block 26,438,999 the initializer flag in slot 0 is zero and owner() and admin() are zero, so no signer has ever been added, and a test swap reverts with "Invalid signature". initialize() is unguarded: its first caller becomes owner and could then add signers. Swaps that pull a caller's tokens also need the token-approval contract 0xBb686278 (a constant in the code) to allow this router, and it does not at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is a staticcall with gas(), so it forwards all remaining gas (SigVerify.sol line 97).
- Ruled out: an ERC-1271 path for a signer with real code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: removal as an implementation that only proxies use: the address is not a proxy target in the scan's tables, and the same code runs on its own, without a proxy, at 0x4aAFF823, whose EIP-1967 implementation slot is empty and whose owner was set by its own initialize; this address stays startable through its open initialize, so it is a dormant contract, not unused implementation code.
- Ruled out: a key holder to address: no signer, owner or admin exists at this address at the block; the twin router at 0x4aAFF823 is a separate contract with its own owner and is not this card.
- Ruled out: a token pull through the approval contract today: allowedApprove(0x07e05a22) on 0xBb686278 is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
