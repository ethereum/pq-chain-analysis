---
id: hypedhuskymetacitynft-e6809a19-fixed-signer
format: 2
title: Presale mints stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Live at the block: presales are open at stage 2, and nothing here can replace the signer key.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  name: HypedHuskyMetaCityNFT
  code: verified
  code_url: https://etherscan.io/address/0xe6809a19a5fff92f3dda39524af80f0a309dae85#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2cd64dabee1428e3595056dbbbc2a59192c1f535'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code; this contract cannot change its signer, so a new deployment is
  the way to change it.
evidence_level: source
checks:
- id: src-decl
  source: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  file: HypedHuskyMetaCityNFT.sol
  line: 1024
  has: address private signerAddress = 0x22A19Fd9F3a29Fe8260F88C46dB04941Fa0615C9;
  says: the key is a private variable, set once to 0x22A1... where it is declared
  for:
  - evidence-1
  - justification
  - what
- id: src-compare
  source: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  file: HypedHuskyMetaCityNFT.sol
  line: 1252
  has: return (recoverSigner(message, sig) == signerAddress);
  says: a signature passes only when the recovered address equals the key
  for:
  - evidence-1
  - what
- id: src-recover
  source: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  file: HypedHuskyMetaCityNFT.sol
  line: 1247
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
- id: src-presale-stage
  source: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  file: HypedHuskyMetaCityNFT.sol
  line: 1277
  has: require(salesStage == 1 || salesStage == 2, "Presales is closed");
  says: presales run only at stage 1 or 2
  for:
  - justification
- id: src-presale-check
  source: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  file: HypedHuskyMetaCityNFT.sol
  line: 1286
  has: require(isValidData(addressToString(msg.sender), _sig), addressToString(msg.sender));
  says: a presale mint requires the key's signature over the buyer's address
  for:
  - what
- id: src-presale-mint
  source: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  file: HypedHuskyMetaCityNFT.sol
  line: 1301
  has: _mint(_initialOwner, _id, 1, _data);
  says: the presale mints only after the signature check
  for:
  - what
- id: src-custom-check
  source: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  file: HypedHuskyMetaCityNFT.sol
  line: 1348
  has: require(isValidData(data, _sig), "Invalid Signature");
  says: a custom sale requires the key's signature over the item's data and price
  for:
  - what
- id: no-set-1
  selector: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  fn: setSignerAddress(address)
  absent: true
  says: the code has no setSignerAddress(address)
  for:
  - action
  - justification
  - what
- id: no-set-2
  selector: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-1
  selector: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-2
  selector: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall(address,bytes)
  for:
  - action
  - justification
  - what
- id: slot-key
  storage: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  slot: 15
  is: '0x00000000000000000000000222a19fd9f3a29fe8260f88c46db04941fa0615c9'
  says: slot 15 holds the key in its low 20 bytes; the sales stage (2) shares the slot above it
  for:
  - action
  - what
- id: signer-code
  code: '0x22a19fd9f3a29fe8260f88c46db04941fa0615c9'
  is: empty
  says: the key's account has no code at the block, so its signatures count today
  for:
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x22a19fd9f3a29fe8260f88c46db04941fa0615c9'
  is: 0
  says: the key's account has sent no transaction at the block
  for:
  - evidence-2
- id: stage
  call: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  fn: salesStage()(uint16)
  is: 2
  says: the sale is at stage 2 at the block, so presales are open
  for:
  - evidence-3
  - justification
- id: sold
  call: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  fn: sold()(uint256)
  is: 524
  says: 524 tokens had been sold by the block
  for:
  - evidence-3
