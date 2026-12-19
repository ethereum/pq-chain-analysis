---
id: contract-b2e4ad13-signed-shortcut-lost
format: 2
title: EMAEUR holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4#code
  copies: 2
  family: c3659aa20d64f181aae2692b5e92ca0c
  upgradeable: 'no'
  admin: '0x39f9306e9bb9dce805a9585484122bf1abfe88f4'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 96
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - justification
  - what
- id: approve-fn
  selector: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  has: 80840390855afa158015
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  has: 896001600160a01b0316816001600160a01b031614610b22576040516325c0072360e11b8152
  says: permit compares the recovered address with the holder and otherwise reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-rejects
  call: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  data: '0xd505accf00000000000000000000000039f9306e9bb9dce805a9585484122bf1abfe88f400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000cb100d990081fb9358493fce79ece752aea0515a00000000000000000000000039f9306e9bb9dce805a9585484122bf1abfe88f4'
  says: a permit whose signature recovers another address reverts with ERC2612InvalidSigner(recovered, holder)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x39f9306e9bb9dce805a9585484122bf1abfe88f4'
  is: true
  says: a holder's plain approve call, with no signature, succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  fn: symbol()(string)
  is: EMAEUR
  says: the token's symbol is EMAEUR
  for:
  - what
- id: supply
  call: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
  - whose
- id: owner
  call: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  fn: owner()(address)
  is: '0x39f9306e9bb9dce805a9585484122bf1abfe88f4'
  says: the token's owner
  for:
  - whose
- id: owner-bal
  call: '0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39f9306e9bb9dce805a9585484122bf1abfe88f4'
  is: 999992625434973092894834769
  says: the owner holds nearly all of the supply; other holders hold the rest
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b2e4ad13, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EMAEUR (unverified): permit''s only check is one all-gas ecrecover against the holder, no ERC-1271;
    direct approve stays open; owner (no code) holds about 99.999% of the capped supply, so mixed. PQ-19, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode evidence. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover must equal the holder (match bytecode, ERC2612InvalidSigner revert at block), no 1271 selectors, and a plain approve from the holder returns true"
  claims: "b977c4b079b342653e8b5a1c93b30039329da796620c99bdd063d1ae52e7eea7"
related: []
---

## What happens

The EMAEUR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4#code) recovers the signer with ecrecover and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb2e4ad13d0b9300fdfaa870a54d769cc64185cb4#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from the bytecode. permit (selector 0xd505accf, body at 0x9ff) reverts with ERC2612ExpiredSignature after the deadline, hashes the standard Permit typehash with the holder's nonce (incremented in storage slot 7's mapping), builds the EIP-712 digest and recovers the signer through the ecrecover precompile (STATICCALL to address 1 with all gas, at 0x1446, inside the OpenZeppelin 5.x ECDSA routine whose errors ECDSAInvalidSignature and ECDSAInvalidSignatureLength are in the code). At 0xade-0xaf6 it compares the recovered address with the owner argument and otherwise reverts with ERC2612InvalidSigner(recovered, owner); a permit call with a wrong signature at the block returns exactly that revert. Neither isValidSignature selector is in the code, so a holder whose account has real code has no signed path once EIP-8151 makes the recovery return nothing for it; a delegated account still recovers. approve (0x095ea7b3) returns true for a plain call from the holder with no signature. The token is OpenZeppelin 5.x shaped (eip712Domain, Ownable2Step, ERC-1363, capped mint); its total supply equals its cap, and the owner, an account without code, holds about 99.999% of it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: another signed function: the code has one call to the ecrecover precompile, reached from permit; the other functions (transfer, transferFrom, approve, the ERC-1363 transferAndCall/approveAndCall family, mint, burn, burnFrom, ownership) take no signature.
- Ruled out: a proxy: the tool reads no proxy and no upgradeability, and the code has no delegatecall; the address is the token itself, with a supply of 1e27 base units.
- Ruled out: a closed path: permit has no pause or flag at the block; only its per-call deadline and nonce guard it.
- Ruled out: a rated issue: the precompile call forwards all gas (GAS before STATICCALL), so no fixed gas amount breaks under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
