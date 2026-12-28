---
id: contract-0bbe9514-fixed-signer
format: 2
title: Unused presale needs a fixed signer key that must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78'
  code: bytecode
  code_url: https://etherscan.io/address/0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a08738ad81edc651be3e59250f47af3b823712f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78'
  has: 733f053c55a999bf7e62291f104fc87410c88e256e
  says: the signer address is a constant pushed by the runtime code
  for:
  - evidence-1
  - justification
  - what
  - action
- id: badsig
  bytecode: '0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78'
  has: 50726573616c653a3a6465706f7369743a20696e76616c6964207369676e6174
  says: 'deposit reverts with ''Presale::deposit: invalid signature'' when the recovered address differs'
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash uses the Ethereum Signed Message prefix (ECDSA personal signature)
  for:
  - what
- id: noproxy
  selector: '0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function, so the code and its constant signer cannot be replaced
  for:
  - justification
  - what
  - action
- id: sold
  call: '0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78'
  fn: sold()(uint256)
  is: '0'
  says: nothing has been deposited (every deposit adds to sold)
  for:
  - what
- id: signernonce
  nonce: '0x3f053c55a999bf7e62291f104fc87410c88e256e'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: signercode
  code: '0x3f053c55a999bf7e62291f104fc87410c88e256e'
  is: empty
  says: the signer account holds no code at the block
  for:
  - notes
- id: "who-sends"
  call: "0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78"
  data: "0xcfe96c84000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd136e00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "ECDSA: invalid signature"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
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
- who: r-0bbe9514, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified presale: deposits need a signature recovering (all gas) to one signer constant in
    the code; no setter, no proxy. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the signer must move
    its account to code; sold() is 0, it holds nothing, the signer has no code and nonce 0). Candidate on bytecode
    evidence; who holds the key is not shown. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode pushes constant signer 0x3f05\u2026256e and reverts 'invalid signature' with personal-sign prefix; no upgradeTo or proxy; sold()=0, signer nonce 0 and no code"
  claims: "f56da29001a3c1b0e9ee85bc39fec95aff62e16c38c03059a63488041360b169"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit recovers with ecrecover and compares to the PUSH20 constant signer (signer, badsig); signer has no code, no proxy; sold() is 0 and it holds nothing; buyers lose, unfixed third-party"
  claims: "9c1f3589a242bb6e80a81a96f7d840beafe4ef382dcba967fb73a1d716f7c27f"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit recovers with ecrecover and compares to the PUSH20 constant signer (signer, badsig); signer has no code, no proxy; sold() is 0 and it holds nothing; buyers lose, unfixed third-party"
  claims: "b3bf3db4686b56e772d946a684bb45fbff2b97df68a32acb739b594cf0715e2c"
related: []
---

## What happens

This presale takes a deposit only with a signature that recovers to one signer address written into its code. If that signer's account takes real code, every deposit fails for good. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. Nothing has been sold and it holds nothing.

## Evidence

- The [runtime code](https://etherscan.io/address/0x0bbe9514679f6ee01b3fc620e7390a1f69ae9e78#code) compares the recovered address with a fixed signer and reverts with "invalid signature".

## Reviewer notes

### Mechanism

deposit(address,uint256,uint256,uint256,bytes) hashes its arguments with chain id, msg.value and the caller, applies the Ethereum Signed Message prefix, recovers through the ecrecover precompile with all remaining gas, and requires the result to equal the PUSH20 constant 0x3f053c55a999bf7e62291f104fc87410c88e256e, else reverts 'Presale::deposit: invalid signature'. It then checks an expiry against block.timestamp, pulls the token with transferFrom when one is given, and adds the amount to per-buyer mappings and to sold (slot 2). The signer is a code constant and the contract has no proxy slots and no upgrade path, so no function replaces it. Ownable owner and transferOwnership/renounceOwnership exist; owner is not a signer. Amended text: buyers need the key's signature and lose the deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas budget for the recovery: the STATICCALL to the precompile forwards all gas (GAS before STATICCALL), so no fixed-gas issue.
- Ruled out: a setter or upgrade for the signer: it is a PUSH20 constant and the scaffold found no proxy or upgrade selector.
- Ruled out: current use: sold() is 0 at the block, the contract holds no ETH or priced tokens, and the signer address has never sent a transaction (nonce 0, no code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
