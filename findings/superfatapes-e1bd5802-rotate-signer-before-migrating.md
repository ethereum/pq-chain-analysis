---
id: superfatapes-e1bd5802-rotate-signer-before-migrating
format: 2
title: SuperFatApes presale signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints stop if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  name: SuperFatApes
  code: verified
  code_url: https://etherscan.io/address/0xe1bd5802406d41160aae5a2cd4943e5ba230bfff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x348f8639af6dc74ea4fa4e0ae30ca248aded08ba'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Set a new presale signer with setPresaleAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 71
  - 73
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered ECDSA signer is compared with a reference address
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 96
  - 102
  has: presaleAddress,
  says: presaleMint requires a signature from presaleAddress
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  slot: '0x19'
  is: '0x0000000000000000000000008522c1499248464a13b256edc0229bab335f912e'
  says: the stored presale signer is 0x8522c149... at the block
  for:
  - what
- id: setter
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 240
  - 243
  has: presaleAddress = _newAddress;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: owner()(address)
  is: '0x348f8639af6dc74ea4fa4e0ae30ca248aded08ba'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x348f8639af6dc74ea4fa4e0ae30ca248aded08ba'
  min: 110
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: paused()(bool)
  is: 'true'
  says: the sale is paused at the block
  for:
  - what
- id: presale-end
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: presaleEnd()(uint256)
  is: '1646326740'
  says: the presale window ended on 2022-03-03
  for:
  - what
- id: unpause
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 211
  - 213
  has: paused = false;
  says: the owner can unpause the sale
  for:
  - what
- id: window
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 187
  - 193
  has: presaleEnd = _end;
  says: the owner can set a new presale window
  for:
  - what
- id: no1271
  bytecode: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - what
- id: no1271s
  bytecode: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  for:
  - what
- id: mint-tx
  tx: '0xcb9c7a13489b955a191e983600e119ecd85022a3a9e08ee9789519cf77307b06'
  to: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  ok: true
  says: a presaleMint call succeeded in March 2022
  for:
  - evidence-2
- id: payee
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: payee(uint256)(address)
  args:
  - 0
  is: '0x348f8639af6dc74ea4fa4e0ae30ca248aded08ba'
  says: sale proceeds are paid out to the owner
  for:
  - whose
- id: shares
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: totalShares()(uint256)
  is: '100'
  says: there are 100 shares in all
  for:
  - whose
- id: owner-shares
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: shares(address)(uint256)
  args:
  - '0x348f8639af6dc74ea4fa4e0ae30ca248aded08ba'
  is: '100'
  says: the owner holds all 100 shares
  for:
  - whose
- id: raffle-signer
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  line: 26
  has: address private raffleAddress = 0xCCac7bB63E4FFcBE7B7473263a49565CB5019055;
  says: raffle mints use a second signer, set in its declaration
  for:
  - notes
- id: raffle-check
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  line: 130
  has: raffleAddress,
  says: raffleMint checks a signature against raffleAddress
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1bd5802, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: the contract trusts two stored signers; raffleMint (lines 128-134) checks raffleAddress
    0xccac7bb6... (slot 0x1a), which the card omits.; justification/action: the raffle signer has no setter and
    the contract is not upgradeable, so the card should say raffleMint dies for good if that key moves to code;
    only presale can be rotated. Severity stays INFORMATIONAL. (the card was edited after this answer)'
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SuperFatApes: presale mints need an ECDSA signature from the stored presale signer (no ERC-1271);
    the owner, a live account, can replace it with setPresaleAddress and reopen the paused, ended presale. PQ-17,
    INFORMATIONAL. The refuter''s one objection was taken: the card now names only the presale signer, and its notes
    record that raffleMint checks a second, fixed signer (raffleAddress, line 26, set by no function), filed as
    its own fixed-signer row; the card was corrected after its refuter answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires recovery == presaleAddress (SuperFatApes.sol:71-73, 96-102); onlyOwner setPresaleAddress (240-243), live owner; paused and window ended, reopenable, as stated."
  claims: "1a8f098b71ae37d9c8e89c573fcb4495b2b664b004d41c598168d9d406ce9dab"
related:
- superfatapes-e1bd5802-fixed-signer
---

## What happens

SuperFatApes presale mints need a signature that ECDSA recovers to a stored presale signer address. The sale is paused and the presale window ended in March 2022; the owner can reopen both. If the signer's account takes real code, presale signatures stop counting.

## Evidence

- [presaleMint](https://etherscan.io/address/0xe1bd5802406d41160aae5a2cd4943e5ba230bfff#code) requires an ECDSA signature from the stored presale address; setPresaleAddress lets the owner replace it.
- [A presale mint](https://etherscan.io/tx/0xcb9c7a13489b955a191e983600e119ecd85022a3a9e08ee9789519cf77307b06) succeeded in March 2022 on such a signature.

## Reviewer notes

### Mechanism

presaleMint (SuperFatApes.sol, lines 88-118) calls verifyAddressSigner (lines 66-74), which recovers the signature over keccak256(max, msg.sender) with OpenZeppelin ECDSA (ecrecover) and compares it with presaleAddress, a private variable in storage slot 25, set to 0x8522c149... at the block. That address has no code and has sent no transaction. setPresaleAddress (lines 240-243) lets the owner replace it with any non-zero address; the owner is an EOA that has sent 110 transactions. At the block the sale is paused (unpauseSale, lines 211-213, lifts it) and presaleEnd is 1646326740 (2022-03-03); setPresaleStart and setPresaleEnd (lines 187-193) reopen the window. The contract holds no ETH; sale proceeds go through PaymentSplitter to one payee, the owner, with all 100 shares. raffleMint (lines 128-134) checks a second signer, raffleAddress (line 26), which no function sets; that fixed key is a different issue, recorded as its own row, and this card covers only the presale signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has neither 1626ba7e nor 0b135d3f, and verifyAddressSigner only compares the recovered address (lines 66-74).
- Ruled out: a path closed for good: the sale is paused and the window has passed, but the owner is a live EOA and can unpause, reopen the window and replace the signer.
- Ruled out: a direct path for the same act: publicSaleMint (lines 152-165) mints without a signature once unpaused, and the owner can airdrop (lines 167-176); neither lets the presale signer authorise a presale allowance, so the signer's loss stays a notice.
- Ruled out: a second signed path: raffleMint (lines 120-150) checks a separate stored raffleAddress (slot 26, 0xccac7bb6..., no code, no transactions) that no function can replace and the contract is not upgradeable; that is a separate fixed-signer notice, not folded into this card.
- Ruled out: a failure with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, and the study has no replay for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
