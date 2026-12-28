---
id: calaverasociety-7ca2c0eb-fixed-signer
format: 2
title: Allowlist vouchers fail once the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, listed buyers can lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  name: CalaveraSociety
  code: verified
  code_url: https://etherscan.io/address/0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe034e081b0c4a9ce9b471c25c171ded941444e78'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the voucher signer's account free of real code; an EIP-7702 delegation still works, and no function
  can change this key.
evidence_level: source
checks:
- id: wl-require
  source: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  file: contracts/Calavera Society.sol
  line: 83
  has: require( _verify( _whitelistHash( msg.sender, _nftIndex ), _signature), "Signature Invalid" );
  says: an allowlist mint reverts unless its voucher verifies
  for:
  - evidence-1
  - what
- id: signer-set
  source: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  file: contracts/Calavera Society.sol
  line: 56
  has: address whitelist_signer = 0x27F0a1103B81d674dfA0BDa0d1A3dDcc32296F16;
  says: the voucher signer key is given its value where it is declared, once at deployment
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  slot: 9
  is: '0x00000000000000000000010127f0a1103b81d674dfa0bda0d1a3ddcc32296f16'
  says: at the block the key slot still holds that deployment value; the two sale flags stored beside it are on
  for:
  - what
- id: whole-source
  source: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  file: contracts/Calavera Society.sol
  lines:
  - 50
  - 180
  has: contract CalaveraSociety is ERC721A, EIP712, Ownable
  says: 'the whole verified source: the signer key is assigned only at its declaration and no function writes it
    again'
  for:
  - action
  - justification
  - what
- id: ecdsa-cmp
  source: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  file: SignatureChecker.sol
  lines:
  - 30
  - 33
  has: recovered == signer
  says: the recovered address is compared with the stored signer key, so only that key's voucher verifies
  for:
  - what
