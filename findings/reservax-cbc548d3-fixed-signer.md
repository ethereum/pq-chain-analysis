---
id: reservax-cbc548d3-fixed-signer
format: 2
title: ReservaX presale signatures stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is fixed at deployment, and buyers cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  name: ReservaX
  code: verified
  code_url: https://etherscan.io/address/0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the presale signer account without real code, or deploy a new contract with a new signer.
evidence_level: source
checks:
- id: entry
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  lines:
  - 1330
  - 1331
  has: external payable whenNotPaused onlyValidAccess(_v, _r, _s) {
  says: earlyPurchase is the presale mint and runs the signature check
  for:
  - evidence-1
  - what
- id: modifier
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  lines:
  - 1324
  - 1326
  has: require(isValidAccessMessage(msg.sender, _v, _r, _s)
  says: the signature check uses the caller's own address
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  line: 1396
  has: bytes32 hash = keccak256(abi.encodePacked(this, _add));
  says: the signed digest binds this contract and the address checked
  for:
  - justification
  - what
- id: recover
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  line: 1397
  has: return signerRole == ecrecover(keccak256(abi.encodePacked(
  says: the recovered address must equal the stored signerRole
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-var
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  line: 1275
  has: address public signerRole;
  says: the trusted signer is a state variable of the contract
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-ctor
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  line: 1313
  has: signerRole = _signerRole;
  says: the constructor sets the signer key once at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: window
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  line: 1332
  has: 'require(block.timestamp >= preSaleWindowOpens && block.timestamp <= preSaleWindowCloses, "Early access:
    window closed.");'
  says: earlyPurchase requires the presale window to be open
  for:
  - what
- id: setter
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  lines:
  - 1359
  - 1365
  has: function setWindows(uint256 _preSaleWindowOpens, uint256 _preSaleWindowCloses, uint256 _publicWindowOpens,
    uint256 _publicWindowCloses) external onlyOwner {
  says: setWindows, only the owner, rewrites the presale and public windows
  for:
  - evidence-2
  - what
- id: purchase-origin
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  lines:
  - 1349
  - 1350
  has: require(msg.sender == tx.origin, "No transaction from smart contracts!");
  says: the mint requires the caller to be the transaction sender
  for:
  - notes
- id: public-window
  source: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  file: ReservaX.sol
  line: 1341
  has: 'require(block.timestamp >= publicWindowOpens && block.timestamp <= publicWindowCloses, "Public access: window
    closed.");'
  says: publicPurchase requires its own public window to be open
  for:
  - notes
- id: signer
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: signerRole()(address)
  is: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  says: the signer key the contract checks at the block
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0xa65aae78edef916d4102ba7b5672068c0d35fbff'
  is: 430
  says: the signer account has sent transactions
  for:
  - notes
- id: owner
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: owner()(address)
  is: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
  says: the owner that can call setWindows at the block
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
  is: 452
  says: the owner account has sent transactions
  for:
  - evidence-2
  - what
- id: setwindows-owner
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: setWindows(uint256,uint256,uint256,uint256)()
  args:
  - 1644514598
  - 1651358231
  - 1644514598
  - 1648676146
  from: '0xca9a636963ba3a2928dd93110bad5fce1f652a3b'
  is: 0x
  says: the owner's setWindows call succeeds at the block
  for:
  - evidence-2
  - what
- id: setwindows-other
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: setWindows(uint256,uint256,uint256,uint256)()
  args:
  - 1644514598
  - 1651358231
  - 1644514598
  - 1648676146
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner cannot call setWindows
  for:
  - notes
- id: paused
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: closes
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: preSaleWindowCloses()(uint256)
  is: 1651358231
  says: the presale window closes at timestamp 1651358231
  for:
  - evidence-3
  - what
- id: opens
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: preSaleWindowOpens()(uint256)
  is: 1644514598
  says: the presale window opens at timestamp 1644514598
  for:
  - evidence-3
- id: pubcloses
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: publicWindowCloses()(uint256)
  is: 1648676146
  says: the public sale window closes at timestamp 1648676146
  for:
  - notes
- id: clock
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block timestamp is 1794969479, 18 November 2026
  for:
  - evidence-3
  - what
- id: no1271
  selector: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text makes ecrecover return nothing for real code and lets only the account's code vouch
  for:
  - justification
  - what
- id: supply
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: 1
  says: token id 0 has one minted token at the block
  for:
  - notes
- id: cap
  call: '0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23'
  fn: maxSupplyEach(uint256)(uint8)
  args:
  - 0
  is: 81
  says: token id 0's cap is 81, so room remains
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cbc548d3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ReservaX presale 0xcbc548d3: earlyPurchase checks an ECDSA signature against the signerRole fixed
    in the constructor (no setter, no upgrade), with the digest binding msg.sender as _add. The presale is dormant
    at the block (preSaleWindowCloses 2022-04-30 passed, paused false) and the live owner EOA can call onlyOwner
    setWindows to reopen it. Migration notice (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party): if the
    signer''s account takes real code, buyers who submit its signature lose the purchase while the signer loses
    nothing; the digest binds msg.sender so the signer cannot send the call and vouch for it. Fix: deploy a new
    sale with a replaceable signer, or keep the signer account free of real code, before it takes real code. Author
    and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: earlyPurchase recovers ecrecover over a digest binding msg.sender to the constructor-fixed signer, window closed but owner setWindows reopens; buyers lose, third-party"
  claims: "0909bd942cdadaca3628fbf1fd8a0402bcb2baee320bf4de57a4219fdfca27f2"
related: []
---

## What happens

ReservaX presale mints trust a signer key fixed at deployment; the signed message binds the buyer. If that account takes real code, buyers cannot mint early; warming does not help, and the signer cannot vouch by sending the call itself. The presale window is closed; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23#code) recovers the presale signature with ECDSA and requires the signerRole set only in the constructor.
- The [signer account](https://etherscan.io/address/0xA65aae78EdEF916d4102BA7b5672068C0D35fbff) has no code at the block, and the [owner](https://etherscan.io/address/0xCa9A636963ba3A2928dD93110bAD5FCE1F652a3b) can reopen the presale window with setWindows.
- The [presale window](https://etherscan.io/address/0xcbc548d3a0987f0d5e3385c4c11394a7a5117a23#code) ended on 30 April 2022, before the block's timestamp of 18 November 2026.

## Reviewer notes

### Mechanism

ReservaX is an ERC-1155 contract, not a proxy and not upgradeable. earlyPurchase (lines 1330-1337) is the presale mint: it runs onlyValidAccess (lines 1324-1327), which requires isValidAccessMessage(msg.sender, _v, _r, _s). That function (lines 1395-1398) hashes keccak256(abi.encodePacked(this, _add)) with _add = msg.sender, prefixes the signed-message header, recovers with ecrecover and compares with signerRole (line 1397). signerRole is declared at line 1275 and assigned only in the constructor (line 1313); no function writes it, so the key is fixed at deployment. The digest binds the contract and the buyer, so the signer cannot send a buyer's call; _purchase requires msg.sender == tx.origin (line 1350). At the block: paused() is false; signerRole() is 0xA65aae78EdEF916d4102BA7b5672068C0D35fbff (no code, nonce 430); preSaleWindowCloses is 1651358231 and the block timestamp 1794969479, so earlyPurchase reverts at the window check (line 1332). The owner 0xCa9A636963ba3A2928dD93110bAD5FCE1F652a3b (no code, nonce 452) can reopen the window with setWindows (lines 1359-1365, onlyOwner). Under EIP-8151 real code at the signer makes ecrecover return nothing, so the comparison fails; warming does not help (the recovery is empty, not out of gas); only the signer's own code can vouch and it cannot send the buyer's call, so unfixed: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent, and isValidAccessMessage calls ecrecover only (line 1397).
- Ruled out: a setter: signerRole occurs only at lines 1275, 1313 and 1397; no function writes it, and the contract is not upgradeable, so only a new deployment replaces it.
- Ruled out: a key already unusable: signerRole() at the block is 0xA65a...fbff with no code and nonce 430, so it is presumed live.
- Ruled out: a rated issue: ecrecover forwards all gas, the signature is checked in the same call that uses it, and the dossier lists no replays.
- Ruled out: a closed path: preSaleWindowCloses 1651358231 is before the block timestamp 1794969479, but setWindows (onlyOwner, lines 1359-1365) can reopen it; the owner (no code, nonce 452) is live, so the path is dormant.
- Ruled out: the owner as signer: owner() 0xCa9A...a3b is never compared with the recovered address; the signer is signerRole 0xA65a...fbff.
- Ruled out: a direct presale call: earlyPurchase always runs onlyValidAccess; publicPurchase (lines 1340-1346) is the separate public sale, also closed.
- Ruled out: the signer's own transaction: the digest binds _add = msg.sender (line 1396), so the signer cannot send a buyer's call; _purchase needs msg.sender == tx.origin (line 1350).
- Ruled out: other copies: none in the dossier (copies = 1); this card covers this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
