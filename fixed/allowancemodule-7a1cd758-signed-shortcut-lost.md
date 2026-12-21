---
id: allowancemodule-7a1cd758-signed-shortcut-lost
format: 2
title: AllowanceModule delegates whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a delegate's account takes real code; that delegate can still call executeAllowanceTransfer
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  name: AllowanceModule
  code: verified
  code_url: https://etherscan.io/address/0x7a1cd758ab9edee629e8b500316f82c9737d0614#code
  copies: 2
  family: b90d565f7330885e7dc13eeed541b837
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell delegates whose accounts will take real code to call executeAllowanceTransfer themselves; relayed signed
  transfers stop for them.
evidence_level: source
checks:
- id: recover
  source: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  file: AllowanceModule.sol
  line: 271
  has: owner = ecrecover(keccak256(transferHashData), v, r, s);
  says: a plain ECDSA signature of the delegate is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover-ethsign
  source: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  file: AllowanceModule.sol
  line: 268
  has: v - 4, r, s);
  says: an eth_sign signature (v above 30) is recovered with ecrecover too
  for:
  - what
- id: direct
  source: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  file: AllowanceModule.sol
  line: 253
  has: if (signature.length == 0) return msg.sender;
  says: with an empty signature the caller itself counts as the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: v1
  source: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  file: AllowanceModule.sol
  lines:
  - 263
  - 265
  has: owner = msg.sender;
  says: with v 1 the caller itself counts as the signer
  for:
  - what
- id: no-1271
  source: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  file: AllowanceModule.sol
  line: 262
  has: revert("Contract signatures are not supported by this module");
  says: 'contract signatures are refused: no ERC-1271 path'
  for:
  - action
  - what
- id: match
  source: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  file: AllowanceModule.sol
  line: 245
  has: expectedDelegate == signer && delegates[address(safe)][uint48(signer)].delegate == signer
  says: the signer or caller must be the named delegate, listed for the Safe
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  file: AllowanceModule.sol
  line: 283
  has: require(safe.execTransactionFromModule(token, 0, data, Enum.Operation.Call), "Could not execute token transfer");
  says: the module pays the tokens out of the Safe
  for:
  - what
- id: add-delegate
  source: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  file: AllowanceModule.sol
  lines:
  - 304
  - 307
  has: address currentDelegate = delegates[msg.sender][index].delegate;
  says: addDelegate is open to any caller and lists the delegate for the calling Safe
  for:
  - what
- id: added
  logs: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  topic: '0x2fd5b26f00131bd8ca0fc556207292b85a6bec241341df82724333227458e630'
  topics:
  - '0x0000000000000000000000001e10fa7a1b2b6e36539ec431813b3ae0d658cb20'
  from: 26190000
  to: 26191999
  count: 1
  has: 768a924b9d756a7230e9a3377b54e61aba41aea5
  says: Safe 0x1e10fa7a added delegate 0x768a924b to this module
  for:
  - what
- id: removed
  logs: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  topic: '0xdccc2d936ded24d2153d2760581a7f0dcb23ec71190c9726b3584cdd700214d4'
  topics:
  - '0x0000000000000000000000001e10fa7a1b2b6e36539ec431813b3ae0d658cb20'
  from: 26196000
  to: 26197999
  count: 1
  has: 768a924b9d756a7230e9a3377b54e61aba41aea5
  says: the same Safe removed that delegate
  for:
  - evidence-2
  - what
- id: removed-tx
  tx: '0xca0007d66ff21f90d1240b5e904aab0768f76293b18a44c1855dfb32436da56a'
  to: '0x1e10fa7a1b2b6e36539ec431813b3ae0d658cb20'
  ok: true
  says: the Safe's transaction that removed the delegate succeeded at block 26,197,963
  for:
  - evidence-2
- id: disabled
  logs: '0x1e10fa7a1b2b6e36539ec431813b3ae0d658cb20'
  topic: '0xaab4fa2b463f581b2b32cb3b7e3b704b9ce37cc209b5fb4d77e593ace4054276'
  topics:
  - '0x0000000000000000000000007a1cd758ab9edee629e8b500316f82c9737d0614'
  from: 26197964
  to: 26197964
  count: 1
  says: the Safe emitted DisabledModule for this module at block 26,197,964
  for:
  - evidence-2
  - what
- id: not-enabled
  call: '0x1e10fa7a1b2b6e36539ec431813b3ae0d658cb20'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  is: false
  says: the module is not enabled on that Safe at the block
  for:
  - evidence-2
  - what
- id: was-enabled
  call: '0x1e10fa7a1b2b6e36539ec431813b3ae0d658cb20'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  is: true
  at: 26197000
  says: the module was enabled on that Safe before it was disabled
  for:
  - notes
