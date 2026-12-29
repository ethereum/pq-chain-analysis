---
id: contract-c27d4d35-fixed-signer
format: 2
title: Presale buy signer is fixed in code and breaks if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  code: bytecode
  code_url: https://etherscan.io/address/0xc27d4d350be3dfb83b13dee076ba158442aaeb71#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a presale with a replaceable signer before the fixed signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  has: 737db29fc4c61436eece59b3540e2ee4f0e5376024
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  has: 494e56414c49445f5349474e4154555245
  says: a mismatch reverts with INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: buy
  selector: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  fn: buy(bytes)
  says: the signed buy function exists
  for:
  - justification
  - what
- id: noset
  selector: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  fn: initialize((uint256,uint256,uint256,uint256,uint256,address,address))
  says: the only setup function takes amounts, times and two addresses, none the signer
  for:
  - action
- id: owner
  call: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for:
  - what
- id: start
  storage: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  slot: '0x68'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: sale start time unset
  for:
  - what
- id: end
  storage: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  slot: '0x69'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: sale end time unset
  for:
  - what
- id: "who-sends"
  call: "0xc27d4d350be3dfb83b13dee076ba158442aaeb71"
  data: "0x4559b89200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "INVALID_SIGNATURE"
  says: "any account can send buy: a plain one is stopped by a check on its input, not by who it is"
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
- who: r-c27d4d35, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified presale: buy(bytes), its only ETH entry, accepts only a signature from one key written
    into the code (0x7db29fc4...6024, plain), no setter, recovery with all gas, no ERC-1271 path. Re-rated from
    MEDIUM to INFORMATIONAL PQ-17. Never initialized and holds 0 ETH, but anyone can still call initialize and open
    the sale, so the card stands. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode holds the constant signer 0x7db2\u20266024 and INVALID_SIGNATURE, buy(bytes) exists, initialize takes no signer; owner and sale-time slots read zero"
  claims: "a2b663772bca6bcbc3267aa1ee067dd8569ee62f4555c3c0720b747e7afe19d5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale buyers hold the key's signature and lose the purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "091eef041854c1dd6ddebae7aeb037effcdca8d4ead3a5da2fbfbaa6548ae8cb"
related: []
---

## What happens

This presale contract takes ETH through buy only with an ECDSA signature by one key written into its code,, with no way to change it. If that key's account takes real code, every buy fails. Presale buyers cannot make it vouch. It was never set up: no owner and no sale times, and it holds nothing.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xc27d4d350be3dfb83b13dee076ba158442aaeb71#code) compares the recovered address with a constant key and reverts with INVALID_SIGNATURE.

## Reviewer notes

### Mechanism

buy(bytes) (selector 0x4559b892) hashes the contract address and the caller, recovers the signer with ecrecover (STATICCALL forwarding all gas), and requires it to equal the constant 0x7db29fc4c61436eece59b3540e2ee4f0e5376024 (PUSH20 at offset 1999), else reverts INVALID_SIGNATURE; then it checks the minimum and maximum ETH amounts and the sale window. The selectors are initialize, buy, renounceOwnership, transferOwnership, owner, queryConfig and views; none writes the signer. Storage at the block is empty: owner slot 0x33 and config slots 0x65 to 0x6f are zero, so the contract was never initialized. Amended text: presale buyers send the key's signature and lose the purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS (opcode 5a before fa), so nothing breaks by itself under EIP-8151.
- Ruled out: an ERC-1271 path: the bytecode has no isValidSignature selector and no code-size branch before the comparison.
- Ruled out: a setter for the signer: it is a PUSH20 constant, not storage, and no selector writes it.
- Ruled out: copies or proxies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
