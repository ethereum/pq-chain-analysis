---
id: unmei-8e9c0748-fixed-signer
format: 2
title: Unmei whitelist mints stop if the signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  name: Unmei
  code: verified
  code_url: https://etherscan.io/address/0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660#code
  copies: 1
  upgradeable: 'no'
  admin: '0x304c4f41752efb88c4fc808bf6fe8960eb41c59d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Open the public sale with setPublicStatus if the whitelist signer's account takes real code; the key has
  no setter.
evidence_level: source
checks:
- id: wl
  source: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  file: src/Unmei.sol
  line: 60
  has: if (hash.toEthSignedMessageHash().recover(signature) != signer) _revert(InvalidSignature.selector);
  says: whitelistMint recovers the signature with ECDSA and requires it to equal signer
  for:
  - evidence-1
  - what
- id: keyfix
  source: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  file: src/Unmei.sol
  line: 25
  has: address public signer = 0xf7D6bAd4f9685d4172CF5e9479fe8EFdC5D842e2;
  says: signer is set in its declaration, at deployment
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  fn: signer()(address)
  is: '0xf7d6bad4f9685d4172cf5e9479fe8efdc5d842e2'
  says: the signer stored at the block
  for:
  - evidence-2
  - what
- id: signercode
  code: '0xf7d6bad4f9685d4172cf5e9479fe8efdc5d842e2'
  is: empty
  says: the signer address has no code at the block
  for:
  - evidence-2
- id: wlon
  call: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  fn: whitelistOn()(bool)
  is: 'true'
  says: the whitelist mint is on
  for:
  - what
- id: pubon
  call: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  fn: publicOn()(bool)
  is: 'false'
  says: the public sale is off
  for:
  - what
- id: setpub
  source: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  file: src/Unmei.sol
  line: 150
  has: function setPublicStatus(bool _publicOn) public onlyOwner {
  says: the owner switches the public sale on or off
  for:
  - action
  - evidence-3
  - justification
- id: mint
  source: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  file: src/Unmei.sol
  line: 43
  has: function mint(uint256 amount) external payable {
  says: mint takes no signature
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  fn: owner()(address)
  is: '0x304c4f41752efb88c4fc808bf6fe8960eb41c59d'
  says: the owner at the block
  for:
  - action
  - evidence-3
- id: nosetter1
  selector: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  fn: setSigner(address)
  absent: true
  says: no setSigner in the runtime code
  for:
  - action
- id: nosetter2
  selector: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  fn: updateSigner(address)
  absent: true
  says: no updateSigner in the runtime code
  for:
  - action
- id: nosetter3
  selector: '0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660'
  fn: changeSigner(address)
  absent: true
  says: no changeSigner in the runtime code
  for:
  - action
- id: "who-sends"
  source: "0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660"
  file: "src/Unmei.sol"
  line: 62
  has: "_mint(msg.sender, amount);"
  says: "whitelistMint acts for its sender: allowlisted buyers send it with the signature"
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
  rating: LOW
reviews:
- who: r-8e9c0748, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unmei whitelist mints stop if the signer''s account moves to real code. Unmei''s whitelist mint
    accepts a signature only from one signer address, set when the contract was deployed. If that signer''s account
    takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. The whitelist is on and the public
    sale is off. Open the public sale with setPublicStatus if the whitelist signer''s account takes real code; the
    key has INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree. Reader (overnight rule): whose
    set to null (no check shows whose money it is).'
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks re-ran ok; the whitelist mint is a refused act on a fixed signer (no setter); the owner can open the public sale, which needs no signature; nothing held."
  claims: "1aec14330c43037e1ead9bff50242078ad3ded80a8d0a6e8addd36f7345bf09a"
related: []
---

## What happens

Unmei's whitelist mint accepts a signature only from one signer address, set when the contract was deployed. If that signer's account takes real code, whitelist mints fail. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working. The whitelist is on and the public sale is off.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660#code) recovers the signature with ECDSA and compares it with signer, set in the same file.
- The signer [address](https://etherscan.io/address/0xf7d6bad4f9685d4172cf5e9479fe8efdc5d842e2) has no code at the block.
- The owner can open the public sale with [setPublicStatus](https://etherscan.io/address/0x8e9c0748e6f15d57cfa79d2a3bed944bf8047660#code); minting then needs no signature.

## Reviewer notes

### Mechanism

whitelistMint (Unmei.sol line 54-65) hashes msg.sender, max and "WL", recovers the signature with ECDSA and reverts with InvalidSignature unless the result equals signer. signer is a public variable initialised in its declaration (line 25); no other statement in Unmei.sol or its inherited ERC721A, Ownable, ERC2981 or OperatorFilterer sources writes it. The two assembly stores (setPrice, setMaxPublicMints) write the compile-time slots of price and maxMintsPublic, not signer. Under EIP-8151 a signer with real code recovers nothing, so every whitelistMint reverts. mint (line 43-51) takes no signature and opens when the owner calls setPublicStatus(true). The contract holds no ETH and no tokens at the block; 197 of 3,333 tokens are minted. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whitelistMint has none (line 60).
- Ruled out: a setter for signer: none in the verified source; the selectors of setSigner, updateSigner and changeSigner are absent from the runtime code.
- Ruled out: an upgrade path: the contract is not a proxy and has no upgrade function.
- Ruled out: a real transaction of this address failing under the change: the dossier lists none; the last recoveries in its table are from 2023 and recover the same signer address.
- Ruled out: the owner closing the path for good: the owner can switch the whitelist and the public sale on and off, so the path is not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
