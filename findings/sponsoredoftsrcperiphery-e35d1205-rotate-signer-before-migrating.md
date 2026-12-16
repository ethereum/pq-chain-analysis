---
id: sponsoredoftsrcperiphery-e35d1205-rotate-signer-before-migrating
format: 2
title: Sponsored OFT deposits stop if the quote signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the owner, the same account, can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe35d1205a523b699785967fffe99b72059b46707'
  name: SponsoredOFTSrcPeriphery
  project: across-protocol
  code: verified
  code_url: https://etherscan.io/address/0xe35d1205a523b699785967fffe99b72059b46707#code
  copies: 2
  family: d7bd0e49481004cddbb084b9fd1aa673
  upgradeable: 'no'
  admin: '0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the quote signer with setSigner, from the owner account, before that signer's account takes real
  code.
evidence_level: source
checks:
- id: deposit
  source: '0xe35d1205a523b699785967fffe99b72059b46707'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  lines:
  - 79
  - 82
  has: _validateQuote(quote, signature);
  says: deposit validates the quote before anything else
  for:
  - what
- id: validate
  source: '0xe35d1205a523b699785967fffe99b72059b46707'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  lines:
  - 155
  - 157
  has: if (!QuoteSignLib.isSignatureValid(signer, quote.signedParams, signature)) {
  says: the quote must be signed by the stored signer, else IncorrectSignature
  for:
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0xe35d1205a523b699785967fffe99b72059b46707'
  file: contracts/periphery/mintburn/sponsored-oft/QuoteSignLib.sol
  line: 46
  has: return recoverSigner(p, signature) == expectedSigner;
  says: the check is only that the recovered address equals the signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xe35d1205a523b699785967fffe99b72059b46707'
  file: contracts/periphery/mintburn/sponsored-oft/QuoteSignLib.sol
  line: 37
  has: return digest.recover(signature);
  says: the signer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xe35d1205a523b699785967fffe99b72059b46707'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin
  for:
  - what
- id: setsigner
  source: '0xe35d1205a523b699785967fffe99b72059b46707'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  lines:
  - 169
  - 171
  has: function setSigner(address _newSigner) external onlyOwner {
  says: setSigner, for the owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xe35d1205a523b699785967fffe99b72059b46707'
  file: node_modules/@openzeppelin/contracts/access/Ownable.sol
  lines:
  - 63
  - 67
  has: if (owner() != _msgSender()) {
  says: onlyOwner checks the caller's address, not a signature
  for:
  - action
  - evidence-2
- id: signer
  call: '0xe35d1205a523b699785967fffe99b72059b46707'
  fn: signer()(address)
  is: '0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d'
  says: the stored quote signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe35d1205a523b699785967fffe99b72059b46707'
  fn: owner()(address)
  is: '0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d'
  is: 15194
  says: that account has sent 15,194 transactions, so it is live
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 stops ecrecover returning an account that holds real code
  for:
  - what
- id: team
  source: '0xe35d1205a523b699785967fffe99b72059b46707'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  lines:
  - 16
  - 17
  has: Accross-supported flows
  says: the contract's own description names Across as the protocol it serves
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e35d1205, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SponsoredOFTSrcPeriphery: every deposit needs a quote signed by one stored signer, checked with
    ECDSA only, so deposits stop if that signer''s account takes real code until the owner calls setSigner; the
    owner and signer are the same live account without code, and onlyOwner checks only the caller. PQ-17 migration
    notice, re-rated from LOW to INFORMATIONAL. Project slug across-protocol rests on the verified source''s comment.
    The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit (79-82) needs _validateQuote: ECDSA.recover must equal stored signer (155-157, QuoteSignLib 37/46); setSigner onlyOwner (169-171); signer=owner, no code, nonce 15194"
  claims: "151bf57c8f4041f965c2eb3471b2363fe73bc2de4eca39f8f717cc54aeb311cb"
related: []
---

## What happens

Each deposit here needs a quote signed by one key kept in storage, checked with ECDSA only. If that key's account takes real code, deposits are refused until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xe35d1205a523b699785967fffe99b72059b46707#code) recovers each quote's signer with ECDSA and reverts with IncorrectSignature unless it is the stored signer.
- The owner can replace the key with [setSigner](https://etherscan.io/address/0xe35d1205a523b699785967fffe99b72059b46707#code); owner and signer are the same account, 0x9a8f92a8…, which has no code and has sent 15,194 transactions.

## Reviewer notes

### Mechanism

deposit (SponsoredOFTSrcPeriphery.sol 79-116) calls _validateQuote (154-167), which calls QuoteSignLib.isSignatureValid with the stored signer and reverts IncorrectSignature when it returns false (155-157). isSignatureValid (QuoteSignLib.sol 46) compares recoverSigner, which hashes the signed quote parameters and calls OpenZeppelin ECDSA.recover (line 37), with that signer. ECDSA.recover uses the ecrecover builtin (ECDSA.sol 190), forwarding all gas, and reverts on a zero result. There is no ERC-1271 branch. The quote nonce is marked used in the same call (line 82), and tokens are pulled from the caller and sent through the OFT messenger in that call. signer is written only by the constructor (line 75) and setSigner (169-171, onlyOwner). At the block signer() and owner() are both 0x9a8f92a8..., an account with no code and nonce 15,194. Under EIP-8151 an account with real code no longer recovers, so quotes it signs are refused; onlyOwner checks msg.sender, so the owner can still call setSigner directly after its account takes code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: isSignatureValid compares only the ECDSA recovery (QuoteSignLib.sol 46).
- Ruled out: a direct path to deposit without a quote signature: deposit always runs _validateQuote first (line 81); setSigner only replaces the key.
- Ruled out: a signature rechecked later: the quote is checked and its nonce consumed in the same call (lines 81-82), and nothing is moved before that, so a user holding an unused quote loses nothing but the quote.
- Ruled out: a dead owner: owner() is 0x9a8f92a8..., an account with no code that has sent 15,194 transactions.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all remaining gas (ECDSA.sol 190).
- Ruled out: a proxy: the tool reads no proxy slot, no DELEGATECALL and an immutable contract; the code was deployed at block 23,743,967.
- Ruled out: use: not read; the gateway allows log reads of at most 2,000 blocks and the contract has existed since block 23,743,967, so the card makes no claim about its activity.
- Ruled out: holdings: USDT (its TOKEN) balance and ETH balance are 0 at the block; the card makes no claim that it holds nothing, because other tokens were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
