---
id: enatburnwrapped20taxrouter-6f620839-fixed-signer
format: 2
title: "Handed-in eNAT is lost if this router's fixed operator key takes real code"
status: candidate
severity: CRITICAL
justification: "Users who handed in eNAT get the wrapped token only on this fixed key's signature; nothing else pays them."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f6208392bc229344f87b954e53463122ba20303'
  name: eNATBurnWrapped20TaxRouter
  code: verified
  code_url: https://etherscan.io/address/0x6f6208392bc229344f87b954e53463122ba20303#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Sign and settle every open claim before the operator key's account takes real code, and move to a router whose key can be replaced."
evidence_level: source
checks:
- id: recover
  source: '0x6f6208392bc229344f87b954e53463122ba20303'
  file: src/wrappers/eNATBurnWrapped20TaxRouter.sol
  line: 141
  has: address signer = ECDSA.recover(_hashTypedDataV4(_structHash(receipt)), routerSignature);
  says: _claimDeposit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f6208392bc229344f87b954e53463122ba20303'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f6208392bc229344f87b954e53463122ba20303'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6f6208392bc229344f87b954e53463122ba20303'
  file: src/wrappers/eNATBurnWrapped20TaxRouter.sol
  line: 142
  has: if (signer != PROTOCOL_OPERATOR) revert BadOperatorSig();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x6f6208392bc229344f87b954e53463122ba20303'
  file: src/wrappers/eNATBurnWrapped20TaxRouter.sol
  line: 74
  has: PROTOCOL_OPERATOR = operator_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6f6208392bc229344f87b954e53463122ba20303'
  fn: PROTOCOL_OPERATOR()(address)
  is: '0x342bf88482af5e58c8e2868cd8366d4e571c0a21'
  says: A signer fixed at deployment is 0x342bf88482af5e58c8e2868cd8366d4e571c0a21 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x342bf88482af5e58c8e2868cd8366d4e571c0a21'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "deposit"
  tx: "0xd6b3dbfd48b78fe98d9631562dbfe166e8d21b6ed02897212ab2890a9f40e2e8"
  to: "0x342bf88482af5e58c8e2868cd8366d4e571c0a21"
  ok: true
  says: "a claimer's deposit went to the operator's own account, not to this contract"
  for:
  - notes
  - what
- id: receipt-tx
  source: "0x6f6208392bc229344f87b954e53463122ba20303"
  file: "src/wrappers/eNATBurnWrapped20TaxRouter.sol"
  line: 148
  has: "_depositOldBurn(receipt.grossAmount, receipt.transferTxHash, burnDepositReceipt);"
  says: "a claim pays for an eNAT transfer already made, named by its hash"
  for:
  - what
  - justification
- id: claimer
  source: "0x6f6208392bc229344f87b954e53463122ba20303"
  file: "src/wrappers/eNATBurnWrapped20TaxRouter.sol"
  line: 131
  has: "if (receipt.recipient != msg.sender) {"
  says: "the user who made the transfer claims for itself"
  for:
  - what
  - justification
  - notes
- id: claim-once
  source: "0x6f6208392bc229344f87b954e53463122ba20303"
  file: "src/wrappers/eNATBurnWrapped20TaxRouter.sol"
  line: 139
  has: "if (_claimedKeys[replayKey]) revert ReceiptReplayed();"
  says: "each deposit can be claimed once"
  for:
  - notes
- id: pays-user
  source: "0x6f6208392bc229344f87b954e53463122ba20303"
  file: "src/wrappers/eNATBurnWrapped20TaxRouter.sol"
  line: 166
  has: "IERC20(BURN_TOKEN).safeTransfer(receipt.recipient, userAmount);"
  says: "only a claim sends the user the wrapped tokens"
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Users send eNAT to an operator, then claim wrapped tokens here with a receipt signed by the operator's key, fixed at deployment. If that key's account takes real code, every claim is refused and users can't make it vouch. They get the eNAT back only if the operator chooses to return it.

## Evidence

- [_claimDeposit](https://etherscan.io/address/0x6f6208392bc229344f87b954e53463122ba20303#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6f6208392bc229344f87b954e53463122ba20303#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x342b…0a21](https://etherscan.io/address/0x342bf88482af5e58c8e2868cd8366d4e571c0a21), an account without code.

## Reviewer notes

### Mechanism

_claimDeposit (src/wrappers/eNATBurnWrapped20TaxRouter.sol, line 126) recovers a signer on line 141 and tests it on line 142 against a signer fixed at deployment (PROTOCOL_OPERATOR() returns 0x342bf88482af5e58c8e2868cd8366d4e571c0a21). Neither isValidSignature selector is in the code, so that account is never asked. PROTOCOL_OPERATOR is written on line 74 of src/wrappers/eNATBurnWrapped20TaxRouter.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: users lose what they handed in and can't make the operator vouch; nothing replaces the key: unfixed third-party (patterns.md PQ-17). Rated CRITICAL, as the census asked for the sister eNAT claim contract-c3dcdfb7 (#6037): the eNAT is with the operator before the claim, returning it is the operator's own choice, and no owner, admin or upgrade exists here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: _claimDeposit (lines 126-152) has no end date, cap, pause or owner switch, and neither has the deposit it calls in the token 0x56d06158 (eNATBurnWrapped20.sol, _deposit). It wants a receipt with an open deadline and a deposit not claimed yet. The last claim was on 2026-04-30 (block 24,989,807); 0 transactions called the address in the 90 days before the block. Not read: which deposits are unclaimed.
- The claimer sends the claim itself (line 131), so nobody can bring it for another user.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: the user's eNAT is handed in before the signed claim (census on #6037).
- 2026-12-28: #6034: whether claims can still run was read after a reader's objection (batch 5), and a check that said anyone can send the claim was removed: only the receipt's recipient can.
