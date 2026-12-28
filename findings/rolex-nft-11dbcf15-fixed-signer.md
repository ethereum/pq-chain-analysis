---
id: rolex-nft-11dbcf15-fixed-signer
format: 2
title: Signed mint stops working if its stored signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  name: Rolex_NFT
  code: verified
  code_url: https://etherscan.io/address/0x11dbcf15d3351834b923db5517e365756e77d51f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x49b295ae6f7e657f1c614e76f52597a333363eeb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement contract with a new signer first.
evidence_level: source
checks:
- id: fn
  source: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  file: Rolex_NFT.sol
  line: 683
  has: function whitelistMint(uint numTokens, bytes calldata signature) external payable {
  says: the signed mint function
  for:
  - evidence-1
- id: recover
  source: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  file: Rolex_NFT.sol
  lines:
  - 685
  - 690
  has: require(_signerAddress == keccak256(
  says: the stored signer is compared with the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  file: Rolex_NFT.sol
  line: 634
  has: _signerAddress = msg.sender;
  says: the constructor stores its caller as the signer
  for:
  - action
  - evidence-2
  - what
- id: signer-slot
  storage: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  slot: '0xd'
  is: '0x00000000000000000000000049b295ae6f7e657f1c614e76f52597a333363eeb'
  says: the stored signer reads this address
  for:
  - notes
- id: signer-code
  code: '0x49b295ae6f7e657f1c614e76f52597a333363eeb'
  is: empty
  says: the stored signer has no code
  for:
  - action
  - justification
  - what
- id: signer-nonce
  nonce: '0x49b295ae6f7e657f1c614e76f52597a333363eeb'
  min: 1
  says: the stored signer has sent transactions
  for:
  - notes
- id: supply
  call: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  fn: totalSupply()(uint256)
  args: []
  is: '1'
  says: total supply reads 1
  for:
  - what
- id: max
  call: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  fn: maxSupply()(uint256)
  args: []
  is: '2905'
  says: the maximum supply reads 2905
  for:
  - what
- id: no-1271
  bytecode: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x11dbcf15d3351834b923db5517e365756e77d51f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: "who-sends"
  source: "0x11dbcf15d3351834b923db5517e365756e77d51f"
  file: "Rolex_NFT.sol"
  line: 691
  has: "_safeMint(msg.sender, numTokens);"
  says: "whitelistMint acts for its sender: minters send it with the signature"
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
- who: r-0x11dbcf15, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer that takes real code no longer matches in the signed mint; the
    signer holds no code today.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (Rolex_NFT.sol:683-690) only checks supply and _signerAddress==recover(); _signerAddress written once at line 634; signer has no code; no 1271 selector."
  claims: "1162923d4f1f4d59fee9849765d4ce1bcbca46dd40bad33da0d3b2f361464757"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "790a7fd0b733314844d4747b0a1fbc392b96a18bade830975733e03c83236f82"
related: []
---

## What happens

The signed mint recovers a signer with ECDSA and compares it to the address stored at deployment. That address holds no code and the code has no ERC-1271 selector. Supply is 1 of 2905. A signer that takes real code stops matching. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x11dbcf15d3351834b923db5517e365756e77d51f#code) recovers the signer with ECDSA and compares it to the stored address.
- The [constructor](https://etherscan.io/address/0x11dbcf15d3351834b923db5517e365756e77d51f#code) stores its caller as the signer.

## Reviewer notes

### Mechanism

recover shows the signed mint comparing the stored signer with the ECDSA recovery. written shows the constructor storing the signer. signer-slot reads the stored signer and signer-code, signer-nonce read that account. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no-1271 and no-1271-legacy show the code holds neither selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