- id: no-delegates
  call: '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  fn: delegatesStart(address)(uint48)
  args:
  - '0x1e10fa7a1b2b6e36539ec431813b3ae0d658cb20'
  is: 0
  says: the Safe lists no delegate in this module at the block
  for:
  - what
- id: enable
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/ModuleManager.sol
  line: 47
  has: function enableModule(address module) public authorized {
  says: a Safe 1.4.1 enables a module by its own owners' transaction
  for:
  - what
- id: module-gate
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/ModuleManager.sol
  line: 88
  has: modules[msg.sender] != address(0), "GS104");
  says: a Safe runs a module's transfer only while the module is enabled
  for:
  - what
- id: singleton
  storage: '0x1e10fa7a1b2b6e36539ec431813b3ae0d658cb20'
  slot: '0x0'
  is: '0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a'
  says: that Safe runs the Safe 1.4.1 singleton whose source is cited
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  is: 0
  says: the module holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a1cd758ab9edee629e8b500316f82c9737d0614'
  is: 0
  says: the module holds no USDC, the token its allowance named
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a1cd758, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Safe AllowanceModule: a delegate''s relayed transfer needs a 65-byte ECDSA signature, contract signatures
    revert, no ERC-1271; the delegate keeps the direct call with an empty signature. INFORMATIONAL PQ-19; dormant
    (its one Safe disabled the module at block 26,197,964; any Safe can enable it again). Refuter read every log
    of the module in 2,000-block windows and agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed path recovers ECDSA (AllowanceModule.sol:268,271) beside a caller path (253) for the same delegate check (245); dormant: Safe disabled module, lists no delegate, any Safe can re-enable"
  claims: "c0e185b96e12f43f887e15e589eab7469825bcf60a420456abb540347b2bec74"
related: []
---

## What happens

A Safe's delegate spends its allowance by a relayed ECDSA signature or by calling the module; contract signatures are refused. A delegate whose account takes real code keeps only the direct call; EIP-7702 delegations still sign. Dormant: the Safe that used it disabled it; any Safe can enable it.

## Evidence

- [executeAllowanceTransfer](https://etherscan.io/address/0x7a1cd758ab9edee629e8b500316f82c9737d0614#code) recovers a 65-byte ECDSA signature or takes the caller when it is empty; either must be the delegate.
- [The Safe that used it](https://etherscan.io/tx/0xca0007d66ff21f90d1240b5e904aab0768f76293b18a44c1855dfb32436da56a) removed its delegate at block 26,197,963 and disabled the module a block later.

## Reviewer notes

### Mechanism

executeAllowanceTransfer (AllowanceModule.sol, lines 152-201) checks and updates the delegate's allowance for the Safe, then checkSignature (242-248) takes the signer from recoverSignature (251-275) and requires it to equal the named delegate and be listed for the Safe (245); the module then pays from the Safe through execTransactionFromModule (280, 283). recoverSignature returns msg.sender for an empty signature (253) or v 1 (265), refuses v 0 contract signatures (262), recovers v above 30 as eth_sign (268) and other v with plain ecrecover (271). Under EIP-8151 the recovery returns nothing for a delegate whose account has real code, so its relayed signed transfers revert; an EIP-7702 delegation still recovers. The delegate itself still calls with an empty signature and spends the same allowance. State at block 26,438,999: Safe 0x1e10fa7a1b2b6e36539ec431813b3ae0d658cb20 (Safe 1.4.1) added delegate 0x768a924b9d756a7230e9a3377b54e61aba41aea5 (block 26,191,720) with a 100 USDC daily allowance (26,191,721), deleted the allowance and removed the delegate (26,197,963), and disabled the module (26,197,964). It lists no delegate now and the module is not enabled there. Any Safe can enable the module (enableModule, by its own owners) and add delegates (addDelegate keyed to msg.sender): that reopens the signed path. The module has no owner and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a delegate with code: v 0 reverts with 'Contract signatures are not supported by this module' (line 262); only a 65-byte ECDSA signature or the caller itself can pass, which keeps the notice.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; the scan found no gas constant at the recovery.
- Ruled out: a closed path: the guards are per Safe (an enabled module and a listed delegate with an allowance); any Safe's owners can set them again, so the path is dormant, not closed.
- Ruled out: holdings: the module moves tokens from the Safe straight to the recipient; it holds 0 ETH and 0 USDC (the only token its logs name) at the block. Etherscan lists no token transfers to it; that is a lead only, so the card says nothing of holdings.
- Ruled out: copies: the dossier names no copy address; the other AllowanceModule cards (0xcfbfac74, 0x239972c4) are other code families at other addresses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