- id: erc1271
  source: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  file: SignatureChecker.sol
  lines:
  - 35
  - 40
  has: signer.staticcall(
  says: when the recovery does not match, the check asks the signer's account and accepts only its final ERC-1271
    answer for that digest
  for:
  - what
- id: ecrecover-line
  source: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  file: ECDSA.sol
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the voucher signature is recovered with the ecrecover precompile
  for:
  - what
- id: signer-eoa
  code: '0x27f0a1103b81d674dfa0bda0d1a3ddcc32296f16'
  is: empty
  says: the voucher signer's account holds no code at the block
  for:
  - justification
- id: sale-on
  call: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  fn: activeContract()(bool)
  is: true
  says: the allowlist sale flag is on at the block
  for:
  - what
- id: public-on
  call: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  fn: publicMint()(bool)
  is: true
  says: the public mint flag is on at the block
  for:
  - what
- id: supply
  call: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  fn: totalSupply()(uint256)
  is: 217
  says: 217 tokens minted at the block
  for:
  - what
- id: cap
  call: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  fn: MAX_SUPPLY()(uint256)
  is: 666
  says: the supply cap is 666 at the block, so the mint can run again
  for:
  - what
- id: path-live
  call: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  fn: whitelistmint(bytes,uint256,uint256)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - 300
  - 1
  reverts_with: Signature Invalid
  says: a call to the allowlist mint at the block passes the sale and spot checks and fails only at the voucher
    check
  for:
  - justification
  - what
- id: owner-call
  call: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  fn: owner()(address)
  is: '0xE034E081B0c4a9Ce9b471C25C171DED941444E78'
  says: the owner at the block is not the voucher signer key
  for:
  - notes
- id: withdraw
  source: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  file: contracts/Calavera Society.sol
  lines:
  - 164
  - 171
  has: payable( owner() )
  says: withdraw sends the whole ETH balance to the owner, so what the contract holds is the owner's to take
  for:
  - whose
- id: mint-fn
  source: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  file: contracts/Calavera Society.sol
  lines:
  - 91
  - 100
  has: function mint(uint256 _quantity) external payable
  says: the public mint takes no signature
  for:
  - what
- id: wl-tx
  tx: '0x1f9f937c0e223bcc08852e02ea1e0e66b99376727373134f759a613c726ba3aa'
  to: '0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c'
  ok: true
  says: an allowlist mint paid 0.0249 ETH and succeeded at block 15,868,799, 31 October 2022
  for:
  - evidence-2
- id: "who-sends"
  tx: "0xf39fd08248b1b6da0ec9f2dda631c80188f199873c2c4fbdedc0da9563da09b6"
  to: "0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c"
  ok: true
  says: "an account other than the key sent an allowlist mint, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ca2c0eb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CalaveraSociety''s allowlist mint verifies vouchers against one signer key assigned only at its
    declaration (verified source: no function writes it; slot 9 still holds the deployment value), and the owner
    is a different address - the row''s old claim that the signer is the owner and can be handed over is wrong.
    The card moves to fixed-signer (PQ-17, INFORMATIONAL): once the key''s account takes real code, vouchers verify
    only if that code answers for them (OZ isValidSignatureNow asks ECDSA first, then the account), and no function
    can replace the key. The path is armed: both flags on, 217 of 666 minted, a probe call fails only at the voucher
    check. Moved from rotate-signer-before-migrating. Card check accepted (verify.json); refuter agreed.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md settles every claim: the verified source assigns the voucher signer only at its declaration, the owner is a different address, and the live call fails only at the voucher check."
  claims: "531631355b218492cd228a4e3cebb54ff82b29fc2de2e9460e70efa85e5da461"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Voucher signer read from slot 9 and codeless; written only at declaration (whole-source check); allowlist mint only, public mint open, sale ETH is the owner's; unfixed third-party holds; 20 checks ok"
  claims: "ee78205b021532e858ffdc751beee45d5f7e105cacc1cdbf8e4cb31d5f593045"
related: []
---

## What happens

Allowlist mints need a voucher from one signer key set at deployment, and no function replaces it. If its account takes real code, a voucher counts only if that code answers for it, and buyers can't make it. A 7702 delegation works; the public mint needs no voucher. 217 of 666 are minted.

## Evidence

- The [verified source](https://etherscan.io/address/0x7ca2c0eb5c19b0b76a0dca7e36dbc90587ce977c#code) gates each allowlist voucher on the key assigned at its declaration.
- An [allowlist mint](https://etherscan.io/tx/0x1f9f937c0e223bcc08852e02ea1e0e66b99376727373134f759a613c726ba3aa) paid 0.0249 ETH with a voucher at block 15,868,799, 31 October 2022.

## Reviewer notes

### Mechanism

whitelistmint requires _verify(_whitelistHash(msg.sender, _nftIndex), _signature) to pass. _verify asks SignatureChecker.isValidSignatureNow with the stored whitelist_signer: it first recovers the voucher with ECDSA and compares the recovered address with that key; if that fails, it staticcalls the key's account and accepts only its final ERC-1271 answer for the same digest. whitelist_signer is a state variable assigned only at its declaration (Calavera Society.sol, line 56); no function of the verified source writes it and the contract has no proxy, so only a new deployment could change it. At block 26,438,999 the key slot still holds the deployment value (slot 9, packed with the two sale flags), the key's account holds no code, both flags are on, and 217 of 666 tokens are minted, so the path is armed though no transaction called the contract in the 90 days before the block. The key signed the allowlist vouchers of the 31 October 2022 mint: every recovery the study's table records for that day (80, blocks 15,868,799-15,869,596) recovered to it, and an accepted mint requires that match. Under EIP-8151, once that account takes real code the recovery yields nothing (an EIP-7702 delegation still recovers), so a voucher verifies only if the account's code answers the final ERC-1271 selector for that project-specific EIP-712 digest (domain 'CLS', version '1.0.0'). Buyers send the mint and bring the voucher. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a re-checked signature (the other rated issue): the voucher is checked and consumed inside the transaction that mints, so no other party relies on it beforehand.
- Ruled out: The ERC-1271 fallback already exists: when the recovery fails, the check staticcalls the signer's account, so code at the signer is asked, not refused outright; the mint still stops unless that code answers for the project's vouchers.
- Ruled out: Not a signed shortcut beside an equal direct path: the public mint is on at the block and mints without any voucher, but the per-spot allowlist allowance exists only through a voucher, and the owner has no function to mint or to re-key.
- Ruled out: Nothing fails with nobody migrating: the recovery is the precompile called with all gas, not a fixed gas amount, and the voucher signer's account holds no code at the block; a probe call to the mint at the block passes the sale and spot checks and fails only at the voucher check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
