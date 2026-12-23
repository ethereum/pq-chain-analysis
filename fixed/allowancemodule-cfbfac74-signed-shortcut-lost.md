---
id: allowancemodule-cfbfac74-signed-shortcut-lost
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
  address: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  name: AllowanceModule
  code: verified
  code_url: https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9998
  basis: held
activity:
  txs_90d: 2179
impact: liveness
action: Tell delegates whose accounts will take real code to call executeAllowanceTransfer themselves; relayed signed
  transfers stop for them.
evidence_level: source
checks:
- id: recover
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 270
  has: owner = ecrecover(keccak256(transferHashData), v, r, s);
  says: a plain ECDSA signature of the delegate is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover-ethsign
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 267
  has: owner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(transferHashData))),
    v - 4, r, s);
  says: an eth_sign signature (v above 30) is recovered with ecrecover too
  for:
  - what
- id: direct
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 252
  has: if (signature.length == 0) return msg.sender;
  says: with an empty signature the caller itself counts as the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: v1
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 264
  has: owner = msg.sender;
  says: with v 1 the caller itself counts as the signer
  for:
  - what
- id: no-1271
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 261
  has: revert("Contract signatures are not supported by this module");
  says: 'contract signatures are refused: no ERC-1271 path'
  for:
  - action
  - what
- id: match
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 244
  has: expectedDelegate == signer && delegates[address(safe)][uint48(signer)].delegate == signer
  says: the signer or caller must be the named delegate, listed for the Safe
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  file: contracts/AlowanceModule.sol
  line: 282
  has: require(safe.execTransactionFromModule(token, 0, data, Enum.Operation.Call), "Could not execute token transfer");
  says: the module pays the tokens out of the Safe
  for:
  - what
- id: tx1
  tx: '0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd'
  to: '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  ok: true
  says: a transfer on a delegate's signature succeeded
  for:
  - evidence-2
- id: r1-today
  replay: '0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd'
  run: today
  ok: true
  says: the signed transfer succeeds replayed as sent
  for:
  - evidence-2
- id: signer-code
  code: '0x73d445bffce4dffd0580677736163bf5ff831eb3'
  is: empty
  says: the delegate that signed it has no code, so its signature recovers today
  for:
  - notes
- id: enabled
  call: '0xdcdaa31a3645cc086c066416ea240d366a1d67d4'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  is: true
  says: the Safe that paid has this module enabled
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cfbfac74-sig, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Safe AllowanceModule: a delegate whose account takes real code loses relayed signed transfers
    (ECDSA only; contract signatures refused, no ERC-1271) but can call executeAllowanceTransfer itself with an
    empty signature (shown by call). LOW -> INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection; the
    tight relayed transfers are this address''s separate gas card.'
related: []
---

## What happens

AllowanceModule lets a Safe's delegate spend its allowance by an ECDSA signature that anyone can send, or by calling executeAllowanceTransfer itself. A delegate whose account takes real code loses the signed path but can still call it directly; an EIP-7702 delegation keeps the signed path.

## Evidence

- [executeAllowanceTransfer](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) recovers a 65-byte ECDSA signature or takes the caller when it is empty; either must be the delegate.
- [A real transfer](https://etherscan.io/tx/0x97afbffd703dda92bf193da501598c0838b8acd36671de5a7541a78c0a5fb2bd) on a delegate's signature succeeded at block 26,348,149.

## Reviewer notes

### Mechanism

executeAllowanceTransfer (AlowanceModule.sol, lines 150-196) checks and updates the delegate's allowance for the Safe, then checkSignature (241-247) gets the signer from recoverSignature (250-274) and requires it to equal the delegate named in the call and be listed for the Safe (244); the module then pays from the Safe through execTransactionFromModule (282). recoverSignature returns msg.sender for an empty signature (252) or v 1 (264), refuses v 0 contract signatures (261), and recovers v above 30 as eth_sign (267) and other v with plain ecrecover (270). Under EIP-8151 the recovery returns nothing for a delegate whose account has real code, so its signed transfers revert; an EIP-7702 delegation still recovers. The delegate itself, code or not, still calls executeAllowanceTransfer with an empty signature and spends the same allowance: the same act by a direct call. Signed transfers are in use: tx 0x97afbffd (block 26,348,149) was sent by 0xbfb9a34f9ff3074989299c831fdf454210b42479 on the eth_sign signature of delegate 0x73d445bffce4dffd0580677736163bf5ff831eb3 (no code) for Safe 0xdcdaa31a3645cc086c066416ea240d366a1d67d4, which has the module enabled. The module has no owner and no upgrade path; Safes add and remove delegates and allowances themselves (addDelegate, removeDelegate, setAllowance, all keyed to msg.sender).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a delegate with code: v 0 reverts with 'Contract signatures are not supported by this module' (line 261), so the module never asks a delegate contract; the direct call is the delegate's route.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the delegate named in the call, and that delegate can do the same act by calling directly, so this is the signed-shortcut notice.
- Ruled out: a failure with nobody migrating: two relayed transfers (0x97afbffd, 0xac663e03) with under 1,000 gas to spare fail under EIP-8151 alone; that is the separate sender-gas-limits card on this address (allowancemodule-cfbfac74-sender-gas-limits), not folded here.
- Ruled out: copies: the filed cards allowancemodule-239972c4 and allowancemodule-7a1cd758 are other AllowanceModule code families at other addresses, filed under this same issue; nothing here conflicts with them.
- Ruled out: an unused address: the dossier counts 2,179 calls in the 90 days to the block and six signed transfers in the two-week trace window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
