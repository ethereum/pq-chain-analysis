---
id: contract-fcc527b7-7702-own-key-only
format: 2
title: SolverAccount account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xfcc527b7734176c6cb408861cbe2488d295ae008"
  name: SolverAccount
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x66c4459fa61e5ca647152eeb6da56150ee975512#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xfcc527b7734176c6cb408861cbe2488d295ae008'
  is: delegation
  target: '0x66c4459fa61e5ca647152eeb6da56150ee975512'
  says: the account's code is an EIP-7702 delegation to SolverAccount
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xfcc527b7734176c6cb408861cbe2488d295ae008'
  is: 5198
  says: 'the account''s transaction nonce is 5198: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfcc527b7734176c6cb408861cbe2488d295ae008'
  is: '961331232878160'
  says: the account holds 0.000961 ETH
  for:
  - evidence-3
- id: name
  source: '0x66c4459fa61e5ca647152eeb6da56150ee975512'
  file: src/utils/SolverAccount.sol
  line: 34
  has: contract SolverAccount is Account, ERC7821, IERC1271 {
  says: the verified logic is SolverAccount
  for:
  - name
  - what
- id: own
  source: '0x66c4459fa61e5ca647152eeb6da56150ee975512'
  file: src/utils/SolverAccount.sol
  line: 129
  has: return ECDSA.recover(hash, signature) == address(this);
  says: every signature check accepts only a signature recovering the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: intent
  source: '0x66c4459fa61e5ca647152eeb6da56150ee975512'
  file: src/utils/SolverAccount.sol
  line: 110
  has: if (!_rawSignatureValidation(ethSignedMessageHash, solverSignature)) return ERC4337Utils.SIG_VALIDATION_FAILED;
  says: the intent path with a session key still requires the account's own signature
  for:
  - evidence-2
  - what
- id: erc1271
  source: '0x66c4459fa61e5ca647152eeb6da56150ee975512'
  file: src/utils/SolverAccount.sol
  line: 141
  has: 'return _rawSignatureValidation(hash, signature) ? bytes4(0x1626ba7e) : bytes4(0xffffffff);'
  says: the ERC-1271 path uses the same own-key check
  for:
  - evidence-2
  - what
- id: exec
  source: '0x66c4459fa61e5ca647152eeb6da56150ee975512'
  file: src/utils/SolverAccount.sol
  line: 158
  has: return caller == address(entryPoint()) || super._erc7821AuthorizedExecutor(caller, mode, executionData);
  says: execute runs only for the EntryPoint or the base rule
  for:
  - what
- id: exec-self
  source: '0x66c4459fa61e5ca647152eeb6da56150ee975512'
  file: node_modules/@openzeppelin/contracts/account/extensions/draft-ERC7821.sol
  line: 68
  has: return caller == address(this);
  says: the base rule lets only the account itself execute
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfcc527b7734176c6cb408861cbe2488d295ae008'
  is: '100000000000'
  says: the account holds WETH at the block
  for:
  - evidence-3
  - what
  - whose
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own-key-only lock holds: _rawSignatureValidation (SolverAccount.sol:129) feeds userOp, intent (l.110) and ERC-1271 (l.141); execute only EntryPoint or self (l.158, ERC7821 l.68)"
  claims: "e07ec9e501b1400e8dcdd517e3823a4e6598b0ed3660691167df2714e18e5ad5"
related: []
---

## What happens

This account runs SolverAccount through an EIP-7702 delegation, which keeps working. Its user operations, intents and ERC-1271 checks accept only a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x66c4459fa61e5ca647152eeb6da56150ee975512#code) accepts a signature only when it recovers the account itself.
- Its [intent and ERC-1271 paths](https://etherscan.io/address/0x66c4459fa61e5ca647152eeb6da56150ee975512#code) use the same check; a session key from the gateway does not replace the account's signature.
- The [account](https://etherscan.io/address/0xfcc527b7734176c6cb408861cbe2488d295ae008) delegates to this logic, has nonce 5198 and holds 0.000961 ETH and one priced token.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to SolverAccount 0x66c4459fa61e5ca647152eeb6da56150ee975512 (verified; OpenZeppelin Account with ERC-7821). _rawSignatureValidation (lines 128-130) returns ECDSA.recover(hash, signature) == address(this). validateUserOp (lines 78-116, only from the EntryPoint) uses it for a 65-byte signature through the base Account, and for the 162-byte intent format it asks the immutable IntentGatewayV2 0x2d61624a17f361020679faa16fbb566c344aaf4b for a session key but still requires the solver signature to pass the same check (line 110). isValidSignature (line 141) uses it too. execute runs only for the EntryPoint v0.8 or the account itself (line 158; ERC-7821 line 68). No owner, stored key or module. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x66c4459fa61e5ca647152eeb6da56150ee975512)
- the delegate 0x66c4459fa61e5ca647152eeb6da56150ee975512 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xfcc527b7734176c6cb408861cbe2488d295ae008: not verified
- Sourcify/Blockscout/Routescan for 0x66c4459fa61e5ca647152eeb6da56150ee975512: verified, name SolverAccount
- value at block 26,650,000: 0.00 ETH + 1 priced token = $1
- Read: the verified source of the delegate (SolverAccount and the OpenZeppelin Account, ERC-7821 and ERC4337Utils files it imports).
- Ruled out: the gateway's session key as another signer: it enters only the hashed message; the signature over it must recover the account (line 110).
- Ruled out: the EntryPoint as another signer: it calls execute only after validateUserOp, which runs the own-key check.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the value is a header fact that tools/verify.py re-reads at the block; balance checks now name the priced tokens it holds.
