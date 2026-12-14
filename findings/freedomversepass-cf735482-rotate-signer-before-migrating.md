---
id: freedomversepass-cf735482-rotate-signer-before-migrating
format: 2
title: FreedomVersePass signer keys must be rotated before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Two stored signer keys are matched by ECDSA recovery; the owner can replace each of them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  name: FreedomVersePass
  code: verified
  code_url: https://etherscan.io/address/0xcf735482d2de8383f55da8800da3e989f62651c2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe90b1fd2199c7a8d861ac94adef90661b1d2c132'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace a signer key with setFreeSignerAddress or setWhitelistSignerAddress before moving that key's account
  to real code.
evidence_level: source
checks:
- id: name
  source: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  file: contracts/Freedomverse.sol
  line: 9
  has: contract FreedomVersePass is ERC721A, Ownable, ReentrancyGuard {
  says: the contract is named FreedomVersePass
  for:
  - name
  - what
- id: verify
  source: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  file: contracts/Freedomverse.sol
  line: 54
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: a stored signer is compared with the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  file: contracts/Freedomverse.sol
  line: 81
  has: require(verifyAddressSigner(whitelistSignerAddress, messageHash, signature)
  says: mintPresale requires the whitelist signer's signature
  for:
  - what
- id: free
  source: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  file: contracts/Freedomverse.sol
  line: 96
  has: require(verifyAddressSigner(freeSignerAddress, messageHash, signature)
  says: mintFree requires the free signer's signature
  for:
  - what
- id: setfree
  source: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  file: contracts/Freedomverse.sol
  line: 43
  has: function setFreeSignerAddress(address _freeSignerAddress) external onlyOwner {
  says: setFreeSignerAddress is owner-only
  for:
  - action
  - justification
- id: setwl
  source: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  file: contracts/Freedomverse.sol
  line: 48
  has: function setWhitelistSignerAddress(address _whitelistSignerAddress) external onlyOwner {
  says: setWhitelistSignerAddress is owner-only
  for:
  - action
  - justification
- id: ownable
  source: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - justification
- id: owner
  call: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  fn: owner()(address)
  is: '0xe90b1FD2199c7A8D861AC94AdEF90661b1d2C132'
  says: owner() returns this address
  for:
  - action
  - justification
- id: slot15
  storage: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  slot: '0xf'
  is: '0x0000000000000000000000001e2646181a24e2eeef56ad7fa29aaa260d35544c0101'
  says: slot 15 holds the free signer address 0x1e26…544c with the two sale flags
  for:
  - what
- id: slot16
  storage: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  slot: '0x10'
  is: '0x0000000000000000000000004a9db6e418426aaa1c65602df501f4c35559bc3e'
  says: slot 16 holds the whitelist signer address 0x4a9d…bc3e
  for:
  - what
- id: preact
  call: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  fn: preSaleActive()(bool)
  is: true
  says: preSaleActive returns true
  for:
  - what
- id: minted
  call: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  fn: publicAmountMinted()(uint256)
  is: 621
  says: publicAmountMinted returns 621
  for:
  - what
- id: pubamt
  call: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  fn: PUBLIC_AMT()(uint256)
  is: 8838
  says: PUBLIC_AMT returns 8838
  for:
  - what
- id: supply
  call: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  fn: totalSupply()(uint256)
  is: 626
  says: totalSupply returns 626
  for:
  - what
- id: maxamt
  call: '0xcf735482d2de8383f55da8800da3e989f62651c2'
  fn: MAX_AMT()(uint256)
  is: 8888
  says: MAX_AMT returns 8888
  for:
  - what
- id: sigfcode
  code: '0x1e2646181a24e2eeef56ad7fa29aaa260d35544c'
  is: empty
  says: the free signer account has no code
  for:
  - notes
- id: sigwcode
  code: '0x4a9db6e418426aaa1c65602df501f4c35559bc3e'
  is: empty
  says: the whitelist signer account has no code
  for:
  - notes
- id: signonce
  nonce: '0x1e2646181a24e2eeef56ad7fa29aaa260d35544c'
  is: 0
  says: the free signer account has sent no transaction
  for:
  - notes
- id: sigwnonce
  nonce: '0x4a9db6e418426aaa1c65602df501f4c35559bc3e'
  is: 0
  says: the whitelist signer account has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xcf735482, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: both mint functions accept one of two stored signer keys recovered by ECDSA
    only (no ERC-1271 branch); both are open at the block; refuter agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale/mintFree require only preSaleActive (true, read) and room under caps (626<8888, 621<8838); both verify via ecrecover against stored signers (slots 15/16, no code, nonce 0)."
  claims: "db548c7ceeb3ffb7103881d7a6e4888b724f2d3e43cbbe639d97b7395a2ef1aa"
related: []
---

## What happens

FreedomVersePass lets a buyer mint with a signature from one of two stored signer keys, recovered with ECDSA. A signer account that moves to real code stops matching. Both mint functions are open at the block.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xcf735482d2de8383f55da8800da3e989f62651c2#code) compares the stored signer with the ECDSA-recovered address.

## Reviewer notes

### Mechanism

verify shows verifyAddressSigner comparing a stored signer with the recovered address; rec shows the recovery is ecrecover. presale and free show the two signature-gated mint functions reading it. setfree and setwl show owner-only setters; ownable and owner show who the owner is. The guards of both functions: preact (presale flag), minted, pubamt, supply, maxamt are read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify shows only the ECDSA recovery in verifyAddressSigner.
- Ruled out: a closed path: preact, minted, pubamt, supply and maxamt show presale active with room under both caps.
- Ruled out: signer accounts with code: sigfcode and sigwcode show both signers are plain accounts; signonce and sigwnonce show they have sent nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
