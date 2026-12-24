---
id: birbz-31d70b31-fixed-signer
format: 2
title: Birbz allow-list mint stops if its owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31d70b3135743087345f16d345a1fae1a931b4fb'
  name: Birbz
  code: verified
  code_url: https://etherscan.io/address/0x31d70b3135743087345f16d345a1fae1a931b4fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x24b02778892628a363aed91fcb8d857c6da67b9b'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the owner account free of real code while allow-list mints may reopen; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x31d70b3135743087345f16d345a1fae1a931b4fb'
  file: contracts/Birbz.sol
  line: 138
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the allow-list signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0x31d70b3135743087345f16d345a1fae1a931b4fb'
  file: contracts/Birbz.sol
  line: 62
  has: signerAddress = _signerAddress;
  says: the signer is written in the constructor; no other line of the contract writes it
  for:
  - evidence-1
  - justification
  - what
- id: slot16
  storage: '0x31d70b3135743087345f16d345a1fae1a931b4fb'
  slot: '0x10'
  is: '0x00000000000000000000020024b02778892628a363aed91fcb8d857c6da67b9b'
  says: the signer is 0x24b0...7b9b, paused is false and the mint status is 2 (Public)
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x31d70b3135743087345f16d345a1fae1a931b4fb'
  fn: owner()(address)
  is: '0x24b02778892628a363aed91fcb8d857c6da67b9b'
  says: the owner is the same address as the signer
  for:
  - action
  - what
- id: ownercode
  code: '0x24b02778892628a363aed91fcb8d857c6da67b9b'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - action
- id: status
  source: '0x31d70b3135743087345f16d345a1fae1a931b4fb'
  file: contracts/Birbz.sol
  lines:
  - 87
  - 93
  has: require(_status != MintStatus.AllowList);
  says: the owner can change the mint status; only Public to AllowList directly is refused
  for:
  - action
  - evidence-2
  - what
- id: public
  source: '0x31d70b3135743087345f16d345a1fae1a931b4fb'
  file: contracts/Birbz.sol
  lines:
  - 117
  - 120
  has: function mintPublic(uint amount) public payable {
  says: the public mint takes no signature
  for:
  - what
- id: withdraw
  source: '0x31d70b3135743087345f16d345a1fae1a931b4fb'
  file: contracts/Birbz.sol
  lines:
  - 149
  - 152
  has: function withdraw() external onlyOwner() {
  says: the ETH the contract holds is mint proceeds the owner withdraws
  for:
  - whose
- id: "who-sends"
  source: "0x31d70b3135743087345f16d345a1fae1a931b4fb"
  file: "contracts/Birbz.sol"
  line: 102
  has: "require(hashMessage(msg.sender, address(this)) == messageHash, \"i\");"
  says: "mintAllowList acts for its sender: the user sends it with the signature"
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
- who: r-31d70b31, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Birbz (verified): allow-list mints check a signer stored only by the constructor (the owner 0x24b0...7b9b,
    no code), with no setter. Moved from rotate-signer-before-migrating to fixed-signer, PQ-17, INFORMATIONAL. Dormant
    (public phase, 10 of 10,001 minted) but the owner can reopen the allow-list via Finished (changeMintStatus,
    lines 87-93). Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Birbz (verified): allow-list mints check a signer stored only by the constructor (the owner 0x24b0...7b9b, no code), with no setter. Moved from rotate-signer-before-migrating to fixed-signer, PQ-17..."
  claims: "4aced116be872786fabfe0e6c7456f96a0b891dc04dc879d86991423f98bd58e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlisted buyers hold the key's signature and lose the allowlist mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "69c27f1cea4a6a5b9c517b4074ee95091d231c9b8db6acca6ae4c080360e7baf"
related: []
---

## What happens

Birbz mints NFTs to allow-listed buyers on a signature from one stored key, the owner's. If its account takes real code, that mint stops and buyers cannot make it vouch; a 7702 delegation still works. The sale is in its public phase, which needs no signature; the owner can reopen the allow-list.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x31d70b3135743087345f16d345a1fae1a931b4fb#code) compares the recovered address with a signer set only in the constructor.
- [changeMintStatus](https://etherscan.io/address/0x31d70b3135743087345f16d345a1fae1a931b4fb#code) lets the owner move the sale from public to finished, and from finished back to the allow-list.

## Reviewer notes

### Mechanism

mintAllowList (Birbz.sol lines 95-115) requires mintStatus AllowList and not paused, a messageHash equal to keccak(sender, this), and verifyAddressSigner (lines 137-139): signerAddress == ECDSA.recover(toEthSignedMessageHash(hash), sig). signerAddress is private and written only in the constructor (line 62); no setter exists. Storage slot 16 (0x10) at the block packs signerAddress = 0x24b02778892628a363aed91fcb8d857c6da67b9b (the owner, slot 9 and owner()), paused = false and mintStatus = 2 (Public). changeMintStatus (lines 87-93, onlyOwner) forbids Public -> AllowList directly but allows Public -> Finished -> AllowList, so the live owner (an account without code, nonce 26) can reopen the signed path. If the signer's account takes real code, every allow-list signature fails; mintPublic (lines 117-135) stays open without a signature at mintPrice. Owner functions use msg.sender and keep working. Amended text: allowlisted buyers send the key's signature and lose the allowlist mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a function that replaces the signer: signerAddress is written only at line 62 of the constructor, so the row's rotate-before-migrating root issue does not fit; the key is fixed.
- Ruled out: an ERC-1271 path for a signer with code: verifyAddressSigner uses ECDSA.recover only (line 138).
- Ruled out: a path closed for good: mintStatus is Public, but the owner, an account without code at the block, can set Finished and then AllowList (lines 87-93).
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
