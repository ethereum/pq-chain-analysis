---
id: worlds-101e2198-fixed-signer
format: 2
title: N2M collection's fee-removal signer is fixed in its code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose the fee waiver and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x101e21983a2d812dd5ae80134fe1b314b391ce80'
  name: Worlds
  code: verified
  code_url: https://etherscan.io/address/0x101e21983a2d812dd5ae80134fe1b314b391ce80#code
  copies: 19
  family: 3557ce246942e266ef3cf9d0835f0853
  admin: '0xe6967ba1973bdeaaaf2601f67e0929deb9edca8a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before moving N2M_SIGNER's account to real code, call removeProtocolFee if the fee should ever be waived.
evidence_level: source
checks:
- id: proxybytes
  bytecode: '0x101e21983a2d812dd5ae80134fe1b314b391ce80'
  has: 730000000000bf54a35f528d67c62145161b25c55c5af4
  says: the clone embeds implementation 0x0000...25c55c; the tool missed this proxy shape
  for:
  - notes
- id: signerconst
  source: '0x0000000000bf54a35f528d67c62145161b25c55c'
  file: contracts/Storage.sol
  line: 93
  has: address internal constant N2M_SIGNER = 0x00000000156D54b85de04c897356026a5ff2cBc9;
  says: N2M_SIGNER is a compile-time constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: feecheck
  source: '0x0000000000bf54a35f528d67c62145161b25c55c'
  file: contracts/Common.sol
  lines:
  - 295
  - 313
  has: if (signer != N2M_SIGNER) _revert(SignatureMismatch.selector);
  says: removeProtocolFee accepts only N2M_SIGNER's signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: mintcheck
  source: '0x0000000000bf54a35f528d67c62145161b25c55c'
  file: contracts/N2MERC721NS/NSMinting.sol
  lines:
  - 401
  - 416
  has: if (signer != N2M_SIGNER && signer != owner()) _revert(SignatureMismatch.selector);
  says: mintWhitelist accepts N2M_SIGNER or the owner's signature
  for:
  - evidence-2
  - what
- id: ownercheck
  call: '0x101e21983a2d812dd5ae80134fe1b314b391ce80'
  fn: owner()(address)
  is: '0xe6967ba1973bdeAAAF2601F67E0929deB9Edca8a'
  says: the current owner
  for:
  - evidence-2
  - what
- id: ownerdelegated
  code: '0xe6967ba1973bdeaaaf2601f67e0929deb9edca8a'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account is an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - what
- id: signernonce
  nonce: '0x00000000156d54b85de04c897356026a5ff2cbc9'
  is: 0
  says: N2M_SIGNER has never sent a transaction
  for:
  - action
- id: signercode
  code: '0x00000000156d54b85de04c897356026a5ff2cbc9'
  is: empty
  says: N2M_SIGNER currently has no code
  for:
  - notes
- id: protocolfee
  call: '0x101e21983a2d812dd5ae80134fe1b314b391ce80'
  fn: protocolFee()(uint256)
  is: '500000000000000'
  says: the live protocol fee is 0.0005 ETH, still charged
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x101e21983a2d812dd5ae80134fe1b314b391ce80'
  is: '10000000000000'
  says: the collection itself holds 0.00001 ETH
  for:
  - what
- id: name
  call: '0x101e21983a2d812dd5ae80134fe1b314b391ce80'
  fn: name()(string)
  is: Worlds
  says: the collection's name
  for:
  - name
- id: "who-sends"
  source: "0x0000000000bf54a35f528d67c62145161b25c55c"
  file: "contracts/Common.sol"
  line: 296
  has: "function removeProtocolFee(bytes calldata signature, uint256 fee, address feeReceiver) external payable override {"
  says: "removeProtocolFee doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-101e2198, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Worlds contract: N2M_SIGNER is a constant with no replacement, so removeProtocolFee
    dies for good if that account takes code: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (confirmed).
    Refuter agreed.'
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fee waiver's constant signer (code-less, unused) and the owner's alternative signature are read in verified source; the proxy shape is pinned by a check"
  claims: "34e7fb9025d99b00e62b6a6e648e6c2a234c5b6ae9afdad51f69d83828a9037c"
related: []
---

## What happens

removeProtocolFee accepts only a signature from the constant N2M_SIGNER, set by no function. Once that account takes real code, the fee stays on for good; mintWhitelist still works via the owner's signature. Creators cannot make it vouch; a 7702 delegation still works.

## Evidence

- [removeProtocolFee](https://etherscan.io/address/0x0000000000bf54a35f528d67c62145161b25c55c#code) in Common.sol checks the recovered signer against the constant N2M_SIGNER only.
- [mintWhitelist](https://etherscan.io/address/0x0000000000bf54a35f528d67c62145161b25c55c#code) in NSMinting.sol accepts N2M_SIGNER or the collection's owner().

## Reviewer notes

### Mechanism

This address is a minimal proxy (EIP-1167) delegating to the verified N2MERC721NS implementation, one of 19 clones of the same code. N2M_SIGNER is a constant (Storage.sol:93) with no setter anywhere in the source. removeProtocolFee (Common.sol:296-313) recovers the caller's signature with ECDSA and requires it match N2M_SIGNER exactly; on success it sets protocolFee() to zero for good (_feesRemoved=true, Common.sol:245-247). mintWhitelist (NSMinting.sol:380-417) recovers a separate signature and requires it match N2M_SIGNER or owner() (Common.sol:93-94, which reads the collection's current owner from the NFTs2Me factory). Under EIP-8151, once N2M_SIGNER's account (currently an EOA, nonce 0, no code) takes real code, removeProtocolFee can never succeed again: the 0.0005 ETH protocol fee (read live as protocolFee()) stays payable by minters forever, money that belongs to N2M, not this collection, which holds none of its own at the block. mintWhitelist is unaffected as long as the owner (0xe696...ca8a) stays an EOA or keeps its current EIP-7702 delegation, which still recovers under EIP-8151; it would stop only if the owner itself moved to full contract code, a separate migration notice for the owner. Amended text: creators need the key's signature and lose the fee waiver when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: A setter for N2M_SIGNER: none exists in Common.sol, NSMinting.sol, Storage.sol or any interface; the key is a compile-time constant.
- Ruled out: Funds locked by the dead fee-removal path: the collection holds $0 (0.00001 ETH, no priced tokens) and the fee goes to N2M's own recipient, not this contract.
- Ruled out: Mint dying too: mintWhitelist's owner() branch recovers the live owner's signature independently of N2M_SIGNER (NSMinting.sol:416).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
