---
id: contract-2405229e-fixed-signer
format: 2
title: This Morpho helper's signed authorizations stop if its owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner key takes real code; the owner keeps its direct setAuthorization call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  name: "BlueBuyCallback"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2405229e208e7c93d17f127a21631e4571dfc072#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep owner 0xe98c...c6d1 free of real code while signed authorizations are needed, or use setAuthorization directly.
evidence_level: source
checks:
- id: owner
  call: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  fn: OWNER()(address)
  is: "0xe98c0c31d42af8deaf4c108f47e91a690db4c6d1"
  says: OWNER() is 0xe98c0c31d42af8deaf4c108f47e91a690db4c6d1
  for:
  - what
  - whose
  - evidence-1
- id: blue
  call: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  fn: BLUE()(address)
  is: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  says: BLUE() is the Morpho Blue singleton
  for:
  - what
- id: midnight
  call: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  fn: MIDNIGHT()(address)
  is: "0x471686c42792f93528b000bef54bc10e3aa2045f"
  says: MIDNIGHT() is the Midnight contract this helper serves
  for:
  - what
- id: selsig
  selector: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  fn: setAuthorizationWithSig((address,address,bool,uint256,uint256),(uint8,bytes32,bytes32))
  says: the contract has setAuthorizationWithSig
  for:
  - what
  - evidence-1
- id: prec
  bytecode: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  has: 805260015afa
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  has: 7f000000000000000000000000e98c0c31d42af8deaf4c108f47e91a690db4c6d11614
  says: the recovered address is compared with the immutable owner
  for:
  - what
  - evidence-1
  - justification
  - action
- id: event
  bytecode: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  has: 7fbae999fc435f6200224444d8535f1936f9abd69060fcaec680f690f1810ae36a
  says: a valid signature emits SetAuthorizationWithSig(address,uint256)
  for:
  - notes
- id: signonce
  call: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  fn: nonce()(uint256)
  is: "0"
  says: "the signature nonce is 0: no signed authorization has run"
  for:
  - evidence-2
- id: direct
  call: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  fn: setAuthorization(address,bool)()
  args:
  - "0x000000000000000000000000000000000000dEaD"
  - true
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x30cd7471"
  says: setAuthorization reverts NotOwner() for any caller but the owner
  for:
  - justification
  - whose
  - evidence-2
- id: blueauth
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: isAuthorized(address,address)(bool)
  args:
  - "0x2405229e208e7c93d17f127a21631e4571dfc072"
  - "0xe98c0c31d42af8deaf4c108f47e91a690db4c6d1"
  is: "true"
  says: on Morpho Blue the owner is authorized to act for this contract, so it can withdraw the contract's positions directly
  for:
  - justification
  - whose
  - notes
- id: owner-code
  code: "0xe98c0c31d42af8deaf4c108f47e91a690db4c6d1"
  is: empty
  says: the owner key's account has no code
  for:
  - evidence-2
  - action
- id: owner-nonce
  nonce: "0xe98c0c31d42af8deaf4c108f47e91a690db4c6d1"
  is: 130
  says: the owner key has sent 130 transactions
  for:
  - evidence-2
- id: src-sig
  source: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  file: BlueBuyCallback.sol
  line: 59
  has: require(signer != address(0) && signer == authorization.authorizer && signer == OWNER, InvalidSignature());
  says: setAuthorizationWithSig requires the recovered signer to be OWNER
  for:
  - what
  - evidence-1
  - justification
- id: src-direct
  source: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  file: BlueBuyCallback.sol
  line: 44
  has: require(msg.sender == OWNER, NotOwner());
  says: setAuthorization requires the caller to be OWNER
  for:
  - justification
  - evidence-1
- id: src-ctor
  source: "0x2405229e208e7c93d17f127a21631e4571dfc072"
  file: BlueBuyCallback.sol
  line: 40
  has: IMorpho(BLUE).setAuthorization(OWNER, true);
  says: the constructor authorizes OWNER on Morpho Blue for this contract
  for:
  - justification
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26178-5252-76dd-9d41-c404533f382c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setAuthorizationWithSig needs the recovered OWNER, an immutable key with no code; setAuthorization runs for OWNER only and stays (checks direct, cmp, owner-code)"
  claims: "73c1dd78f1c042ee5a6b602fd4cf815e820c822d093d604038d468c1d6837acf"
related: []
---

## What happens

This contract parks funds on Morpho Blue for a Midnight buy offer. Its owner, an ECDSA key fixed in its code, authorizes others on Blue directly or by a signature that must recover to it. If that key's account takes real code, the signed path stops; its direct calls stay.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x2405229e208e7c93d17f127a21631e4571dfc072#code) compares the ecrecover result of an authorization signature with the fixed owner 0xe98c...c6d1.
- That [key](https://etherscan.io/address/0xe98c0c31d42af8deaf4c108f47e91a690db4c6d1) has no code and has sent 130 transactions; only it can call setAuthorization, and no signed authorization has run.

## Reviewer notes

### Mechanism

OWNER(), BLUE() (Morpho Blue 0xbbbb...ffcb) and MIDNIGHT() (0x4716...045f) are immutables. setAuthorizationWithSig (0x8069218f) takes an authorization (authorizer, authorized, flag, nonce, deadline) and a (v, r, s) signature, checks the deadline and the nonce (0 at the block), recovers the signer through the precompile with all remaining gas and requires it to equal OWNER (pc 0x781 in the first copy), then emits SetAuthorizationWithSig. setAuthorization (0xeecea000) requires CALLER == OWNER (NotOwner 0x30cd7471) and calls Morpho Blue's setAuthorization. skim(address) sends a token balance to OWNER; onBuy and buyerAssetsBound serve MIDNIGHT. On Morpho Blue the owner is authorized for this contract, so it can withdraw the contract's positions itself. The owner has no setter: replacing it needs a new contract.

### Checks

- eth_getCode at block 26,590,000: 5,275 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x2405229e208e7c93d17f127a21631e4571dfc072: verified on Blockscout, name BlueBuyCallback
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path to the owner's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).
- Sourcify for 0x471686c42792f93528b000bef54bc10e3aa2045f (MIDNIGHT()): verified, name Midnight

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
- 2026-12-10: pattern PQ-17 to PQ-19 on review: the owner keeps the same act by a direct setAuthorization call (patterns.md, choosing step 3).
- 2026-12-10: on review the source is now verified on Blockscout (BlueBuyCallback): name, code and the source checks added.
