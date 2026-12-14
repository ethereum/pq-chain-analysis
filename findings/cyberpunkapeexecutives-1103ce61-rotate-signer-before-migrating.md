---
id: cyberpunkapeexecutives-1103ce61-rotate-signer-before-migrating
format: 2
title: NFT presale mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  name: CyberpunkApeExecutives
  code: verified
  code_url: https://etherscan.io/address/0x1103ce6136306fedcc56fe7236b9e52f0c109d49#code
  copies: 4
  family: 74d28dfed58670f50e17206735a6a452
  admin: '0x46f9a6da12351e27351012a217eac5dd2e4dae90'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the presale signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: premint
  source: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  file: contracts/CyberpunkApeExecutives.sol
  lines:
  - 214
  - 223
  has: VerifySignature.verify( mintSigner, msg.sender, quantity, nonce, signature ), "Invalid sig"
  says: premint requires a signature by the stored mintSigner over the buyer, quantity and nonce
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  file: contracts/Signer.sol
  line: 96
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  file: contracts/Signer.sol
  line: 86
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the signer passed in
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  file: contracts/CyberpunkApeExecutives.sol
  lines:
  - 118
  - 120
  has: function setSigner(address signer) public onlyOwner { mintSigner = signer;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: window
  source: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  file: contracts/CyberpunkApeExecutives.sol
  lines:
  - 209
  - 213
  has: presaleMint.startDate <= block.timestamp && presaleMint.endDate >= block.timestamp
  says: premint runs only inside the presale window
  for:
  - what
- id: reopen
  source: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  file: contracts/CyberpunkApeExecutives.sol
  lines:
  - 146
  - 154
  has: uint16 maxMinted ) public onlyOwner { presaleMint.startDate = startDate; presaleMint.endDate = endDate;
  says: the owner can set a new presale window
  for:
  - what
- id: presale
  call: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  fn: presaleMint()(uint256,uint256,uint16,uint16)
  is:
  - 1642719600
  - 1642806000
  - 321
  - 1500
  says: the presale window ends at 1642806000 (2022-01-21 23:00 UTC); 321 of 1,500 presale tokens minted
  for:
  - evidence-2
  - what
- id: signerslot
  storage: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  slot: 9
  is: '0x000000000000000093a8da89d5c86d14139b8a5e55e8d67384c0608705dc0bb8'
  says: mintSigner is 0x93a8da89d5c86d14139b8a5e55e8d67384c06087 (packed with totalSupply 3000 and minted 1500)
  for:
  - notes
- id: signercode
  code: '0x93a8da89d5c86d14139b8a5e55e8d67384c06087'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  fn: owner()(address)
  is: '0x46f9a6da12351e27351012a217eac5dd2e4dae90'
  says: the owner who can replace the signer and reopen the presale
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x46f9a6da12351e27351012a217eac5dd2e4dae90'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x46f9a6da12351e27351012a217eac5dd2e4dae90'
  min: 220
  says: the owner has sent 220 transactions, so it is a live key
  for:
  - justification
  - what
- id: public
  call: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  fn: publicMint()(uint256,uint16)
  is:
  - 32503761786
  - 0
  says: the public mint starts in the far future with 0 tokens per transaction
  for:
  - notes
- id: mint
  tx: '0x5394058d423e6e8868106b9b917f6991008beb700d2ff379725a908f434af182'
  to: '0x1103ce6136306fedcc56fe7236b9e52f0c109d49'
  ok: true
  says: a premint call to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1103ce61, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Cyberpunk Ape Executives NFT: premint compares the recovered address with the stored mintSigner,
    which the live owner replaces with setSigner; the presale is dormant but the owner can reopen it. Moved from
    PQ-19 to PQ-17 rotate-signer-before-migrating, INFORMATIONAL (was LOW): the signer has no direct path to the
    same mint. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok at the block; the card's signer, setter and pattern match the source and state; INFORMATIONAL migration notice"
  claims: "0e88ee090d1a465fe86d16823fd758e2e62dc8ccd68a3624127b2acf529c1b46"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: premint compares ecrecover with the stored mintSigner, replaceable by the live owner; the presale is dormant and the card says so"
  claims: "0e88ee090d1a465fe86d16823fd758e2e62dc8ccd68a3624127b2acf529c1b46"
related: []
---

## What happens

This NFT's presale mint takes a buyer with an ECDSA signature from a stored signer key, which the owner can replace. The presale ended in January 2022; the owner can reopen it. If the signer's account takes real code, presale mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [premint](https://etherscan.io/address/0x1103ce6136306fedcc56fe7236b9e52f0c109d49#code) recovers the signature with ecrecover and requires the stored signer; setSigner lets the owner replace it.
- A [presale mint](https://etherscan.io/tx/0x5394058d423e6e8868106b9b917f6991008beb700d2ff379725a908f434af182) went through with the signer's signature; the presale window closed on 21 January 2022.

## Reviewer notes

### Mechanism

premint (CyberpunkApeExecutives.sol, lines 197-240) requires the presale window (lines 209-213) and VerifySignature.verify(mintSigner, msg.sender, quantity, nonce, signature) (lines 214-223). The library (Signer.sol, lines 76-97) hashes minter, quantity and nonce with the personal_sign prefix, recovers with ecrecover and compares with the stored mintSigner. mintSigner (storage slot 9, packed after totalSupply and minted) is 0x93a8da89d5c86d14139b8a5e55e8d67384c06087, an account with no code and nonce 0. setSigner (lines 118-120, onlyOwner) replaces it; updatePresaleMint (lines 146-154, onlyOwner) resets the window and cap. The owner 0x46f9a6da12351e27351012a217eac5dd2e4dae90 has no code and nonce 220. At the block the presale ran from 1642719600 to 1642806000 (2022-01-20 23:00 to 2022-01-21 23:00 UTC), 321 of 1,500 presale tokens minted, 1,500 of 3,000 in all.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: Signer.sol has none (lines 76-97).
- Ruled out: path closed for good: the presale window has passed, but the owner is a live account (nonce 220) and updatePresaleMint can reopen it, so the card states the dormancy.
- Ruled out: a direct path for buyers (signed-shortcut-lost): the public mint is set to start at 32503761786 with 0 per transaction, so buyers have no unsigned mint at the block; the owner can change that with updatePublicMint and mints free through mintTo (lines 270-272). The recovered address is compared with a stored key the owner can replace, so this is the rotation notice, not a lost shortcut.
- Ruled out: the old note's template (SyntheticPunks claimOther) is other code; this card rests on this address's own verified source.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards the available gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
