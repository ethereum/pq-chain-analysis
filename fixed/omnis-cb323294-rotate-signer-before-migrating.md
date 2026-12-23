---
id: omnis-cb323294-rotate-signer-before-migrating
format: 2
title: OMNIS mints stop if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  name: OMNIS
  code: verified
  code_url: https://etherscan.io/address/0xcb323294d1cfb4547126b0e299af2e1fab7f1943#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00883841bf81be514027614b072a588baf782c93'
value:
  usd: 23
  whose: operator
  basis: held
activity:
  txs_90d: 206
impact: liveness
action: Set a new signer key with setSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: src/OMNIS.sol
  lines:
  - 149
  - 157
  has: ).recover(signature_);
  says: verifySignature requires the ECDSA-recovered signer to equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA 4.8.0 recovers with ecrecover only, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: wl
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: src/OMNIS.sol
  line: 116
  has: if (!verifySignature(signature_, "Whitelist")) revert InvalidSignature();
  says: whitelistMint needs the signer's signature
  for:
  - what
- id: pub
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: src/OMNIS.sol
  line: 130
  has: if (!verifySignature(signature_, "Public")) revert InvalidSignature();
  says: publicMint needs the signer's signature
  for:
  - what
- id: signer
  call: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  fn: signerAddress()(address)
  is: '0x60ee5aaa2ef54bef9e85d4a28a26e51af7bb7194'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0x60ee5aaa2ef54bef9e85d4a28a26e51af7bb7194'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: setter
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: src/OMNIS.sol
  lines:
  - 333
  - 336
  has: signerAddress = signerAddress_;
  says: setSignerAddress, owner only, replaces the signer key with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  fn: owner()(address)
  is: '0x00883841bf81be514027614b072a588baf782c93'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x00883841bf81be514027614b072a588baf782c93'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x00883841bf81be514027614b072a588baf782c93'
  is: 86
  says: the owner has sent 86 transactions, a live key
  for:
  - action
  - evidence-2
  - justification
- id: minted
  storage: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000002710'
  says: _currentIndex is 10,000; with start id 1, 9,999 tokens are minted
  for:
  - what
- id: idx
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: erc721a/contracts/ERC721A.sol
  line: 98
  has: uint256 private _currentIndex;
  says: _currentIndex is ERC721A's first storage variable, slot 0
  for:
  - what
- id: soldcap
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: src/OMNIS.sol
  line: 131
  has: if (_totalMinted() + quantity_ > (maxSupply - RESERVED_TEAM)) revert SoldOut();
  says: publicMint stops at maxSupply minus 300
  for:
  - what
- id: maxsupply
  call: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  fn: maxSupply()(uint256)
  is: '10000'
  says: the public cap is 10,000 - 300 = 9,700, below the 9,999 minted
  for:
  - what
- id: wlcap
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: src/OMNIS.sol
  line: 117
  has: if (_totalMinted() + quantity_ > whitelistTokens) revert WhitelistSoldOut();
  says: whitelistMint stops at whitelistTokens
  for:
  - what
- id: wltokens
  call: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  fn: whitelistTokens()(uint256)
  is: '9700'
  says: the whitelist cap is 9,700, below the 9,999 minted
  for:
  - what
- id: sale
  call: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  fn: saleState()(uint8)
  is: '2'
  says: the sale state is Public
  for:
  - notes
