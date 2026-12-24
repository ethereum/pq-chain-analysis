---
id: derpyapes-fff46bee-fixed-signer
format: 2
title: Derpy Apes presale stops if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfff46beea0dca55cc6bf39ec48e559160191093e'
  name: DerpyApes
  code: verified
  code_url: https://etherscan.io/address/0xfff46beea0dca55cc6bf39ec48e559160191093e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25a30c05f79c00575196c577a0323dc9ce9ce23b'
value:
  usd: 43
  whose: operator
  basis: held
activity:
  txs_90d: 50
impact: liveness
unfixed: third-party
action: Move the sale to the public stage or end it before the presale key's account takes real code.
evidence_level: source
checks:
- id: stage
  call: '0xfff46beea0dca55cc6bf39ec48e559160191093e'
  fn: projectStage()(uint8)
  is: '1'
  says: the contract is in its presale stage at the block
  for:
  - what
- id: presale
  source: '0xfff46beea0dca55cc6bf39ec48e559160191093e'
  file: DerpyApes.sol
  lines:
  - 1762
  - 1763
  has: require(_checkHash(_hash, _signature, SIGNER), "Address is not on Presale List");
  says: presale mint in stage 1 requires a signature from SIGNER
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfff46beea0dca55cc6bf39ec48e559160191093e'
  file: DerpyApes.sol
  line: 1632
  has: return _hash.recover(_signature) == _account;
  says: the signature is recovered with ECDSA and compared with the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: signers
  source: '0xfff46beea0dca55cc6bf39ec48e559160191093e'
  file: DerpyApes.sol
  line: 1611
  has: SIGNER = 0x384635eba70d287c96B751b95084D4f4FF9fdBb3;
  says: the presale signer is written in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x384635eba70d287c96b751b95084d4f4ff9fdbb3'
  is: empty
  says: the presale signer's account has no code at the block
  for:
  - notes
- id: stageset
  source: '0xfff46beea0dca55cc6bf39ec48e559160191093e'
  file: DerpyApes.sol
  lines:
  - 1673
  - 1674
  has: function setprojectStage(uint8 _stage) external onlyOwner {
  says: the owner can set the sale stage
  for:
  - action
  - justification
  - what
- id: public
  source: '0xfff46beea0dca55cc6bf39ec48e559160191093e'
  file: DerpyApes.sol
  lines:
  - 1748
  - 1750
  has: require(projectStage == 2 , "Public Sale is not active.");
  says: stage 2 mints by payment, with no signature
  for:
  - action
  - what
- id: owner
  call: '0xfff46beea0dca55cc6bf39ec48e559160191093e'
  fn: owner()(address)
  is: '0x25a30c05f79c00575196c577a0323dc9ce9ce23b'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x25a30c05f79c00575196c577a0323dc9ce9ce23b'
  min: 265
  says: the owner account has sent transactions
  for:
  - notes
- id: "who-sends"
  source: "0xfff46beea0dca55cc6bf39ec48e559160191093e"
  file: "DerpyApes.sol"
  line: 1765
  has: "_mintLoop(msg.sender, _mintAmount);"
  says: "presaleMint mints to its sender: the buyer sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0xfff46beea0dca55cc6bf39ec48e559160191093e"
  file: "DerpyApes.sol"
  line: 1689
  has: "function withdrawAll() external onlyOwner {"
  says: "only the owner takes out the whole ETH balance"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fff46bee-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: freeMint (stage 0) uses a second signer FREE_SIGNER, not mentioned; inactive at stage 1,
    so does not change the card'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: presaleMint (lines 1761-1766) requires projectStage == 1 and _checkHash(hash, sig, SIGNER). _checkHash
    (1627-1633) rebuilds the hash from this contract and msg.sender and compares ECDSA recover with SIGNER. SIGNER
    and FREE_SIGNER are internal variables written only in the constructor (1611-1612); no function writes them.
    projectStage is 1 at the block. setprojectStage (onlyOwner) can move to stage 2, where mint needs no signature,
    and mintForAddress lets the owner mint for anyone. The owner is an account without code that has sent transactions.
    INFORMATIONAL PQ-17 under fixed-signer (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran OK; presale needs ECDSA from a constructor-fixed SIGNER with no setter, the owner EOA can open stage 2, so INFORMATIONAL PQ-17 migration notice fits and lengths are within limits."
  claims: "4c5294a2ba43144d08f8b61fa7b15712fee5a52147ff87999e33c6d8f60b18ec"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0211f043d5dfa187aab8b6ce5d372425e5909270ee2bcc324c205d22b6dab18e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "f776dfb304cea8bc906c710a231b40f70363844490215864c93508b3cedb59ac"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: the buyer sends the signed mint, the signer is fixed and no direct call replaces it, so the refused buyer can't make the key vouch: third-party. The who-sends check passes."
  claims: "ff1142ca1115dc005bab7f66596c1c93f1f76d529f9aae70f61ac4c7b0e5c816"
related: []
---

## What happens

Derpy Apes is in its presale stage, which mints only for buyers with an ECDSA signature from a key set at deployment. If that key's account takes real code, presale mints fail. Presale buyers cannot make it vouch; an EIP-7702 delegation keeps working. The owner can switch to the public sale.

## Evidence

- [presaleMint](https://etherscan.io/address/0xfff46beea0dca55cc6bf39ec48e559160191093e#code) requires a signature recovered to the signer address written in the constructor.

## Reviewer notes

### Mechanism

presaleMint (lines 1761-1766) requires projectStage == 1 and _checkHash(hash, sig, SIGNER). _checkHash (1627-1633) rebuilds the hash from this contract and msg.sender and compares ECDSA recover with SIGNER. SIGNER and FREE_SIGNER are internal variables written only in the constructor (1611-1612); no function writes them. projectStage is 1 at the block. setprojectStage (onlyOwner) can move to stage 2, where mint needs no signature, and mintForAddress lets the owner mint for anyone. The owner is an account without code that has sent transactions. freeMint (stage 0) checks FREE_SIGNER the same way and is not open at the block. Amended text: presale buyers send the key's signature and lose the presale mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _checkHash only compares the recovered address (lines 1627-1633).
- Ruled out: a setter for SIGNER or FREE_SIGNER: none in the source, so the old 'stored key the owner rotates' reading is replaced by a key fixed at deployment.
- Ruled out: a fixed gas amount: the recovery goes through the ECDSA library with all gas.
- Ruled out: the presale key already holding code: its account has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: the `who-sends` check now points at presaleMint, the signed path open at the block (#4932).
