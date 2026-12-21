---
id: allowancemodule-239972c4-signed-shortcut-lost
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
  address: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  name: AllowanceModule
  code: verified
  code_url: https://etherscan.io/address/0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1#code
  copies: 3
  family: 8292c439592d8169ac2e36696744b966
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell delegates whose accounts will take real code to call executeAllowanceTransfer themselves; relayed signed
  transfers stop for them.
evidence_level: source
checks:
- id: recover
  source: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  file: lib/safe-modules/modules/allowances/contracts/AllowanceModule.sol
  line: 374
  has: owner = ecrecover(keccak256(transferHashData), v, r, s);
  says: a plain ECDSA signature of the delegate is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover-ethsign
  source: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  file: lib/safe-modules/modules/allowances/contracts/AllowanceModule.sol
  line: 371
  has: owner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(transferHashData))),
    v - 4, r, s);
  says: an eth_sign signature (v above 30) is recovered with ecrecover too
  for:
  - what
- id: direct
  source: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  file: lib/safe-modules/modules/allowances/contracts/AllowanceModule.sol
  line: 356
  has: if (signature.length == 0) return msg.sender;
  says: with an empty signature the caller itself counts as the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: v1
  source: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  file: lib/safe-modules/modules/allowances/contracts/AllowanceModule.sol
  line: 368
  has: owner = msg.sender;
  says: with v 1 the caller itself counts as the signer
  for:
  - what
- id: no-1271
  source: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  file: lib/safe-modules/modules/allowances/contracts/AllowanceModule.sol
  line: 365
  has: revert("Contract signatures are not supported by this module");
  says: 'contract signatures are refused: no ERC-1271 path'
  for:
  - action
  - what
- id: match
  source: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  file: lib/safe-modules/modules/allowances/contracts/AllowanceModule.sol
  line: 342
  has: expectedDelegate == signer && delegates[address(safe)][uint48(signer)].delegate == signer
  says: the signer or caller must be the named delegate, listed for the Safe
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay-eth
  source: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  file: lib/safe-modules/modules/allowances/contracts/AllowanceModule.sol
  line: 387
  has: require(safe.execTransactionFromModule(to, amount, "", Enum.Operation.Call), "Could not execute ether transfer");
  says: the module pays ether out of the Safe
  for:
  - whose
- id: pay-token
  source: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  file: lib/safe-modules/modules/allowances/contracts/AllowanceModule.sol
  line: 390
  has: safe.execTransactionFromModuleReturnData(token, 0, data, Enum.Operation.Call);
  says: the module pays tokens out of the Safe
  for:
  - what
  - whose
- id: tx-last
  tx: '0x05e0c77c79d8f0ae9f10d67b1b9aacc9ade558700d7826871157621c8eb5eb09'
  to: '0xdbcca05b2fdb1156b1cb6a839d8f6f69ce4ac751'
  ok: true
  says: the transaction that carried the latest allowance transfer succeeded
  for:
  - evidence-2
- id: log-last
  logs: '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  topic: '0xa11cca2c2027e28ab0046aab4d4040f59d8b06e819ccd974c1e53e86aa814c19'
  topics:
  - '0x0000000000000000000000002ca149642ae8a59caa5b492015d65f900e4ff29d'
  from: 26340166
  to: 26340166
  count: 1
  has: a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  says: this module emitted ExecuteAllowanceTransfer for Safe 0x2ca1...f29d in USDC at block 26,340,166
  for:
  - evidence-2
- id: enabled
  call: '0x2ca149642ae8a59caa5b492015d65f900e4ff29d'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1'
  is: true
  says: the Safe that paid has this module enabled at the block
  for:
  - evidence-2
- id: delegate-code
  code: '0xe747ee9237b390f944a333620b0b8314cd006feb'
  is: contract
  at: 26340166
  says: the delegate of that transfer has real code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-239972c4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Safe AllowanceModule at this address: a Safe''s delegate spends its allowance by an ECDSA signature
    anyone relays (line 377), or calls executeAllowanceTransfer itself with an empty signature (line 356); no ERC-1271
    path. A delegate whose account takes real code loses only the relayed path: PQ-19, INFORMATIONAL. In use: a
    USDC allowance transfer at block 26,340,166 from a Safe that still has it enabled. The family''s replay went
    to another address and is not cited. Refuter agreed on every part. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed transfers recover with ecrecover and must match the delegate; an empty signature or v=1 makes the caller the signer (direct twin); contract signatures refused; a transfer at 26,340,166 shows use"
  claims: "e73d966684d812762e6b335b295ee93ba18b81661d99eaf4cfcd9a16cbeb33f8"
related: []
---

## What happens

AllowanceModule lets a Safe's delegate spend its allowance from the Safe by an ECDSA signature anyone can send, or by calling executeAllowanceTransfer itself. A delegate whose account takes real code loses the signed path but can still call it directly; an EIP-7702 delegation keeps the signed path.

## Evidence

- [executeAllowanceTransfer](https://etherscan.io/address/0x239972c428ec5ce669f2afcf5a8978a82d5b5ab1#code) recovers a 65-byte ECDSA signature or takes the caller when it is empty; either must be the delegate.
- [An allowance transfer](https://etherscan.io/tx/0x05e0c77c79d8f0ae9f10d67b1b9aacc9ade558700d7826871157621c8eb5eb09) through this module paid USDC from a Safe at block 26,340,166.

## Reviewer notes

### Mechanism

executeAllowanceTransfer (AllowanceModule.sol, lines 220-276) checks and updates the delegate's allowance for the Safe, then checkSignature (339-345) takes the signer from recoverSignature (354-378) and requires it to equal the delegate named in the call and be listed for the Safe (342); the module then pays from the Safe through execTransactionFromModule (387) or execTransactionFromModuleReturnData (390). recoverSignature returns msg.sender for an empty signature (356) or v 1 (368), refuses v 0 contract signatures (365), recovers v above 30 as eth_sign (371) and other v with plain ecrecover (374). Under EIP-8151 the recovery returns nothing for a delegate whose account has real code, so its signed transfers revert; an EIP-7702 delegation still recovers. The delegate itself, with code or not, can still call executeAllowanceTransfer with an empty signature and spend the same allowance. The module has no owner and no upgrade path; each Safe adds and removes its own delegates and allowances (addDelegate, removeDelegate, setAllowance, keyed to msg.sender). The latest transfer in the dossier's window (block 26,340,166, tx 0x05e0c77c) emitted ExecuteAllowanceTransfer for Safe 0x2ca14964 and delegate 0xe747ee92, which has real code at that block; the Safe has the module enabled at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a delegate with code: v 0 reverts with 'Contract signatures are not supported by this module' (line 365); the direct call is the delegate's route.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the delegate named in the call, and that delegate can do the same act by calling directly, so this is the signed-shortcut notice.
- Ruled out: a failure with nobody migrating: the dossier lists no replay of a transaction to this address; the family's one replay (0xf3780eec) went to another address, 0x691f59471bfd2b7d639dcf74671a2d648ed1e331, and succeeded under EIP-8151 as well.
- Ruled out: an unused address: the dossier counts 6 transactions in the 90 days to the block, and the ExecuteAllowanceTransfer log at block 26,340,166 is checked.
- Ruled out: funds held here: the module holds nothing by design (value 0 at the block); it moves tokens out of the Safes that enabled it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
