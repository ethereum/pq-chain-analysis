---
id: contract-5cf33bab-signer-key
format: 2
title: Market maker quote validator trusts one ECDSA key a quantum attacker could forge
status: confirmed
severity: LOW
justification: The admin multisig can switch the forged path off by setting the signer to zero.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  code: decompiled
  code_url: code/0xc34341be7e9175274dfb230884ebc0d9a1e284b934ed91dfe67ec6029bd67f7d.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x143395428158a57d17bcd8899770460656de98e4'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Have the admin multisig call setSigner(0x0) once quotes stop, and verify new quotes with a post-quantum
  scheme.
evidence_level: bytecode
checks:
- id: sel-isvalid
  bytecode: '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  has: 631626ba7e
  says: isValidSignature(bytes32,bytes) is in the dispatcher
  for:
  - evidence-1
  - what
- id: signer
  call: '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  data: '0x582abd12'
  is: '0x0000000000000000000000006a32cc044dd6359c27bb66e7b02dce6dd0fda247'
  says: the stored signer is 0x6a32cc044dd6359c27bb66e7b02dce6dd0fda247
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x6a32cc044dd6359c27bb66e7b02dce6dd0fda247'
  is: empty
  says: the signer is a plain ECDSA account
  for:
  - what
- id: bad-sig
  bytecode: '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  has: 494e56414c49445f4d4d505f5349474e4154555245
  says: a recovered address other than the signer reverts with INVALID_MMP_SIGNATURE
  for:
  - evidence-1
  - what
- id: signer-zero
  bytecode: '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  has: 5349474e45523d3d61646472657373283029
  says: a zero signer reverts with SIGNER==address(0)
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  data: '0xf851a440'
  is: '0x000000000000000000000000143395428158a57d17bcd8899770460656de98e4'
  says: the admin is 0x143395428158a57d17bcd8899770460656de98e4
  for:
  - action
  - justification
- id: admin-multisig
  call: '0x143395428158a57d17bcd8899770460656de98e4'
  fn: VERSION()(string)
  is: MultiSign v1.0
  says: the admin is a multisig contract
  for:
  - justification
- id: setsigner-admin
  call: '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  from: '0x143395428158a57d17bcd8899770460656de98e4'
  is: 0x
  says: the admin can set the signer to zero
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000000'
  for:
  - action
  - evidence-2
  - justification
- id: setsigner-other
  call: '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: onlyAdmin
  says: nobody else can set the signer
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-2
  - justification
- id: maker-validator
  storage: '0x632da2cb89e08449c75e7a4e022189e3d6af8a2b'
  slot: '0xe'
  is: '0x0000000000000000000000005cf33bab94f5daeabf04a7636856c951ed78ac07'
  says: the maker contract stores this validator
  for:
  - evidence-1
  - evidence-3
  - what
  - whose
- id: maker-admin
  call: '0x632da2cb89e08449c75e7a4e022189e3d6af8a2b'
  fn: admin()(address)
  is: '0x143395428158a57d17bcd8899770460656de98e4'
  says: the maker's admin is the same multisig as the validator's
  for:
  - evidence-3
  - whose
- id: maker-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x632da2cb89e08449c75e7a4e022189e3d6af8a2b'
  is: '3810247404584'
  says: the maker holds about 0.0000038 WETH
  for:
  - what
  - whose
- id: maker-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x632da2cb89e08449c75e7a4e022189e3d6af8a2b'
  is: '68'
  says: the maker holds 0.000068 USDC
  for:
  - what
  - whose
- id: maker-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x632da2cb89e08449c75e7a4e022189e3d6af8a2b'
  is: '22'
  says: the maker holds 0.000022 USDT
  for:
  - what
  - whose
- id: maker-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x632da2cb89e08449c75e7a4e022189e3d6af8a2b'
  is: '12523545'
  says: the maker holds about 1.3e-11 ETH
  for:
  - what
  - whose
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5cf33bab94f5daeabf04a7636856c951ed78ac07'
  is: '0'
  says: the validator holds no ETH
  for:
  - whose
- id: quote-tx
  tx: '0xbe272b50e67f28882e426c677a071903141718803a236116346387ac5be7045a'
  to: '0x3ef51736315f52d568d6d2cf289419b9cfffe782'
  ok: true
  says: a quote validated here settled, paying USDC from the maker
  for:
  - evidence-3
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: r-5cf33bab-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): a quote validator with one ECDSA signer, used by maker 0x632da2cb (its
    slot 14 points here; same admin multisig), whose inventory is dust at the block; the admin multisig can call
    setSigner(0), after which every quote reverts: one known operator closes the path by a setting, LOW. Kept although
    the validator itself holds nothing: its subject is the maker''s money. Re-rated MEDIUM to LOW. The first refuter''s
    objection (name the maker) was applied; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the admin multisig can set the signer to zero, which refuses every quote; nobody else can; the maker that trusts this validator holds only dust and has the same admin."
  claims: "30db6d6eabbaab47e1d046c4f65d40ac0872c7e3e3c83b07e71e97ebfd3b4d8e"
related: []
---

## What happens

This validator approves quotes for maker contract 0x632d…8a2b when ECDSA recovers its stored signer key. Whoever recovers that key with a quantum computer could sign quotes at any price against the maker's inventory, which is dust at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x5cf33bab94f5daeabf04a7636856c951ed78ac07#code) recovers the quote's signature and requires the stored SIGNER, 0x6a32…a247.
- [setSigner](https://etherscan.io/address/0x5cf33bab94f5daeabf04a7636856c951ed78ac07#code) is admin-only; a zero signer makes every quote revert.
- [Maker 0x632d…8a2b](https://etherscan.io/address/0x632da2cb89e08449c75e7a4e022189e3d6af8a2b) stores this validator and the same admin multisig, and paid a signed quote in tx [0xbe27…045a](https://etherscan.io/tx/0xbe272b50e67f28882e426c677a071903141718803a236116346387ac5be7045a).

## Reviewer notes

### Mechanism

Unverified bytecode, read from the decompile. isValidSignature (0x1626ba7e) requires the stored signer (slot 4, getter 0x582abd12) to be non-zero ('SIGNER==address(0)'), checks maxGasPrice against tx.gasprice and a fee factor below 10000, then recovers the signature over the quote with ecrecover and requires the result to equal the stored signer ('INVALID_MMP_SIGNATURE') before returning 0xb0671381. setSigner (0x6c19e783) is admin-only and writes the signer; the admin (getter 0xf851a440) is 0x1433…98e4, a contract whose VERSION() is 'MultiSign v1.0'. Operators (0x2143…4fb5, 0xcf60…8e58) can set maxGasPrice and minNonce. The signer key 0x6a32…a247 has signed quotes recovered on chain up to block 24,683,641, so its public key is known. Maker contract 0x632da2cb89e08449c75e7a4e022189e3d6af8a2b stores this validator at slot 14 and the admin 0x1433…98e4 at slot 0; tx 0xbe272b50… shows it paying USDC for WETH on a quote.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other path for a signer with code: the recovered address is only compared with the stored signer.
- Ruled out: funds held here: the validator holds no ETH; the money a forged quote reaches is the inventory of maker 0x632da2cb89e08449c75e7a4e022189e3d6af8a2b (slot 14 names this validator), the market maker's own, dust at the block. The old note's UniversalAsset 0xbad9ada0… could not be resolved to a full address.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
