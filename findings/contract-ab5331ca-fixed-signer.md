---
id: contract-ab5331ca-fixed-signer
format: 2
title: Signed private-sale mints stop if the fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the private-sale mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab5331cafe1d35e8cde3a44088554989ad45cf32'
  code: bytecode
  code_url: https://etherscan.io/address/0xab5331cafe1d35e8cde3a44088554989ad45cf32#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6e236fb3180df394afb3c7a691993f1971e11e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing account free of real code, or deploy a new sale contract before moving it; a delegation
  keeps working.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xab5331cafe1d35e8cde3a44088554989ad45cf32'
  has: 6001600160a01b031673a6e236fb3180df394afb3c7a691993f1971e11e414
  says: the recovered address is masked and compared (EQ) with the fixed account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  call: '0xab5331cafe1d35e8cde3a44088554989ad45cf32'
  data: '0xa0e34a7500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: the signature check recovers the signer with ECDSA (a dummy signature reverts in recovery)
  for:
  - justification
  - notes
  - what
- id: signer-eoa
  code: '0xa6e236fb3180df394afb3c7a691993f1971e11e4'
  is: empty
  says: the fixed signer has no code at the block
  for:
  - action
- id: supply
  call: '0xab5331cafe1d35e8cde3a44088554989ad45cf32'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token has been minted
  for:
  - what
- id: "who-sends"
  call: "0xab5331cafe1d35e8cde3a44088554989ad45cf32"
  data: "0xa0e34a7500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "ECDSA: invalid signature"
  says: "any account can send the mint: a stranger's call reaches the signature check"
  from: "0x00000000000000000000000000000000000000aa"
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
- who: r-ab5331ca, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT sale contract (TTIDEMO): the private-sale mint checks an ECDSA signature against
    one account fixed in the code (0xa6e2...11e4, also owner(), plain), no setter, not upgradeable; the owner can
    airdrop without a signature, buyers cannot. Re-rated from MEDIUM to INFORMATIONAL PQ-17; 0 of 100 minted, about
    0.00001 ETH held. Stays a candidate (bytecode only, with its question). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed signer constant, ECDSA recovery, code-free signer EOA and zero supply all match the node; no other card covers this address."
  claims: "899e6aed21efce4cbae7614b79fee213d3153db52320d23fb20d5a84c444eef8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the private-sale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "7a92d454e33fcaa2f677767f94bfd9b8ff941ba359a2855f68c0d5b29dabfca5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: the buyer sends the signed mint, the signer is fixed and no direct call replaces it, so the refused buyer can't make the key vouch: third-party. The who-sends check passes."
  claims: "db06e0c78867fbe5579134b5b85e6d2a9cb015b19d6ef60f36ef582e22a0413c"
related: []
---

## What happens

This NFT contract mints in its private sale only with a signature recovered with ECDSA to one account written into its code. If that account takes real code, the recovery fails and signed mints stop. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. No token has been minted.

## Evidence

- The [contract code](https://etherscan.io/address/0xab5331cafe1d35e8cde3a44088554989ad45cf32#code) compares the recovered signer with the fixed account 0xa6e236fb3180df394afb3c7a691993f1971e11e4.

## Reviewer notes

### Mechanism

Unverified bytecode. The signature check hashes a typed struct containing the fixed account 0xa6e236fb3180df394afb3c7a691993f1971e11e4, recovers the signer with OpenZeppelin ECDSA (revert strings 'ECDSA: invalid signature'), and compares it with the same PUSH20 constant; mismatch reverts 'Invalid Signature'. The payable mint 0x92eca5b4(uint256,bytes) uses this check; the view 0xa0e34a75(bytes) runs it alone. Whether the private sale is open at the block was not established (a call check cannot send the 0.01 ETH price). The account is a contract-free EOA with nonce 14 and is also owner(). The code has no proxy or upgrade path, so only a new deployment changes the signer. Amended text: buyers send the key's signature and lose the private-sale mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the signer is a PUSH20 constant in the bytecode, not storage; the contract is not upgradeable.
- Ruled out: an ERC-1271 path: no isValidSignature selector in the code.
- Ruled out: funds locked: the contract holds about 0.00001 ETH and has minted no token; PaymentSplitter release needs no signature.

### Questions

- Is the private sale open at the block (the mint reached the ECDSA recovery when called with 0.01 ETH, but no re-runnable check can send ETH)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: a `who-sends` check added, as the reader of #4932 asked (#4903).
