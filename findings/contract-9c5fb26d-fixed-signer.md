---
id: contract-9c5fb26d-fixed-signer
format: 2
title: Signed purchases stop if the fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c5fb26d31e3edca86dd674c7fa9f3e38cc043b6'
  label: 'created by Blockparty: Deployer 1'
  code: bytecode
  code_url: https://etherscan.io/address/0x9c5fb26d31e3edca86dd674c7fa9f3e38cc043b6#code
  copies: 2
  family: fddc96300196cde0cf228971de7da7c5
  upgradeable: 'no'
  admin: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep key 0xf3f78a32b36299364aca311adf3b9eb91fddabe6 free of real code, or deploy a new contract with another
  signer before moving it.
evidence_level: bytecode
checks:
- id: purchase
  selector: '0x9c5fb26d31e3edca86dd674c7fa9f3e38cc043b6'
  fn: purchase(uint256,address,uint256,bytes32,bytes32,uint8)
  says: the contract has the signed purchase function
  for:
  - what
- id: signer-const
  bytecode: '0x9c5fb26d31e3edca86dd674c7fa9f3e38cc043b6'
  has: 73f3f78a32b36299364aca311adf3b9eb91fddabe6
  says: the signer address is pushed as a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: bad-signer
  bytecode: '0x9c5fb26d31e3edca86dd674c7fa9f3e38cc043b6'
  has: 6261642d7369676e6572
  says: the code reverts with bad-signer when the recovered address differs
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x9c5fb26d31e3edca86dd674c7fa9f3e38cc043b6'
  fn: owner()(address)
  is: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: the owner is the same key as the signer
  for:
  - action
  - what
  - whose
- id: signer-eoa
  code: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: empty
  says: the signer key has no code at the block
  for:
  - action
  - justification
  - what
- id: "who-sends"
  tx: "0x7f66365cf1644dc7d4d208cb2a5e3b65274b7de0159f0ff9d7c5bca03af28655"
  to: "0x9c5fb26d31e3edca86dd674c7fa9f3e38cc043b6"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-9c5fb26d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment contract: purchase takes a payment only with a signature recovering (all gas)
    to a PUSH20 constant that is also owner(); no setter, no pause, no ERC-1271. Re-rated MEDIUM -> INFORMATIONAL
    PQ-17 (migration notice: the signer, a live account, must move to code; holds nothing). Candidate on bytecode
    evidence; use not established (logs only). Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase compares the recovered signer with PUSH20 0xf3f7\u2026abe6 and reverts bad-signer; it is the only key constant, no setter, signer has no code"
  claims: "c77f4f53251e5b348f4b88b440d7858474da761b2ae690f0a611f0f3ff697c8b"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase 0xda12ea8c recovers ecrecover and compares constant 0xf3f78a32 (bytecode), reverts bad-signer, no writer; owner is same key; tx succeeded; buyers lose, unfixed third-party"
  claims: "a6e9c83b6825637a841dbfafa33b2371ed12c892f44073c3e7eacd9182ae490f"
related: []
---

## What happens

purchase accepts a payment only with an ECDSA signature from one key written into the code, which is also the owner. If that key's account takes real code, every purchase reverts. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9c5fb26d31e3edca86dd674c7fa9f3e38cc043b6#code) compares the recovered signer with the constant 0xf3f78a32…abe6 and reverts "bad-signer".

## Reviewer notes

### Mechanism

Unverified code (solc 0.8.1). Selectors: purchase(uint256,address,uint256,bytes32,bytes32,uint8) 0xda12ea8c, usedid(uint256), feep() (returns 15), owner/transferOwnership/renounceOwnership. purchase checks a deadline ('signature-expired'), a one-time id ('bad-offer-id'), recovers the signer through the ecrecover precompile with all remaining gas (DUP GAS STATICCALL at byte 985), compares it with PUSH20 0xf3f78a32b36299364aca311adf3b9eb91fddabe6 (byte 1129) and reverts 'bad-signer' otherwise; it then marks the id used and forwards msg.value minus the fee, sending the fee to the same constant (PUSH20 at byte 1581). The only SSTOREs write the owner slot and the used-id mapping, so nothing replaces the signer. The signer is an EOA with nonce 1145 and is also owner(). Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile is given GAS (all remaining), so the 6,100-gas cost does not break it.
- Ruled out: a signer setter: the signer is a PUSH20 constant in the code; the only storage writes are the owner slot (transferOwnership) and the used-id mapping.
- Ruled out: an ERC-1271 path: no isValidSignature selector or call besides the precompile STATICCALL and the two value CALLs.
- The signed path is live: purchase checks only a deadline and an unused id; no pause or end exists in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
