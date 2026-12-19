---
id: mspuiyiovercome-41ed66a4-rotate-signer-before-migrating
format: 2
title: NFT presale passes stop counting if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code; the owner, a live key, can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  name: MsPuiYiOvercome
  code: verified
  code_url: https://etherscan.io/address/0x41ed66a475244f713bb4c7468420bdcc8a917afb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
value:
  usd: 199
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new whitelistSigner before moving the signer's account to real code, or before reopening the presale.
evidence_level: source
checks:
- id: recover
  source: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  file: project:/contracts/Whitelist.sol
  line: 46
  has: return ECDSA.recover(digest, _signature);
  says: the pass signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  file: project:/contracts/Whitelist.sol
  lines:
  - 19
  - 23
  has: getSigner(_buyer, _stageId, _nonce, _signature) ==
  says: the recovered address must equal the stored whitelistSigner
  for:
  - evidence-1
  - what
- id: setter
  source: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  file: project:/contracts/Whitelist.sol
  lines:
  - 31
  - 33
  has: function setWhitelistSigner(address _address) external onlyOwner {
  says: the owner replaces the whitelist signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  file: project:/contracts/MsPuiYiOvercome.sol
  lines:
  - 61
  - 62
  has: isSenderWhitelisted(_buyer, _stageId, _nonce, _signature)
  says: the presale mint path requires the whitelist pass
  for:
  - what
- id: public
  source: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  file: project:/contracts/MsPuiYiOvercome.sol
  lines:
  - 80
  - 85
  has: isSaleActive(3)
  says: the public mint is gated only by the stage 3 sale window, with no signature
  for:
  - evidence-2
- id: settime
  source: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  file: project:/contracts/SaleActivation.sol
  lines:
  - 32
  - 36
  has: external onlyOwner {
  says: the owner can set a sale stage's start and end time again
  for:
  - action
  - what
- id: withdraw
  source: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  file: project:/contracts/Withdrawable.sol
  lines:
  - 9
  - 11
  has: payable(msg.sender).transfer(address(this).balance);
  says: the owner withdraws the mint proceeds
  for:
  - whose
- id: no1271
  bytecode: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: owner
  call: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  fn: owner()(address)
  is: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  fn: whitelistSigner()(address)
  is: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
  says: the whitelist signer at the block is the owner's account
  for:
  - evidence-2
- id: signercode
  code: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
  is: empty
  says: the signer and owner account has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x2410e7f2eeace425bda7fc83984f902f1cf132a3'
  is: 21
  says: the owner account has sent 21 transactions, so it is a live key
  for:
  - justification
- id: s1end
  call: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  fn: stageIdToSaleEndTime(uint256)(uint256)
  args:
  - 1
  is: 1675688400
  says: the presale ended at 1675688400, 2023-02-06
  for:
  - what
- id: s1off
  call: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  fn: isSaleActivated(uint256)(bool)
  args:
  - 1
  is: false
  says: the presale is not active at the block
  for:
  - what
- id: s3on
  call: '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  fn: isSaleActivated(uint256)(bool)
  args:
  - 3
  is: true
  says: the public sale is active at the block
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41ed66a475244f713bb4c7468420bdcc8a917afb'
  is: '110000000000000000'
  says: the contract holds 0.11 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41ed66a4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MSPuiYiOvercome: presale mints need a pass signed by the stored whitelistSigner (ECDSA only),
    which is the owner''s live account and replaceable by it. The presale ended in Feb 2023 but the owner can reopen
    it with setSaleTime; the public sale needs no pass. INFORMATIONAL PQ-17 migration notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale pass is ECDSA-only against stored whitelistSigner (Whitelist.sol:19-23,46), owner-replaceable (31-33), presale reopenable by setSaleTime; no 1271; node checks all ok"
  claims: "ab129f87c5153a0b45d0b27758f0d179078adf4bfb89a2acb343bcab1de3ba6e"
related: []
---

## What happens

Presale mints need a pass signed by the stored whitelist signer, checked with ECDSA only. If that account takes real code, passes fail until the owner sets a new signer; an EIP-7702 delegation keeps working. The presale ended in February 2023; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x41ed66a475244f713bb4c7468420bdcc8a917afb#code) recovers the pass with ECDSA, compares it with whitelistSigner, and lets the owner replace it.
- The [owner](https://etherscan.io/address/0x2410e7f2eeace425bda7fc83984f902f1cf132a3) is also the signer, with no real code; the public sale, which needs no pass, is open.

## Reviewer notes

### Mechanism

preSaleMint1 and preSaleMintOnBehalf1 call _preSaleMint, whose modifier isSenderWhitelisted (Whitelist) requires getSigner(buyer, stageId, nonce, signature) to equal the stored whitelistSigner. getSigner hashes an EIP-712 Whitelist struct and calls ECDSA.recover; there is no ERC-1271 branch. setWhitelistSigner (onlyOwner) replaces the key. isSaleActive(1) gates the presale on stageIdToSaleStartTime/EndTime, which setSaleTime (onlyOwner) can set again. At the block stage 1 ran from 1675602000 to 1675688400 (February 2023) and is inactive; stage 3, the public sale through publicMint without any signature, is active until 4070880000. owner and whitelistSigner are both 0x2410e7f2...32a3, an account with no code and nonce 21.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b, and getSigner calls only ECDSA.recover.
- Ruled out: path closed for good: presale stage 1 has ended, but setSaleTime (onlyOwner) can reopen it and the owner is an account without code that has sent 21 transactions.
- Ruled out: key state: whitelistSigner is set and its account has no code at the block.
- Ruled out: direct path: publicMint lets buyers mint without a pass while stage 3 is open, but it does not replace the presale pass for a reopened presale; the owner can rotate the signer by a direct call even after migrating.
- Ruled out: the 0.11 ETH held is mint proceeds that withdrawAll sends to the owner by a direct call; no signature is involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
