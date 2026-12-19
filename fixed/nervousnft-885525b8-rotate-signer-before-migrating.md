---
id: nervousnft-885525b8-rotate-signer-before-migrating
format: 2
title: Presale pass signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a pass signer's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  name: NervousNFT
  code: verified
  code_url: https://etherscan.io/address/0x885525b82e8ab86c5f463cef0a4b19a43ef005c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e277821fc0b20acaa6aef935d24211b911b65b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 104
impact: liveness
action: Replace any presale pass signer with setMintPassPresale before that signer's account takes real code.
evidence_level: source
checks:
- id: entry
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: contracts/NervousNFT.sol
  line: 145
  has: function mint(uint256 numTokens, bytes calldata pass)
  says: the only signed entry point takes a pass beside the token count
  for:
  - evidence-1
  - what
- id: gate
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: contracts/NervousNFT.sol
  lines:
  - 333
  - 338
  has: if (block.timestamp < startPublicMintDate) { if (!_checkTimedSigners(PRESALE_PREFIX, to, pass)) {
  says: the pass is checked only while the public sale has not started
  for:
  - evidence-1
  - what
- id: hash
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: '@nervous-net/nervous-contract-kit/src/SignedPass.sol'
  line: 37
  has: return keccak256(abi.encodePacked(prefix, addr));
  says: the signed message binds the presale prefix to the caller's address
  for:
  - evidence-1
  - evidence-3
- id: recover
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: '@nervous-net/nervous-contract-kit/src/SignedPass.sol'
  lines:
  - 40
  - 46
  has: return hash.toEthSignedMessageHash().recover(signedMessage);
  says: the pass is recovered with ECDSA over an eth_sign prefixed hash
  for:
  - evidence-1
  - evidence-3
  - what
- id: no-address
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: '@nervous-net/nervous-contract-kit/src/MultiTimedSignedPasses.sol'
  lines:
  - 44
  - 46
  has: if (signer == address(0)) { return false; }
  says: a recovery that yields no address is refused before any comparison
  for:
  - justification
  - what
- id: compare
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: '@nervous-net/nervous-contract-kit/src/MultiTimedSignedPasses.sol'
  lines:
  - 47
  - 52
  has: if (a.signer == signer && block.timestamp >= a.startTime) { return true; }
  says: the recovered address must equal a stored signer whose start time has passed
  for:
  - evidence-1
  - justification
  - what
- id: store
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: '@nervous-net/nervous-contract-kit/src/MultiTimedSignedPasses.sol'
  line: 30
  has: _timedSigners[index].signer = signer;
  says: the setter writes the stored key that the comparison reads
  for:
  - action
  - evidence-2
  - what
- id: setter
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: contracts/NervousNFT.sol
  lines:
  - 293
  - 298
  has: external onlyOwner { _setTimedSigner(index, signer, startTimestamp);
  says: the owner replaces any of the three keys with setMintPassPresale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer0
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: mintPassPresale(uint256)((address,uint256))
  args:
  - 0
  is:
  - '0x5f1c33e837b55796709971490932c295c89768a5'
  - 1656428400
  says: the first stored signer, with a start time already passed
  for:
  - what
- id: signer1
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: mintPassPresale(uint256)((address,uint256))
  args:
  - 1
  is:
  - '0x0a161b4884fab9a418709711d22047119a6871b6'
  - 1656450000
  says: the second stored signer, with a start time already passed
  for:
  - what
- id: signer2
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: mintPassPresale(uint256)((address,uint256))
  args:
  - 2
  is:
  - '0x67605431f4881ca47fa52ca629586e1b8530797d'
  - 1656486000
  says: the third stored signer, with a start time already passed
  for:
  - what
- id: signer0-code
  code: '0x5f1c33e837b55796709971490932c295c89768a5'
  is: empty
  says: the first signer account has no code at the block
  for:
  - notes
- id: signer1-code
  code: '0x0a161b4884fab9a418709711d22047119a6871b6'
  is: empty
  says: the second signer account has no code at the block
  for:
  - notes
- id: signer2-code
  code: '0x67605431f4881ca47fa52ca629586e1b8530797d'
  is: empty
  says: the third signer account has no code at the block
  for:
  - notes
- id: minting-off
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: mintingEnabled()(bool)
  is: false
  says: minting is switched off at the block
  for:
  - what
- id: sale-started
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: publicSaleHasStarted()(bool)
  is: true
  says: the public sale date is in the past at the block
  for:
  - what
- id: mint-reverts
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: mint(uint256,bytes)
  args:
  - 1
  - 0x
  reverts_with: Minting isn't enabled
  says: a mint with a pass reverts at the block before the pass is read
  for:
  - what
- id: minted
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: totalMinted()(uint256)
  is: 7563
  says: 7,563 tokens are minted at the block
  for:
  - what
- id: cap
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: maxSupply()(uint256)
  is: 10000
  says: the supply cap is 10,000, fixed in the code
  for:
  - what
- id: owner
  call: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  fn: owner()(address)
  is: '0x7e277821fc0b20acaa6aef935d24211b911b65b1'
  says: the owner that can replace the keys and reopen minting
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x7e277821fc0b20acaa6aef935d24211b911b65b1'
  is: 18
  says: 'the owner has sent 18 transactions: a live account'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen-mint
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: contracts/NervousNFT.sol
  line: 301
  has: function toggleMinting() external onlyOwner {
  says: the owner can switch minting back on
  for:
  - evidence-2
  - what
- id: reopen-date
  source: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  file: contracts/NervousNFT.sol
  lines:
  - 278
  - 283
  has: function setPublicMintDate(uint256 _startPublicMintDate) external onlyOwner { startPublicMintDate = _startPublicMintDate;
    }
  says: the owner can move the public sale date and re-arm the pass check
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: tx
  tx: '0x9a41a43dcf504134f39d3a58e3746259813bb2cd2c7378c8ebc0f9ca12cf61ca'
  to: '0x885525b82e8ab86c5f463cef0a4b19a43ef005c5'
  ok: true
  says: a presale mint to this contract succeeded in June 2022
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-885525b8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NervousNFT''s presale mints need a pass signed by one of three stored signers, which setMintPassPresale
    (onlyOwner, owner a live EOA with nonce 18) replaces, so the key holder rotates before its account takes real
    code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). Dormant, not closed: minting is off and the public
    sale date passed, but toggleMinting and setPublicMintDate are onlyOwner and 7,563 of 10,000 are minted. The
    old note had the mechanism wrong (it called the owner the signer); the card names the three timed signers. Refuter
    agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale pass recovers with ECDSA and must be one of three stored signers; setMintPassPresale onlyOwner (owner live, nonce 18); minting off but reopenable, 7,563 of 10,000 minted"
  claims: "aab06b62b16b16e0a19d27af11f2596f8e11d95d1eef5b1a2fa4be6822bcba8b"
related: []
---

## What happens

Presale mints need a pass signed by one of three stored signers, which the owner can replace. A key whose account takes real code is refused under EIP-8151; an EIP-7702 delegation still signs. Minting is off and the public sale has started, so no pass is checked now; the owner can reopen both.

## Evidence

- The [verified source](https://etherscan.io/address/0x885525b82e8ab86c5f463cef0a4b19a43ef005c5#code) recovers each presale pass with ECDSA and accepts it only from one of three stored signers.
- The [owner](https://etherscan.io/address/0x7e277821fc0b20acaa6aef935d24211b911b65b1) can replace any of the three keys, so a signer rotates before its account takes real code.
- A [presale mint](https://etherscan.io/tx/0x9a41a43dcf504134f39d3a58e3746259813bb2cd2c7378c8ebc0f9ca12cf61ca) in 2022 succeeded with a pass signed by one of those keys.

## Reviewer notes

### Mechanism

mint(numTokens, pass) (NervousNFT.sol 145-152) is the only signed path: requireValidMintPass (333-340) calls _checkTimedSigners only while block.timestamp < startPublicMintDate. _checkTimedSigners (MultiTimedSignedPasses.sol 34-54) hashes keccak256(abi.encodePacked("NERVOUS", msg.sender)) (SignedPass.sol 32-38), wraps it as an eth_sign message and recovers it with ECDSA (SignedPass.sol 40-46); the result must equal one of the three _timedSigners[i].signer values whose startTime has passed (47-52), and address(0) returns false first (44-46). setMintPassPresale (NervousNFT.sol 293-299, onlyOwner) writes those keys through _setTimedSigner (24-32). At block 26,438,999 mintingEnabled is false and publicSaleHasStarted() is true (startPublicMintDate 1656529200), so mint reverts before the pass is read; toggleMinting (301-303) and setPublicMintDate (278-283) are onlyOwner and the owner 0x7E277821fC0b20ACaa6AEF935D24211B911B65B1 has no code and nonce 18, so the path is dormant, not closed. 7,563 of 10,000 are minted, so room remains.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the contract never asks a signer's account; it compares the recovered address with the stored signers only (MultiTimedSignedPasses.sol 34-54), so code there that could approve signatures is not consulted.
- Ruled out: Fixed gas: ECDSA.recover is an internal call to the ecrecover builtin, forwarding all gas (SignedPass.sol 40-46); no literal gas amount, and the dossier has no failing replay.
- Ruled out: A signature another party rechecked later: the pass is checked in the same call that mints (NervousNFT.sol 145-152), so it is a notice, not a rated break.
- Ruled out: Closed for good: no. The pass branch is skipped once the public sale has started (333-338) and minting is off (317), but both setters are onlyOwner, the owner is live (no code, nonce 18) and 7,563 of 10,000 are minted.
- Ruled out: A direct path for the same act: the public mint needs no pass once the public sale has started and minting is on; it ends the presale rather than replacing the key.
- Ruled out: Other signature checks: none. The only recover call is SignedPass.sol 40-46, reached only from _checkTimedSigners at NervousNFT.sol 335; crossmint mints use an allowlisted address and a merkle proof, and the magic mints are onlyOwner.
- Ruled out: The example transaction 0x9a41a43dcf504134f39d3a58e3746259813bb2cd2c7378c8ebc0f9ca12cf61ca is evidence of use, not a replay: it carries mint(1, pass) with 0.2 ETH at block 15,040,239 and its pass recovers to 0x5f1C33e837B55796709971490932C295C89768A5, the signer stored at index 0.
- Ruled out: The contract holds no ETH at the block; the pass gates the right to buy at 0.2 ETH each, and nothing is escrowed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