- id: setmax
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: src/OMNIS.sol
  lines:
  - 367
  - 373
  has: function setWhitelistTokens(uint256 whitelistTokens_) public onlyOwner {
  says: the owner can raise maxSupply and whitelistTokens and so reopen the sales
  for:
  - what
- id: minttx
  tx: '0x296abf7d283f92abb1eb58e4081b661120266f35d4153b5d5e7a486e07e1ff8b'
  to: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  ok: true
  says: a whitelistMint call that succeeded in January 2023
  for:
  - evidence-3
- id: link
  source: '0xcb323294d1cfb4547126b0e299af2e1fab7f1943'
  file: src/OMNIS.sol
  lines:
  - 420
  - 426
  has: function withdrawLink() public onlyOwner {
  says: the LINK the contract holds is withdrawn only by the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb323294, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OMNIS: mints need an OpenZeppelin ECDSA 4.8.0 signature from one stored signer, no ERC-1271;
    the owner, a live plain account, can replace it with setSignerAddress and raise the caps. LOW to INFORMATIONAL
    migration notice (PQ-17); dormant (sold out at 9,999). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature compares the OZ 4.8.0 ECDSA signer with the stored signerAddress (ecdsa, lib); the owner, a live plain account, can setSignerAddress and raise caps (setter, owner, setmax)"
  claims: "8cd6d53366c2be6822515f10d17a2b60d29b51245b423b1cee31f63e059f753e"
related: []
---

## What happens

OMNIS mints NFTs to buyers who show a signature from one stored signer key, checked with ECDSA. Both sales are sold out at the block (9,999 minted); the owner can raise the caps. If the signer's account takes real code, mints fail until the owner sets a new key.

## Evidence

- [verifySignature](https://etherscan.io/address/0xcb323294d1cfb4547126b0e299af2e1fab7f1943#code) compares the ECDSA-recovered signer of each mint with the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0xcb323294d1cfb4547126b0e299af2e1fab7f1943#code) lets the owner, an account with no code that has sent 86 transactions, replace the key.
- [A whitelist mint](https://etherscan.io/tx/0x296abf7d283f92abb1eb58e4081b661120266f35d4153b5d5e7a486e07e1ff8b) that passed the signature check in January 2023.

## Reviewer notes

### Mechanism

whitelistMint (line 112) and publicMint (line 126) call verifySignature (lines 149-157), which hashes msg.sender and the sale name as an Ethereum signed message, recovers it with OpenZeppelin ECDSA 4.8.0 (ecrecover only, no ERC-1271 path) and requires it to equal signerAddress. signerAddress is 0x60ee5aaa2ef54bef9e85d4a28a26e51af7bb7194, an account with no code and nonce 0 that signs off chain; under EIP-8151 an account with real code recovers nothing, so every mint would revert InvalidSignature. setSignerAddress (lines 333-336, onlyOwner) replaces it; the owner 0x00883841bf81be514027614b072a588baf782c93 has no code and nonce 86. State at the block: saleState is 2 (Public); _currentIndex (slot 0) is 10,000 with start id 1, so 9,999 are minted, above maxSupply - RESERVED_TEAM = 9,700 (publicMint reverts SoldOut, line 131) and whitelistTokens = 9,700 (line 117). The path is dormant; the owner can reopen it with setMaxSupply, setWhitelistTokens and setSaleState. The contract holds about $23 of LINK for VRF fees, which only the owner withdraws (withdrawLink).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifySignature uses OpenZeppelin ECDSA 4.8.0 recover only (OMNIS.sol 149-157, ECDSA.sol 152), so this is not the code-first checker of OpenZeppelin 5.1+.
- Ruled out: a direct path for the same act (PQ-19 step 3): the signer key authorises buyers' mints and has no direct-call equivalent; the owner's reserve() mints without a signature but is capped at 300 and reservedCount is already 300.
- Ruled out: path closed for good: sold out at the block, but the owner is a live account (nonce 86) and setMaxSupply, setWhitelistTokens and setSaleState can reopen the sales, so the card states dormancy instead.
- Ruled out: a break with nobody migrating: recovery goes through ecrecover in a normal call with all gas forwarded (no fixed gas), and the dossier lists no replays; the msg.sender == tx.origin gate on mints is not filed on its own.
- Ruled out: the signer key is unset or already code: signerAddress is set to 0x60ee5aaa2ef54bef9e85d4a28a26e51af7bb7194, which has no code at the block and is the address recovered in 4,617 mints in January 2023.
- Ruled out: proxies or copies: the dossier lists no copies, proxies or dependents; the contract is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
