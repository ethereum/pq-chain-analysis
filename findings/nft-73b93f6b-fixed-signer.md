---
id: nft-73b93f6b-fixed-signer
format: 2
title: Women Of Future 2.0 mints need minter keys fixed in the code
status: confirmed
severity: INFORMATIONAL
justification: 'If a minter key takes real code, buyers with its passes lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7de76ad3b42205d304cc263b92b4d99b466660cb'
value:
  usd: 361
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the three minter accounts without real code (an EIP-7702 delegation keeps working) while minting continues,
  or mint with adminMint.
evidence_level: source
checks:
- id: wl
  source: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  file: NFT.sol
  line: 1202
  has: require(recoverSigner(message,sig)==wlMinter);
  says: awardItemWL needs the wlMinter signature
  for:
  - evidence-1
  - justification
  - what
- id: holder
  source: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  file: NFT.sol
  line: 1219
  has: require(recoverSigner(message,sig)==holderMinter);
  says: awardItemHolder needs the holderMinter signature
  for:
  - evidence-1
  - what
- id: pb
  source: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  file: NFT.sol
  line: 1235
  has: require(recoverSigner(message,sig)==pbMinter);
  says: awardItemPB needs the pbMinter signature
  for:
  - evidence-1
  - what
- id: rec
  source: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  file: NFT.sol
  line: 1289
  has: return ecrecover(message, v, r, s);
  says: recoverSigner is plain ecrecover
  for:
  - evidence-1
  - what
- id: decl
  source: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  file: NFT.sol
  lines:
  - 1164
  - 1166
  has: address public holderMinter=0x5431B094322D0A40920FeBE18C1CF8F1C2E221E8;
  says: the minters are set at declaration
  for:
  - action
  - justification
  - what
- id: c-wl
  code: '0x471bbe887544c6e56cec501abe6f6b281f3b137e'
  is: empty
  says: wlMinter has no code
  for:
  - action
  - what
- id: c-pb
  code: '0x16e5ade48bfd20fc908e7674206670e318e781e5'
  is: empty
  says: pbMinter has no code
  for:
  - action
  - what
- id: c-h
  code: '0x5431b094322d0a40920febe18c1cf8f1c2e221e8'
  is: empty
  says: holderMinter has no code
  for:
  - action
  - what
- id: total
  call: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  fn: totalMint()(uint256)
  is: '275'
  says: 275 minted
  for:
  - what
- id: max
  call: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  fn: maxMint()(uint256)
  is: '7777'
  says: cap 7,777
  for:
  - what
- id: open
  call: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  fn: publicMintOpen()(bool)
  is: 'true'
  says: public mint is open
  for:
  - what
- id: adminmint
  source: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  file: NFT.sol
  lines:
  - 1255
  - 1256
  has: require(totalMint<=300);
  says: the owner can mint directly while totalMint <= 300
  for:
  - action
  - justification
- id: claim-src
  source: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  file: NFT.sol
  lines:
  - 1251
  - 1253
  has: payable(msg.sender).transfer(withdrawAmount);
  says: the owner withdraws ETH to itself
  for:
  - evidence-2
  - whose
- id: claim-ok
  call: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  fn: claimBalance(uint256)()
  args:
  - '1'
  from: '0x7de76ad3b42205d304cc263b92b4d99b466660cb'
  is: ''
  says: a simulated claimBalance from the owner succeeds
  for:
  - evidence-2
  - justification
  - whose
- id: claim-other
  call: '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  fn: claimBalance(uint256)()
  args:
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c'
  is: '200000000000000000'
  says: the contract holds 0.2 ETH
  for:
  - whose
- id: "who-sends"
  source: "0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c"
  file: "NFT.sol"
  line: 1200
  has: "function awardItemWL(address player, uint256 tokenCount,bytes32 message, bytes memory sig) public payable {"
  says: "awardItemWL doesn't limit who sends it: any account can bring the signature"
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
- who: r-73b93f6b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Women Of Future 2.0: mints need signatures from three minter addresses fixed at deployment, no
    setter; the owner withdraws the 0.2 ETH without a signature: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17.
    Refuter agreed (its answer re-run and recorded).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Minters bring the key's signature and lose the signed mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "4465e5bc7ac8f0964a8f5586c33c5e0a660c8b927f3024a24619e548bdba20ca"
related: []
---

## What happens

The WOF2 collection mints by signature only when ecrecover returns one of three minter addresses written in the code, with no setter. If a minter account takes real code, that mint route stops. Minters cannot make it vouch. Minting is open (275 of 7,777) but saw no calls in the 90 days to the block.

## Evidence

- [awardItemWL, awardItemHolder, awardItemPB](https://etherscan.io/address/0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c#code) each require recoverSigner to equal a fixed minter.
- [claimBalance](https://etherscan.io/address/0x73b93f6bd45a9e5df3ae1a2996ffebcaec2f852c#code) pays the owner without any signature.

## Reviewer notes

### Mechanism

awardItemWL (1200-1216), awardItemHolder (1218-1229) and awardItemPB (1233-1249) require recoverSigner(message, sig) (ecrecover, 1279-1289) to equal wlMinter, holderMinter or pbMinter. These are set at declaration (1164-1166) and no function writes them; the contract is not a proxy. claimBalance (1251-1253) sends ETH to the owner with transfer; adminMint (1255) lets the owner mint while totalMint <= 300. The owner 0x7de7...60cb is an account with no code. Amended text: minters need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: the owner can call claimBalance (simulated) and changeOwner moves that role; a plain address is refused.
- Ruled out: an ERC-1271 route for minters with code: recoverSigner uses ecrecover only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
