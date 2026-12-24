---
id: zapper-nft-v2-0-1-f1f3ca62-fixed-signer
format: 2
title: Zapper NFT Volt claims stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose their Volts claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  name: Zapper_NFT_V2_0_1
  code: verified
  code_url: https://etherscan.io/address/0xf1f3ca6268f330fda08418db12171c3173ee39c9#code
  copies: 1
  admin: '0x3ce37278de6388532c3949ce4e886f365b14fb56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 261
impact: liveness
unfixed: third-party
action: Before reopening Volt claims with updateDeadline, keep the signer key's account free of real code or deploy
  a new contract.
evidence_level: source
checks:
- id: claim
  source: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  file: contracts/NFT/Zapper_NFT_V2.sol
  lines:
  - 166
  - 174
  has: require(verify(messageHash, signature), "Invalid Signature");
  says: claimVolts requires the signature check
  for:
  - evidence-1
  - what
- id: guard
  source: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  file: contracts/NFT/Zapper_NFT_V2.sol
  lines:
  - 111
  - 114
  has: require(block.timestamp <= deadline, "Deadline elapsed");
  says: claims need the deadline not passed
  for:
  - what
- id: deadfn
  source: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  file: contracts/NFT/Zapper_NFT_V2.sol
  lines:
  - 456
  - 458
  has: function updateDeadline(uint256 _deadline) external onlyOwner {
  says: the owner can set a new deadline
  for:
  - action
  - what
- id: deadline
  call: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  fn: deadline()(uint256)
  is: '1643673600'
  says: the deadline is 2022-02-01
  for:
  - what
- id: ecdsa
  source: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  file: contracts/NFT/SignatureVerifier/SignatureVerifier_V2.sol
  line: 41
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sigset
  source: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  file: contracts/NFT/SignatureVerifier/SignatureVerifier_V2.sol
  lines:
  - 30
  - 32
  has: signer = _signer;
  says: the signer is written in the constructor
  for:
  - justification
  - what
- id: signer
  call: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  fn: signer()(address)
  is: '0x31d65d5d908b0c3ec294bc4a0df6260129eb609c'
  says: the stored signer
  for:
  - justification
- id: signercode
  code: '0x31d65d5d908b0c3ec294bc4a0df6260129eb609c'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: owner
  call: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  fn: owner()(address)
  is: '0x3ce37278de6388532c3949ce4e886f365b14fb56'
  says: the owner
  for:
  - action
  - what
- id: safe
  call: '0x3ce37278de6388532c3949ce4e886f365b14fb56'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - action
  - what
- id: who-sends
  source: '0xf1f3ca6268f330fda08418db12171c3173ee39c9'
  file: 'contracts/NFT/Zapper_NFT_V2.sol'
  line: 172
  has: 'getMessageHash(msg.sender, voltsEarned, nonces[msg.sender]++);'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: RefuterB66b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zapper NFT: Volt claims need a fixed signer; they are past their deadline, but the 2-of-3 owner
    Safe can reopen them with updateDeadline (dormant): a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17.
    Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users need the key's signature and lose their Volts claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "47f350d524c576a3db2e8f6e9298d60c30fd2095912028cdf872b10f7d817a07"
related: []
---

## What happens

Zapper NFT V2 credits Volts only with a signature that recovers, by ECDSA, to a signer set once at deployment. Claims are closed since the deadline passed in 2022, but the owner Safe can reopen them; a signer with real code then stops all claims. Users can't make the key vouch.

## Evidence

- [claimVolts](https://etherscan.io/address/0xf1f3ca6268f330fda08418db12171c3173ee39c9#code) requires verify(), which compares the ECDSA-recovered address with the stored signer.

## Reviewer notes

### Mechanism

claimVolts (Zapper_NFT_V2.sol, lines 166-179) runs only before deadline and requires verify(messageHash, signature). verify (SignatureVerifier_V2.sol, line 41) returns recoverSigner(...) == signer, an ecrecover. signer is written only in the constructor (line 31). deadline is 1643673600 (2022-02-01) at the block, so claims are dormant, but updateDeadline (onlyOwner, line 456) can reopen them; the owner is a live 2-of-3 Safe. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good: the owner, a 2-of-3 Safe, can move the deadline with updateDeadline.
- Ruled out: an ERC-1271 path: verify only compares the ecrecover result.
- Ruled out: other signed paths: claimVolts is the only caller of verify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
