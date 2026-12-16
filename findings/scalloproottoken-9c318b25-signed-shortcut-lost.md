---
id: scalloproottoken-9c318b25-signed-shortcut-lost
format: 2
title: 'Dormant Scallop token: holders whose accounts take real code would lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder would lose only the signed permit, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  name: ScallopRootToken
  code: verified
  code_url: https://etherscan.io/address/0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: name()(string)
  is: Scallop
  says: name() returns Scallop at the block
  for:
  - what
- id: init-flag
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: initialized()(bool)
  is: false
  says: 'the initialized flag is false: initialize has never run'
  for:
  - evidence-3
  - what
- id: supply
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has zero total supply at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: symbol()(string)
  is: ''
  says: symbol() is empty at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() is the zero address at the block
  for:
  - evidence-3
  - what
- id: balance-self
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  is: 0
  says: the contract holds none of its own token
  for:
  - notes
- id: init-open
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: contracts/ScallopRootToken.sol
  lines:
  - 15
  - 25
  has: function initialize(address owner) external payable {
  says: initialize is external payable and guarded only by the initialized flag
  for:
  - evidence-3
  - what
- id: init-req
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: contracts/ScallopRootToken.sol
  line: 16
  has: require(!initialized, "already initialized");
  says: initialize reverts only once initialized is set
  for:
  - evidence-3
  - what
- id: init-mint
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: contracts/ScallopRootToken.sol
  line: 23
  has: _mint(owner, 100000000 * 1e18);
  says: initialize mints 100,000,000 SCLP to the owner it names
  for:
  - what
- id: init-call
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  is: []
  says: a call to initialize from an arbitrary address succeeds at the block
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: contracts/lib/ERC20Permit.sol
  lines:
  - 44
  - 72
  has: function permit(
  says: permit builds the EIP-712 digest, recovers the signer and sets the allowance
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: contracts/lib/ERC20Permit.sol
  line: 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: contracts/lib/ERC20Permit.sol
  line: 69
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-permit
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: contracts/lib/ERC20Permit.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - notes
- id: ecrecover
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery goes through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 108
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA.recover reverts when ecrecover returns no address
  for:
  - what
- id: permit-valid
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xfe6eE1cD0B5bf4f8b84943Efd08B3745D198e2E0'
  - '0x000000000000000000000000000000000000beef'
  - 12345
  - 2000000000
  - 27
  - '0xcaa895982664b824be2e27fc93080a61d7f837d127beadee2015190e5305803e'
  - '0x39f3f6502020df39f19f5fdaf3c5a15cb1d9cfd1e68a286219be6d9634f7bc7a'
  from: '0x000000000000000000000000000000000000dEaD'
  is: []
  says: a valid ECDSA permit signed by a fresh key succeeds at the block
  for:
  - justification
  - what
- id: nonce-owner
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: nonces(address)(uint256)
  args:
  - '0xfe6eE1cD0B5bf4f8b84943Efd08B3745D198e2E0'
  is: 0
  says: the fresh holder's nonce is 0 at the block, matching the signed permit
  for:
  - notes
- id: approve-fn
  selector: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  file: contracts/lib/ERC20.sol
  lines:
  - 149
  - 157
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call from an arbitrary address returns true at the block
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: code
  code: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  is: contract
  bytes: 12323
  says: this address runs 12,323 bytes of contract code, not a delegation
  for:
  - notes
- id: impl-slot
  storage: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: admin-slot
  storage: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: beacon-slot
  storage: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: other-impl-code
  code: '0xdf47ff2e9386eba88f58878e085e680389f2db16'
  is: contract
  bytes: 6523
  says: the other ScallopRootToken implementation runs 6,523 bytes, a different code
  for:
  - notes
- id: other-impl-slot
  storage: '0x3f6d1649a1366b0e82173d33e365953f9f1cc84c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000df47ff2e9386eba88f58878e085e680389f2db16'
  says: the other ScallopRootToken proxy points at that implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9c318b25, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ScallopRootToken is uninitialized at the block (initialized false, totalSupply 0, empty symbol,
    owner zero) but not locked: anyone can call initialize and it succeeds from an arbitrary address. Its permit
    recovers the signer with ECDSA and requires the holder named (ERC20Permit.sol lines 68-69), with no ERC-1271
    selector in the bytecode; a holder whose account takes real code loses permit while direct approve acts for
    msg.sender. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The fix is a notice: use
    approve directly once the account takes real code. Corrections to the author''s draft: none; the refuter agreed
    without objection. The card is the dormant Scallop token, not the different ScallopRootToken implementation
    filed earlier.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and source settle it: initialized false, supply 0, owner zero, permit recovers ECDSA with no ERC-1271 path, approve acts directly, initialize callable by anyone."
  claims: "47577936aca05e21bc04c20ef3d699a885b6ad5072ddf15136e0baf0a0ba3425"
related: []
---

## What happens

This Scallop token is not initialized: supply is zero, symbol is empty, and owner is zero. A holder sets an allowance with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Anyone can call initialize to set it up.

## Evidence

- [permit](https://etherscan.io/address/0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f#code) recovers the signer with ECDSA and requires it to equal the holder; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f#code) sets the caller's own allowance directly, with no signature.
- [initialize](https://etherscan.io/address/0x9c318b25c6b8e5127f30ad851d714d29d7a74a2f#code) is public and unused; the token has zero supply, an empty symbol and the zero address as owner.

## Reviewer notes

### Mechanism

ScallopRootToken (line 12) is an ERC20 with ERC20Permit, Pausable and Ownable. initialize(address owner) (lines 15-25) is external payable, guarded only by require(!initialized) (line 16); it sets owner (line 20), the EIP-712 domain (line 21), mints 100,000,000 SCLP to owner (line 23) and sets initialized (line 24). At the block initialized() is false, totalSupply() is 0, symbol() is empty, owner() is zero, name() returns hardcoded "Scallop" (line 38): the token is dormant, not closed, and initialize succeeds from any caller. permit (ERC20Permit.sol lines 44-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 68; ecrecover builtin at ECDSA.sol line 107, reverting when signer is address(0) at line 108) and requires signer == owner (line 69) before _approve (line 71); there is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (ERC20.sol lines 149-157) calls _approve(_msgSender(), spender, amount) (line 155) with no signature. A fresh-key permit succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code; permit has no code check (ERC20Permit.sol lines 44-72).
- Ruled out: another signed function: permit's is the only signature recovery in the verified source; no delegateBySig, meta-transaction or stored signature.
- Ruled out: a fixed gas amount: the ecrecover builtin (ECDSA.sol line 107) forwards all remaining gas; the dossier holds no replay here.
- Ruled out: a signature rechecked later: permit increments the nonce and sets the allowance in the same call (ERC20Permit.sol lines 61, 71); nothing stores it.
- Ruled out: an unused implementation behind proxies or clones: EIP-1967 implementation, admin and beacon slots are zero, no upgrade function exists, and the study's table lists no proxy, clone or delegated account running this code (copies 1). It is uninitialized, not closed: initialized() is false and initialize succeeds from any caller.
- Ruled out: a direct path: approve (ERC20.sol lines 149-157) sets the caller's own allowance with no signature and succeeds from any caller.
- Ruled out: a closed path: initialize is public and unused and mints 100,000,000 SCLP to the owner it names, so the token can still be set up and gain holders.
- Ruled out: holdings: 0 ETH and 0 priced tokens read, balanceOf(this) 0; no unpriced-token list was available, so the card claims no holdings.
- Ruled out: other deployments: proxy 0x3f6d1649a1366b0e82173d33e365953f9f1cc84c runs a different ScallopRootToken (implementation 0xdf47ff2e9386eba88f58878e085e680389f2db16, 6,523 bytes) with its own card, not this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
