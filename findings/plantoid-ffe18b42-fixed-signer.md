---
id: plantoid-ffe18b42-fixed-signer
format: 2
title: Plantoid 14 reveals stop if its plantoid key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, supporters lose the reveal of their NFT and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffe18b42de363a9b06b6a6a91733f50f998c3f13'
  name: Plantoid
  code: verified
  code_url: https://etherscan.io/address/0x580fdc17a820e3c0d17fbcd1137483c5332fceb6#code
  proxy_of: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  copies: 1
  upgradeable: 'no'
  admin: '0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98'
value:
  usd: 2776
  whose: mixed
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the plantoid key a plain account or EIP-7702 delegation; moving it to real code ends reveals for good.
evidence_level: source
checks:
- id: verify
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  line: 523
  has: require(_verify(_digest, _signature, plantoidAddress), "Not signer");
  says: revealContent requires a signature recovered to plantoidAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  line: 564
  has: return data.toEthSignedMessageHash().recover(signature) == account;
  says: the check is ECDSA recovery only
  for:
  - evidence-1
  - what
- id: init
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  lines:
  - 85
  - 94
  has: plantoidAddress = _plantoid;
  says: init, run once, sets plantoidAddress
  for:
  - action
  - justification
  - what
- id: decl
  source: '0x580fdc17a820e3c0d17fbcd1137483c5332fceb6'
  file: contracts/Plantoid.sol
  line: 53
  has: address public plantoidAddress;
  says: plantoidAddress is a plain storage variable with no setter
  for:
  - justification
  - what
- id: signer
  call: '0xffe18b42de363a9b06b6a6a91733f50f998c3f13'
  fn: plantoidAddress()(address)
  is: '0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98'
  says: the plantoid key at the block
  for:
  - what
- id: eoa
  code: '0x7e6ce11bee2ab7f84ef0d1955ce1f546d897ab98'
  is: empty
  says: the plantoid key's account has no code at the block
  for:
  - action
- id: "who-sends"
  source: "0x580fdc17a820e3c0d17fbcd1137483c5332fceb6"
  file: "contracts/Plantoid.sol"
  lines: [510, 514]
  has: ") external {"
  says: "revealContent is external with no caller gate: anyone holding the signature sends it"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x580fdc17a820e3c0d17fbcd1137483c5332fceb6"
  file: "contracts/Plantoid.sol"
  lines: [333, 340]
  has: "withdrawableBalances[artist] += _toParentOrArtist;"
  says: "deposits go to the artist, the parent and the proposer supporters vote for"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ffe18b42, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Plantoid 14, a clone of verified 0x580fdc17 (initialized): revealContent accepts only a plain
    ECDSA signature from plantoidAddress, set once by the initializer-guarded init with no setter and no ERC-1271
    path; the key 0x7e6c… is a key account (also owner). Reveals stop for good if that account takes real code.
    Re-rated from LOW to INFORMATIONAL PQ-17, as the author found and the refuter agrees.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: revealContent requires an ECDSA recovery to plantoidAddress, which only the one-time init sets and no function replaces; the key is a codeless account, so this is an INFORMATIONAL PQ-17 migration notice with liveness impact, as filed."
  claims: "b65a56ccd9ee89e311647570fc4d8a0af71c3a9a5879eb7c858c7e658cb2d22c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: supporters send the key's signature and lose the reveal; plantoidAddress is written only in init; they cannot make the key vouch"
  claims: "0b15a50630cf3e319171d8e637f5f39d953e3f32db80c56af940cce1467accd3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: supporters send the key's signature and lose the reveal; plantoidAddress is written only in init; they cannot make the key vouch"
  claims: "4f768f5bffb1f66c0fae3ead121811dfa4473fbcea9f20e69766b9112ebaca15"
related: []
---

## What happens

Plantoid 14 reveals a supporter NFT's content only with an ECDSA signature from its plantoid key, set once at initialisation. If that key's account takes real code, supporters lose the reveal and cannot make it vouch; an EIP-7702 delegation keeps working. Anyone can send a reveal.

## Evidence

- [revealContent](https://repo.sourcify.dev/contracts/full_match/1/0x580fdc17a820e3c0d17fbcd1137483c5332fceb6/) requires a signature recovered to plantoidAddress.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of the Plantoid template. revealContent (Plantoid.sol 510-528) hashes tokenId, URI and this address, and requires _verify to recover plantoidAddress (line 523); _verify (559-565) uses OpenZeppelin ECDSA recover with all gas. plantoidAddress is written only in the constructor and in init (line 94), which runs once (initializer). At block 26,438,999 plantoidAddress is 0x7e6c...ab98, an account with no code and nonce 53; token 1 is revealed, so the path has been used. Amended text: supporters send the key's signature and lose the reveal of their NFT when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verify only recovers (lines 559-565).
- Ruled out: a direct path: no other function writes _tokenUris or revealed; the owner can only set the pre-reveal URI (line 127).
- Ruled out: fixed gas: recovery goes through OpenZeppelin ECDSA, a staticcall with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
