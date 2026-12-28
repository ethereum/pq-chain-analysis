---
id: masterchefmasatoshijuniorx-54bb8f43-fixed-signer
format: 2
title: Mint signer set in the constructor stops matching if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  name: MasterchefMasatoshiJuniorX
  code: verified
  code_url: https://etherscan.io/address/0x54bb8f434abfab88726abb60aa928151c7517ca9#code
  copies: 3
  family: 5b1c9856bf498d0db1968118a6f5bc5f
  upgradeable: 'no'
  admin: '0xf26e734f8f5eacf21c91d1dfc0f2db56c3d64cdb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: "Keep the mint signer's account plain, or don't reopen the allow-list mint once it takes real code."
evidence_level: source
checks:
- id: name
  source: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 14
  has: contract MasterchefMasatoshiJuniorX is ERC721, Ownable
  says: the contract's name
  for:
  - name
- id: recover
  source: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  lines:
  - 154
  - 156
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the whole function compares the stored signer with the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 64
  has: signerAddress = _signerAddress;
  says: the signer is assigned in the constructor
  for:
  - action
  - justification
  - what
  - action
- id: mintfn
  source: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 106
  has: require(verifyAddressSigner(messageHash, signature), "f");
  says: the mint function requires that check
  for:
  - what
- id: gate
  source: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 103
  has: require(mintStatus == MintStatus.AllowList && !paused, "s");
  says: the mint function requires the allow-list status and not paused
  for:
  - what
- id: signer
  storage: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  slot: '0x10'
  is: '0x000000000000000000000000e9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  says: the stored signer is 0xe9a3...ed6c
  for:
  - what
- id: scode
  code: '0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: snonce
  nonce: '0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  is: 0
  says: the signer account has sent no transactions
  for:
  - what
- id: status
  call: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  fn: mintStatus()(uint8)
  is: '0'
  says: the mint status reads 0
  for:
  - what
- id: decl
  source: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 98
  has: function mintAllowList(
  says: the mint function's declaration
  for:
  - what
- id: cms
  source: '0x54bb8f434abfab88726abb60aa928151c7517ca9'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 90
  has: function changeMintStatus(MintStatus _status) external onlyOwner {
  says: changeMintStatus is guarded by onlyOwner
  for:
  - action
  - what
  - action
- id: "who-sends"
  source: "0x54bb8f434abfab88726abb60aa928151c7517ca9"
  file: "contracts/MasterchefMasatoshiJuniorX.sol"
  line: 124
  has: "_safeMint(msg.sender, amount);"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x54bb8f43, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''fixed in the constructor'' needs a whole-contract check that nothing else assigns signerAddress;
    otherwise say ''set in the constructor''; what-1/what-3: ''mint function'' has no name check (has contains mintAllowList);
    say mintAllowList and back it; what-3: state PreMint is not stated; allow-list minting is not open now and only
    the owner''s changeMintStatus opens it, which the card does not say (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 candidate (fixed-signer issue): the signer is set in the constructor and the allow-list
    mint requires a signature from it; the first refuter''s wording objections (the title said fixed, a function
    name with no check, the mint status to be stated) were fixed by the author after that answer, with whether the
    signer can be replaced left in Questions, so no new refuter was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAddressSigner (MasterchefMasatoshiJuniorX.sol:154-156) compares the constructor-set signerAddress (line 64, only write) with the ECDSA recovery; signer holds no code"
  claims: "21ed2e7626a1ab537bc4edf9ab896a380ee452ca4c715989e725602a3bf1c237"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "bd272552b100a07f9153306d16141e4b89a726707d1f8de3cc24a2e194c37cb4"
related: []
---

## What happens

The allow-list mint needs an ECDSA signature of a signer the constructor sets; nothing changes it. If its account takes real code, that mint fails and allowlisted buyers can't make it vouch; an EIP-7702 delegation still works. The mint is off at the block; the owner can turn it on.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x54bb8f434abfab88726abb60aa928151c7517ca9#code) compares the stored signer with the address recovered from the signature.

## Reviewer notes

### Mechanism

recover shows the check against the stored signer; ctor shows where it is set; signer reads it from storage; scode and snonce read that account; status, gate and cms show the mint status, what the mint function requires and who changes the status. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 branch: recover covers the whole verifyAddressSigner function.
- The signer is written once, in the constructor (line 64); a search of the verified source finds no other write.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