- id: custom-revert
  call: '0xe6809a19a5fff92f3dda39524af80f0a309dae85'
  fn: CustomizedSales(address,uint256,string,bytes,bytes,uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - x
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  - '0'
  reverts_with: Invalid Signature
  says: at the block a custom sale with a zero signature reverts at the signature check, so the path is open with
    no stage check before it
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e6809a19, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HypedHuskyMetaCityNFT (verified, not a proxy): presales and CustomizedSales check an ECDSA signature
    against signerAddress set only at declaration (line 1024, read at line 1252); no setter, no upgrade, no ERC-1271.
    At the block stage is 2, 524 of 9,000 sold, the signer has no code and nonce 0, and the contract holds no ETH.
    Buyers submit vouchers and cannot make the key''s account vouch: unfixed third-party, INFORMATIONAL, impact
    liveness. Refuter agreed with non-blocking notes; settled kept unchanged.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: presales and custom sales check an ECDSA signature against signerAddress set only at declaration with no setter or upgrade; buyers submit the voucher and cannot make the key's account vouch, so unfixed: third-party is right; stage 2 and 524 sold at the block."
  claims: "504e2617df416cf773e1f4d4a01aab6756e3bcee7668619d01b2e84401dc6fa1"
related: []
---

## What happens

Presale and custom mints need a signature from a key set in the code at deployment. Nothing here replaces that key, so once its account takes real code, those sales stop. The sale checks the signature before its first call, so the buyer cannot make the key's account vouch.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xe6809a19a5fff92f3dda39524af80f0a309dae85#code): the key is set in line 1024 and checked in line 1252 of the verified source.
- [The key's account](https://etherscan.io/address/0x22a19fd9f3a29fe8260f88c46db04941fa0615c9): no code and no transaction sent at the block, so its signatures still count today.
- [The contract's reads](https://etherscan.io/address/0xe6809a19a5fff92f3dda39524af80f0a309dae85#readContract): presales are open at stage 2, with 524 sold by the block.

## Reviewer notes

### Mechanism

presales (lines 1271-1307) requires salesStage 1 or 2 (line 1277; the stage is 2 at the block), then the price for that stage (lines 1280, 1284), then isValidData(addressToString(msg.sender), _sig) (line 1286). isValidData (lines 1250-1252) recovers the signer with ecrecover (line 1247) and compares it with signerAddress. signerAddress is private and set once where it is declared (line 1024, storage slot 15, read at the block). The name appears only at lines 1024 and 1252. CustomizedSales (lines 1339-1363) checks isValidData(data, _sig) at line 1348 with no stage check before it; a zero 65-byte signature reverts 'Invalid Signature' at the block. Under the study's EIP-8151 text a recovery of an address with real code returns no address, so both checks fail for every buyer once the key's account takes real code. Unfixed, third-party: buyers submit the signer's voucher, and the sale calls nothing on the signer before its check (line 1286; the first call is the mint at line 1301), so a buyer cannot make the key's account vouch, and the signer does not lose. Not a proxy, and no upgrade function (facts; absent selectors). Owner functions: setSalesStage (lines 1365-1369) only moves the stage, setPrice (line 1433), setCompanyWallet (line 1371), setBaseMetadataURI and withdraw never write the key. The signer's account has no code and nonce 0 at the block, so its signatures count today. At the block the stage is 2 and 524 of the 9,000 cap are sold.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Gas: plain ecrecover with no gas amount of its own (line 1247); a fixed gas amount is not the cause.
- Ruled out: ERC-1271: no branch asks a contract signer (lines 1250-1252).
- Ruled out: Vouch: the signature is checked at line 1286, before the first call (the mint at line 1301); the buyer cannot make the key account run code first. Not covered by the amended text (owner ruling, 2026-12-19).
- Ruled out: Setters and upgrades: setSignerAddress, setSigner, upgradeTo and upgradeToAndCall are absent; the key is written only at line 1024.
- Ruled out: Owner: setSalesStage to 3 closes presales and opens publicsales (lines 1310-1337), which takes no signature at a higher price; an owner path, not a way round the key.
- Ruled out: Customized sales: no stage check; no custom token minted yet (_customizedTokenId is 9000), so the path is open but unused.
- Ruled out: Value: 0 ETH at the block (facts); no token balance read, so no whose claim is made.
- Ruled out: Copies: none listed; the dossier has no copies or dependents.
- Ruled out: Signer: no code and nonce 0 at the block, so presumed live; no check shows who holds the key.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
