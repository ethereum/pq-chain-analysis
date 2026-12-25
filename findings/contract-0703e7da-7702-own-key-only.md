---
id: contract-0703e7da-7702-own-key-only
format: 2
title: Delegated account accepts only its own key; keep the delegation, not real code
status: confirmed
severity: INFORMATIONAL
justification: Only the account's own key counts; real code at the account ends that, a delegation keeps it working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0703e7dae23163adfc6f36269af8431ed46c2f30'
  code: verified
  code_url: https://etherscan.io/address/0x163f36c23aa7d255b60eb3599a2fbbf7a01aef68#code
  copies: 18
  family: '0xa7f30ad180555c2c49b2bfab4a41eba41d0871fc10347de3fa7611eeb632bafe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Keep the EIP-7702 delegation, or move the USDC out, before giving this account real code.
evidence_level: source
checks:
- id: own
  source: '0x163f36c23aa7d255b60eb3599a2fbbf7a01aef68'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/signers/SignerEIP7702.sol
  lines:
  - 22
  - 23
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: a signature counts only when it recovers to the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg
  code: '0x0703e7dae23163adfc6f36269af8431ed46c2f30'
  is: delegation
  target: '0x163f36c23aa7d255b60eb3599a2fbbf7a01aef68'
  says: the account holds an EIP-7702 delegation to the SmartAccount logic
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noval
  storage: '0x0703e7dae23163adfc6f36269af8431ed46c2f30'
  slot: '0x95faa253621ded181156ea343f873b6c2027c21c62ace95d4f25ea3db23bc100'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the installed-validator list (length slot) is empty
  for:
  - justification
  - what
- id: mod
  source: '0x163f36c23aa7d255b60eb3599a2fbbf7a01aef68'
  file: src/SmartAccount.sol
  lines:
  - 153
  - 171
  has: if (isModuleInstalled(MODULE_TYPE_VALIDATOR, module, Calldata.emptyBytes())) {
  says: a non-zero module path is taken only for an installed validator; otherwise the check fails
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0703e7dae23163adfc6f36269af8431ed46c2f30'
  is: '400000'
  says: the account holds 0.4 USDC
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0703e7da-7702, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SmartAccount.isValidSignature (lines 153-171) and BaseAccount._validateUserOp (lines 69-77 of
    BaseAccount) fall to _rawSignatureValidation, implemented by SignerEIP7702 (lines 22-23): recovered == address(this).
    Another path exists only through installed validator modules (SmartAccount lines 161-167, 187-189); the module
    set is empty at the block. execute and installModule are callable only by the entry point or the account itself.
    INFORMATIONAL PQ-20 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account is an EIP-7702 delegation to own-key-only logic (SignerEIP7702 lines 22-23), the validator list is empty, and it holds 0.4 USDC; this fits PQ-20 and INFORMATIONAL, since it breaks only if the holder gives the account real code."
  claims: "7b28e759a587d27c54a906018f265ca638e8de3747096a34efb0c3e9ec630cb4"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (5 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "2420e43ea2d5bb1435035d6ea5d96eae3c005491df03870bc0ebbfcba5fc09b8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 18, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "308df023288f472cbdc3770857b75acffaf33fb02abeee36aeda94df901045b0"
related: []
---

## What happens

This account delegates (EIP-7702) to logic that accepts a signature only from the account's own key. No validator module is installed, so no other signer counts. With real code, its key could no longer authorise anything and its USDC would be stuck.

## Evidence

- [SignerEIP7702](https://etherscan.io/address/0x163f36c23aa7d255b60eb3599a2fbbf7a01aef68#code) accepts a signature only when it recovers to the account's own address.
- [Account code](https://etherscan.io/address/0x0703e7dae23163adfc6f36269af8431ed46c2f30#code) is an EIP-7702 delegation to that logic.

## Reviewer notes

### Mechanism

SmartAccount.isValidSignature (lines 153-171) and BaseAccount._validateUserOp (lines 69-77 of BaseAccount) fall to _rawSignatureValidation, implemented by SignerEIP7702 (lines 22-23): recovered == address(this). Another path exists only through installed validator modules (SmartAccount lines 161-167, 187-189); the module set is empty at the block. execute and installModule are callable only by the entry point or the account itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 accounts delegate to this code.
- Ruled out: an ERC-1271 or second path for signers with code: only installed validator modules, and none is installed (empty set, storage slot 0 of the module-set location).
- Ruled out: a stored signer: the logic has none, it is stateless.
- Ruled out: a fixed gas amount for the recovery: tryRecoverCalldata is OpenZeppelin ECDSA, no gas cap in SmartAccount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 19 -> 18, every account on the delegate at block 26,438,999 (#3670).
