---
id: masterchefmasatoshijuniorx-f67bfdd5-fixed-signer
format: 2
title: NFT allowlist mint stops for good if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  name: MasterchefMasatoshiJuniorX
  code: verified
  code_url: https://etherscan.io/address/0xf67bfdd598978d747ce6698540e65bc895da22d3#code
  copies: 31
  family: d59472cbeebf35eca22aa08697b4ffb9
  upgradeable: 'no'
  admin: '0x4b877e550665fbb6f8eb6b48115351d48552760d'
value:
  usd: 1119
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Sell through the public mint, which needs no signature, if the allowlist signer's account ever takes real
  code.
evidence_level: source
checks:
- id: verify
  source: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 140
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 97
  has: require(verifyAddressSigner(messageHash, signature), "f");
  says: allowlist minting requires the signer's signature
  for:
  - what
- id: ctor
  source: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 59
  has: signerAddress = _signerAddress;
  says: the signer is written in the constructor, the only place that writes it
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 28
  has: address private signerAddress;
  says: the signer is a private stored address
  for:
  - evidence-1
- id: statusfn
  source: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  lines:
  - 84
  - 87
  has: function changeMintStatus(MintStatus _status) external onlyOwner {
  says: the owner sets the sale phase, any phase but PreMint
  for:
  - action
  - evidence-2
  - what
- id: public
  source: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  lines:
  - 111
  - 114
  has: require(mintStatus == MintStatus.Public && !paused, "s");
  says: the public mint needs no signature, only the public phase
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  lines:
  - 147
  - 150
  has: function withdraw() external onlyOwner() {
  says: the ETH held is sale proceeds that only the owner withdraws
  for:
  - whose
- id: slot
  storage: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  slot: 16
  is: '0x000000000000000000000200e9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  says: the stored signer is 0xe9a3...ed6c, not paused, mint status 2
  for:
  - what
- id: status
  call: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  fn: mintStatus()(uint8)
  is: 2
  says: the sale is in its public phase
  for:
  - what
- id: paused
  call: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - what
- id: owner
  call: '0xf67bfdd598978d747ce6698540e65bc895da22d3'
  fn: owner()(address)
  is: '0x4b877e550665fbb6f8eb6b48115351d48552760d'
  says: the owner who can change the phase
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x4b877e550665fbb6f8eb6b48115351d48552760d'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: signercode
  code: '0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  is: empty
  says: the signer has no code today, so it still signs
  for:
  - what
- id: "who-sends"
  source: "0xf67bfdd598978d747ce6698540e65bc895da22d3"
  file: "contracts/MasterchefMasatoshiJuniorX.sol"
  line: 96
  has: "require(hashMessage(msg.sender, address(this)) == messageHash, \"i\");"
  says: "the signed message names the sender of mintAllowList: the buyer sends it"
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
- who: r-f67bfdd5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MasterChefMasatoshiJuniorX (verified): the allowlist mint''s signer is set only in the constructor
    (line 59) and nothing changes it, so the issue is fixed-signer, not rotate-signer: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. The sale is public at the block; the live owner can reopen the allowlist,
    and the public mint needs no signature. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAddressSigner compares ECDSA recover with signerAddress written only in the constructor (lines 59, 140); status Public, owner EOA can reset AllowList via changeMintStatus"
  claims: "0d04bdeb506b3cc68e1db7dc25d28d18823d57c2cf4699ee0a99d4bc246e4c5e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlisted buyers send the key's signature and lose the mint; signerAddress is constructor-set; one phase is open at a time; they cannot make the key vouch"
  claims: "6e48bb039968c626cac1af1e15a2e51d4287ea80fb03295cd50dcef771949376"
related: []
---

## What happens

This NFT sale's allowlist mint needs a signature from one signer key, fixed at deployment. If its account takes real code, allowlisted buyers lose that mint and cannot make it vouch. The sale is in its public phase, with no signature; the owner can reopen the allowlist.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xf67bfdd598978d747ce6698540e65bc895da22d3#code) compares the recovered address with a signer set only in the constructor.
- [changeMintStatus](https://etherscan.io/address/0xf67bfdd598978d747ce6698540e65bc895da22d3#code) lets the owner switch between the allowlist and the public mint, which takes no signature.

## Reviewer notes

### Mechanism

mintAllowList (lines 89-109) requires mintStatus AllowList and not paused, that messageHash is keccak(msg.sender, this), and verifyAddressSigner (lines 139-141): the EIP-191 hash is recovered with OpenZeppelin ECDSA and compared with signerAddress. signerAddress is private, written only in the constructor (line 59); no function writes it, and the contract is not a proxy. Storage slot 16 holds signerAddress 0xe9a3...ed6c with paused false and mintStatus 2 (Public). changeMintStatus (owner only, lines 84-87) can set AllowList again; the owner 0x4b87...760d is an account without code (nonce 7). mintPublic (lines 111-129) needs no signature. Sale proceeds leave only through owner-only withdraw and withdrawTokens. Amended text: allowlisted buyers send the key's signature and lose the allowlist mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Only one phase is open at a time, so when the allowlist reopens the public mint is closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: an ERC-1271 or second path for a signer with code: verifyAddressSigner only compares the ECDSA result (line 140).
- Ruled out: a setter for the signer: signerAddress is written only in the constructor (line 59); the contract is not upgradeable.
- Ruled out: the path closed for good: mintStatus is Public at the block, but the owner, an account without code, can set AllowList again with changeMintStatus.
- Ruled out: a key with code today: the signer 0xe9a3...ed6c has no code and nonce 0.
- Ruled out: a rated issue: the recovery uses OpenZeppelin ECDSA through a staticcall with all gas; the dossier lists no replay that fails.
- Ruled out: copies: 30 other addresses run this code with their own signers and states; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
