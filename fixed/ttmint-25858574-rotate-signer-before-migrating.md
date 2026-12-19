---
id: ttmint-25858574-rotate-signer-before-migrating
format: 2
title: Tomodachi NFT whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  name: TTMint
  code: verified
  code_url: https://etherscan.io/address/0x0341439bfb3e567a13b64ea62485862131e469f2#code
  proxy_of: '0x0341439bfb3e567a13b64ea62485862131e469f2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x917508214a243f2a9324fdd5435f94f3c6e6add0'
value:
  usd: 25
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new key with setDesignatedSigner before the designated signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0341439bfb3e567a13b64ea62485862131e469f2'
  file: contracts/TomodachiSigner.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, tomo.signature);
  says: the pass is recovered with OpenZeppelin's ECDSA library, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: cmpwl
  source: '0x0341439bfb3e567a13b64ea62485862131e469f2'
  file: contracts/TomodachiMint.sol
  line: 114
  has: require(getSigner(_whitelist) == designatedSigner, "Invalid Signature");
  says: whiteListMint requires the recovered address to be the stored designatedSigner
  for:
  - evidence-1
  - what
- id: cmprl
  source: '0x0341439bfb3e567a13b64ea62485862131e469f2'
  file: contracts/TomodachiMint.sol
  line: 154
  has: require(getSigner(_whitelist) == designatedSigner, "Invalid Signature");
  says: reserveListMint requires the recovered address to be the stored designatedSigner
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x0341439bfb3e567a13b64ea62485862131e469f2'
  file: contracts/TomodachiMint.sol
  lines:
  - 223
  - 226
  has: function setDesignatedSigner(address _signer) external onlyOwner
  says: the owner can replace the designated signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setcap
  source: '0x0341439bfb3e567a13b64ea62485862131e469f2'
  file: contracts/TomodachiMint.sol
  line: 264
  has: function setWhiteListCap(uint256 amount) external onlyOwner
  says: the owner can raise the whitelist cap
  for:
  - evidence-2
  - what
- id: setstart
  source: '0x0341439bfb3e567a13b64ea62485862131e469f2'
  file: contracts/TomodachiMint.sol
  line: 278
  has: function setWhiteListEndTime(uint256 _time) external onlyOwner
  says: the owner can set a new whitelist end time in the future
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x0341439bfb3e567a13b64ea62485862131e469f2'
  file: contracts/TomodachiMint.sol
  line: 204
  has: treasure.transfer(address(this).balance);
  says: the owner's withdraw sends the whole balance, the mint proceeds, to treasure
  for:
  - whose
- id: signer
  call: '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  fn: designatedSigner()(address)
  is: '0x4BA8BDC825B03A83dF46cff59f18b41dEE84968E'
  says: the stored signer key at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x4ba8bdc825b03a83df46cff59f18b41dee84968e'
  is: empty
  says: the signer account has no code at the block, so it still signs
  for:
  - notes
- id: owner
  call: '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  fn: owner()(address)
  is: '0xb2214885ED093702ea8b39AE4B7c275334372c87'
  says: the owner that can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xb2214885ed093702ea8b39ae4b7c275334372c87'
  min: 208
  says: the owner account has a nonce of 208, a live key
  for:
  - notes
- id: treasure
  call: '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  fn: treasure()(address)
  is: '0xb2214885ED093702ea8b39AE4B7c275334372c87'
  says: the treasure that receives withdrawals is the owner's address
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  is: 14000220000000000
  says: the contract holds 0.014 ETH
  for:
  - whose
- id: wlend
  call: '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  fn: whiteListEndTime()(uint256)
  is: 1650538893
  says: the whitelist sale ended on 21 April 2022
  for:
  - what
- id: rlend
  call: '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  fn: reserveListEndTime()(uint256)
  is: 1650575809
  says: the reserve-list sale ended on 21 April 2022
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time, 18 November 2026, is after both end times
  for:
  - what
- id: minted
  call: '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  fn: whiteListMinted()(uint256)
  is: 10
  says: 10 whitelist mints were made
  for:
  - what
- id: cap
  call: '0x25858574dbbe1ddf31c0358f16c95d9346fcfba8'
  fn: whiteListCap()(uint256)
  is: 10
  says: the whitelist cap is 10, so it is reached
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-25858574, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tomodachi NFT (TTMint proxy, copy of removed implementation 0x0341439b): whitelist and reserve-list
    passes are recovered with OpenZeppelin ECDSA 4.5.0 against designatedSigner, no ERC-1271; the live owner can
    replace it with setDesignatedSigner and reopen the sales. INFORMATIONAL migration notice (PQ-17); dormant (sales
    ended April 2022). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: passes are recovered with OZ 4.5.0 ECDSA and compared with designatedSigner (ecdsa, cmpwl, cmprl, signer); the owner can set a new signer and reopen sales (setsigner, setstart, setcap)"
  claims: "c82d763e40e7a4bf96aa94bf6237d7db4ce79bb55f10e177556e3fc1f01ace34"
related: []
---

## What happens

Tomodachi NFT sells whitelist and reserve-list mints only against a pass signed by one stored key, checked with ECDSA. Both sales closed in April 2022 and the whitelist cap is reached; the owner can reopen them. If the signer's account takes real code, passes fail until the owner sets a new one.

## Evidence

- The [verified source](https://etherscan.io/address/0x0341439bfb3e567a13b64ea62485862131e469f2#code) recovers each pass with ECDSA and requires the stored designatedSigner.
- The [owner](https://etherscan.io/address/0xb2214885ed093702ea8b39ae4b7c275334372c87) can replace the signer with setDesignatedSigner and reset the sale windows and cap.

## Reviewer notes

### Mechanism

The proxy delegates to TTMint. whiteListMint (lines 104-137) and reserveListMint (139-175) call getSigner, which hashes the pass (userAddress, isReserveList) with EIP-712 and calls ECDSAUpgradeable.recover (OpenZeppelin 4.5.0, ecrecover only, no ERC-1271), then require the result to equal designatedSigner. setDesignatedSigner (onlyOwner, lines 223-226) replaces the key. At the block: designatedSigner 0x4ba8...968e (no code, a nonce of 2); owner 0xb221...2c87 (no code, a nonce of 208), which also owns the ProxyAdmin; whiteListEndTime 1650538893 and reserveListEndTime 1650575809 (both 21 April 2022) are past; whiteListMinted 10 equals whiteListCap 10, which also closes reserveListMint. The owner can reopen with setWhiteListStartTime, setWhiteListEndTime, setReserveListEndTime and setWhiteListCap. The ETH held is mint proceeds that withdraw sends to treasure, the owner's address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: the OpenZeppelin 4.5.0 ECDSA library has no ERC-1271 path, and TTMint uses no other checker.
- Ruled out: a direct path for the signer (signed-shortcut): no function lets the designated signer or the owner admit a whitelisted buyer without a pass; ownerMint mints only to the owner and publicMint is open to all.
- Ruled out: a signature rechecked after others relied on it: a buyer pays in the same call that checks the pass, so nothing paid rests on a pass checked later.
- Ruled out: the path closed for good: the windows and the cap are past, but the live owner can reset them with its setters, and can upgrade the proxy.
- Ruled out: a fixed gas amount: the library calls ecrecover with all remaining gas.
- Ruled out: withdraw sends with a 2,300-gas transfer to treasure; if that account takes real code, setTreasure can point it elsewhere. This is not a signature issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
