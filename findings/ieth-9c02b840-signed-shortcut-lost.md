---
id: ieth-9c02b840-signed-shortcut-lost
format: 2
title: Liqee qETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c02b8409a2cd04dfda7b824235625f9c7dfb0e2'
  name: iETH
  project: liqee
  code: verified
  code_url: https://etherscan.io/address/0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3#code
  proxy_of: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbc7ce803bd8569e6b3cb07869419dfc787464950'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell qETH holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x9c02b8409a2cd04dfda7b824235625f9c7dfb0e2'
  fn: name()(string)
  is: Liqee ETH
  says: 'the token''s name on chain, read through the proxy: the market is Liqee''s qETH'
  for:
  - project
- id: liqee-ref
  ref: https://github.com/Liqee/Contracts/blob/a3f444af7b9eb7c001dfc3e665a1227f5ee68f94/migrations/13_deploy_staking_assets.js
  says: Liqee's own repository names this address its ETH market's token, named Liqee ETH
  for:
  - project
- id: supply
  call: '0x9c02b8409a2cd04dfda7b824235625f9c7dfb0e2'
  fn: totalSupply()(uint256)
  is: '1045909294360657'
  says: '1,045,909,294,360,657 base units (18 decimals) of qETH exist: the token has holders'
  for:
  - whose
- id: cash
  call: '0x9c02b8409a2cd04dfda7b824235625f9c7dfb0e2'
  fn: getCash()(uint256)
  is: '1151604781009712'
  says: the market's cash is 0.00115 ETH at the block
  for:
  - notes
- id: accrual
  call: '0x9c02b8409a2cd04dfda7b824235625f9c7dfb0e2'
  fn: accrualBlockNumber()(uint256)
  is: '19184554'
  says: 'the market''s interest last accrued at block 19,184,554, which is 2024-02-08: it has been idle since'
  for:
  - what
- id: permit-fn
  selector: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation that runs behind the proxy has the EIP-2612 permit
  for:
  - what
- id: approve-fn
  selector: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  fn: approve(address,uint256)
  says: the implementation that runs behind the proxy has a direct approve
  for:
  - what
- id: recover
  source: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  file: contracts/TokenBase/Base.sol
  line: 542
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signature's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  file: contracts/TokenBase/Base.sol
  lines:
  - 543
  - 546
  has: _recoveredAddress != address(0) && _recoveredAddress == _owner
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  file: contracts/library/ERC20.sol
  lines:
  - 102
  - 108
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: mint-source
  source: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  file: contracts/TokenBase/Base.sol
  lines:
  - 163
  - 190
  has: _mint(_recipient, _vars.mintTokens);
  says: 'a deposit moves the caller''s ETH in and mints qETH to the depositor: the market''s cash backs its holders''
    tokens'
  for:
  - whose
- id: no-1271
  selector: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder's account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature either
  for:
  - what
- id: typehash
  bytecode: '0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3'
  has: 576144ed657c8304561e56ca632e17751956250114636e8c01f64a7f2c6d98cf
  says: the implementation code holds this token's Permit type hash (chainId included)
  for:
  - notes
- id: permit-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000009c02b8409a2cd04dfda7b824235625f9c7dfb0e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e4d505accf00000000000000000000000006355f87936eee1bac87bae0b88282741322d120000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000007b0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001ca79459ebb5f9773f24207e36a345f80acf4fa80216f59f5b1433cde4d49e40765f898cf10d40cf68627e7d3d94249597f67566869335aeb2a7688c8901cb47b5000000000000000000000000000000000000000000000000000000000000000000000000000000009c02b8409a2cd04dfda7b824235625f9c7dfb0e2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044dd62ed3e00000000000000000000000006355f87936eee1bac87bae0b88282741322d120000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007b'
  says: 'a fresh key''s permit sets its 123 allowance through the proxy at the block: the signed shortcut still
    runs'
  for:
  - evidence-2
  - what
- id: permit-bad
  call: '0x9c02b8409a2cd04dfda7b824235625f9c7dfb0e2'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'permit: INVALID_SIGNATURE!'
  says: a permit naming an owner the signature does not recover reverts with the code's INVALID_SIGNATURE error
  for:
  - notes
- id: approve-ok
  call: '0x9c02b8409a2cd04dfda7b824235625f9c7dfb0e2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approve through the proxy succeeds with no signature
  for:
  - action
  - what
- id: signer-code
  code: '0x06355f87936eee1bac87bae0b88282741322d120'
  is: empty
  says: 'the fresh key whose permit the test signs has no code: a normal account'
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
- who: r-0x9c02b840, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Liqee qETH market proxy 0x9c02b840 (PQ-19, INFORMATIONAL): a verified iETH deposit receipt (1,045,909,294,360,657
    base units of qETH outstanding, 0.00115 ETH cash) whose permit hashes the EIP-2612 message and recovers with
    ecrecover, requiring the signer to equal the named holder, with no ERC-1271 selector beside it; approve sets
    the caller''s allowance unsigned. Under EIP-8151 a holder whose account takes real code loses permit while approve
    still works. The market is idle (interest last accrued 2024-02-08) but the signed path still runs - the author
    executed a fresh key''s permit through the proxy at the block. Refuter agreed, no corrections. Settled re-rated
    from LOW to INFORMATIONAL: a migration notice - the loss needs the holder''s own move of its account to code,
    and the direct path stays open.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit recovers to the named holder with no ERC-1271 branch, unsigned approve beside it, and a fresh-key permit executed through the proxy."
  claims: "d94db23c7c9416945b8ff31b14fa8917b68957b46690c9d48241eea2190391f2"
related: []
---

## What happens

A qETH holder can approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The market is idle (its interest last accrued on 2024-02-08) but permit still runs and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3#code) recovers each signature with ecrecover and requires it to equal the holder; no ERC-1271 branch stands beside it.
- [approve](https://etherscan.io/address/0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3#code) sets the caller's own allowance without a signature; a fresh key's permit through the proxy still sets one today.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy whose implementation slot names 0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3 (verified source, contract iETH). permit (contracts/TokenBase/Base.sol, lines 512-549) hashes the EIP-2612 message with this token's own Permit type hash (chainId included) and recovers the signer with ecrecover (line 542), reverts unless the recovered address is the holder named in the call (lines 543-546), and sets that holder's allowance (line 548). approve (contracts/library/ERC20.sol, lines 102-109) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the implementation, so a holder whose account takes real code is never asked another way: under EIP-8151 the recovery returns nothing and permit reverts, while an EIP-7702 delegation still recovers. At the block the market holds 0.00115 ETH of cash against 1,045,909,294,360,657 base units of qETH and its interest last accrued at block 19,184,554 (2024-02-08); a fresh key's permit still sets an allowance through the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: a closed or already-broken path: a fresh key's permit sets its 123 allowance through the proxy at the block, so the signed shortcut still runs.
- Ruled out: a break with nobody migrating: permit's ecrecover is an ordinary precompile call with no fixed gas, so the higher price alone does not fail it.
- Ruled out: a second signed path: permit is the only function in the implementation's verified source that recovers a signature.
- Ruled out: an unused address: totalSupply() here is 1,045,909,294,360,657 base units, so holders exist at this address.
- Ruled out: another code family: the LiqETH proxy 0x2c0e75e930fc72ced0725854c5e7a55566333f3f runs different code; this proxy's implementation slot names 0x61d63b034b6b5d4f4c83a153cb9050fd5fabfdf3.
- Ruled out: a controller pause on the token: permit and approve set the allowance without calling the controller, so the market's pause state does not touch the shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
