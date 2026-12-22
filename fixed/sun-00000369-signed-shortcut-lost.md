---
id: sun-00000369-signed-shortcut-lost
format: 2
title: SUN holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving that account to real code; the direct approve
  call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000003696a67355f42980eb1df53f0e560500000'
  name: Sun
  code: verified
  code_url: https://etherscan.io/address/0x000003696a67355f42980eb1df53f0e560500000#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x000003696a67355f42980eb1df53f0e560500000'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - what
- id: recover
  source: '0x000003696a67355f42980eb1df53f0e560500000'
  file: contracts/Sun.sol
  line: 277
  has: signer = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x000003696a67355f42980eb1df53f0e560500000'
  file: contracts/Sun.sol
  line: 246
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x000003696a67355f42980eb1df53f0e560500000'
  file: contracts/Sun.sol
  lines:
  - 320
  - 325
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x000003696a67355f42980eb1df53f0e560500000'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x000003696a67355f42980eb1df53f0e560500000'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: supply
  call: '0x000003696a67355f42980eb1df53f0e560500000'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0x000003696a67355f42980eb1df53f0e560500000'
  fn: symbol()(string)
  is: SUN
  says: the token's symbol is SUN
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000369, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sun, a fixed-supply ERC-20 (verified source): the only signed path is the EIP-2612 permit (lines
    211-256; the recovery at line 277 with the signer == owner test at line 246), beside the direct approve (lines
    320-327) — the PQ-19 shape. No ERC-1271 fallback (neither selector in the 14,613-byte code), so the signed path
    dies outright for a holder whose account takes real code; an EIP-7702 delegation keeps recovering, and nothing
    fails by itself on activation day. Re-rated LOW to INFORMATIONAL: PQ-19 migration notice — holders with code
    lose permit but keep approve; a migration notice telling holders what changes. Path open (a permit probe passes
    deadline/owner checks and reverts only at the signature comparison); no traced permit usage in the study window
    (stated). 0 ETH and 0 own-token held; project left empty (nothing verified names a team). Author and refuter
    agree (the refuter read the whole source and re-ran all 13 attempts); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: permit is the sole signed path (one ecrecover, Sun.sol:277, owner match at 246, no 1271 selector in bytecode), approve is the direct call; no duplicate; PQ-19 fits."
  claims: "246964b9e6244b2a93ef98745edc3d4166dc001c6bb6e1115526fc9cd49fd64b"
related: []
---

## What happens

The SUN token lets a holder set a spender's allowance with a signed EIP-2612 permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve needs no signature.

## Evidence

- [permit](https://etherscan.io/address/0x000003696a67355f42980eb1df53f0e560500000#code) recovers the signer with ecrecover and requires it to equal the owner named in the call; the code never asks that owner's account.
- [approve](https://etherscan.io/address/0x000003696a67355f42980eb1df53f0e560500000#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 211-256) builds the EIP-712 digest from the Permit struct and this contract's domain, recovers the signer through _recoverPermitSigner (line 277: a plain ecrecover, with high-s and v checks and a require that the recovery is not the zero address) and requires the recovered address to equal the owner named in the call (line 246); only then does it consume the nonce (line 250) and write the allowance (line 254). approve (lines 320-327) writes the caller's own allowance from msg.sender with no signature. The source holds one ecrecover, called only by permit, and the code holds neither ERC-1271 selector, so nothing asks a holder's account. Under EIP-8151 ecrecover returns no address for an account with real code, so such a holder's permit reverts at the signature check; an EIP-7702 delegation still recovers, and approve keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder whose account has code: the code holds neither isValidSignature selector, and permit compares the recovery only with the owner named in the call.
- Ruled out: A second signed path or a stored signer: the verified source holds one ecrecover, in the helper only permit calls, and no other function takes a signature.
- Ruled out: A failure on activation day with nobody migrating: the recovery is a plain ecrecover call that forwards all its gas, and nothing else in the permit path depends on the change.
- Ruled out: An unused or dead token: five transactions called this address in the 90 days before the block, and the token holds its supply of one billion tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
