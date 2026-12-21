---
id: metabillionaire-c6c817cd-rotate-signer-before-migrating
format: 2
title: MetaBillionaire presale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the presale is sold out and the owner can replace the
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  name: MetaBillionaire
  code: verified
  code_url: https://etherscan.io/address/0xc6c817cd60e17fed0af2a759624e02dd6c812e64#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77730563f9014cf782cfcf8ae2a0fed111cb7419'
value:
  usd: 161
  whose: operator
  basis: held
activity:
  txs_90d: 65
impact: liveness
action: Check the signer has no real code, or replace it with setSignerAddress, before reopening the presale.
evidence_level: source
checks:
- id: recover
  source: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  file: contracts/MetaBillionaires.sol
  lines:
  - 124
  - 126
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: use
  source: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  file: contracts/MetaBillionaires.sol
  lines:
  - 142
  - 145
  has: verifyAddressSigner(messageHash, signature)
  says: presaleMint requires the signer's signature
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  slot: 18
  is: '0x0000000000000000000000006b666395701e0a98ed59b4053353c4e0e8a3605e'
  says: the stored signer is 0x6b666395701e0a98ed59b4053353c4e0e8a3605e
  for:
  - what
- id: signer-code
  code: '0x6b666395701e0a98ed59b4053353c4e0e8a3605e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: setter
  source: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  file: contracts/MetaBillionaires.sol
  lines:
  - 216
  - 218
  has: function setSignerAddress(address _newAddress) public onlyOwner
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen
  source: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  file: contracts/MetaBillionaires.sol
  lines:
  - 189
  - 191
  has: function setUpPresale() external onlyOwner
  says: the owner can set the workflow back to Presale with no other condition
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  fn: owner()(address)
  is: '0x77730563f9014cf782cfcf8ae2a0fed111cb7419'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x77730563f9014cf782cfcf8ae2a0fed111cb7419'
  is: 78
  says: the owner has sent 78 transactions, so its key is live
  for:
  - justification
  - what
- id: workflow
  call: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  fn: workflow()(uint8)
  is: 3
  says: the workflow is 3, SoldOut, so presaleMint reverts at the block
  for:
  - justification
  - what
- id: soldout
  source: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  file: contracts/MetaBillionaires.sol
  lines:
  - 32
  - 38
  has: SoldOut,
  says: workflow value 3 is SoldOut (Before, Presale, Sale, SoldOut, Reveal)
  for:
  - what
- id: supply
  call: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  fn: totalSupply()(uint256)
  is: 7777
  says: all 7,777 tokens of the cap are minted
  for:
  - what
- id: splitter
  source: '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  file: contracts/MetaBillionaires.sol
  line: 72
  has: PaymentSplitter(team_, teamShares_)
  says: the ETH the contract holds is split among the team's payees
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6c817cd60e17fed0af2a759624e02dd6c812e64'
  is: 81550701153257366
  says: the contract holds about 0.0816 ETH for its payees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6c817cd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MetaBillionaire (verified): presale mints need a signature from one stored signer (no code, never
    sent a tx). Dormant: sold out, and the live owner (78 txs) can reopen with setUpPresale (one more mint possible)
    and replace the signer. 0.0816 ETH goes to payees (operator). PQ-17, INFORMATIONAL. Refuter agreed; no correction
    by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MetaBillionaire (verified): presale mints need a signature from one stored signer (no code, never sent a tx). Dormant: sold out, and the live owner (78 txs) can reopen with setUpPresale (one more m..."
  claims: "45075def108a3bca5734424b1696ee2f67ab3d16a04d5128f9a2dfe359ccf549"
related: []
---

## What happens

Presale mints of this NFT need a signature from one stored signer key, checked with ECDSA only. It is sold out, so the presale is closed; the owner can reopen it and replace the signer. If the signer's account takes real code, presale signatures stop counting; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xc6c817cd60e17fed0af2a759624e02dd6c812e64#code) recovers the presale signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x77730563f9014cf782cfcf8ae2a0fed111cb7419) can replace the signer with setSignerAddress and reopen the presale with setUpPresale.

## Reviewer notes

### Mechanism

presaleMint (lines 133-152) requires workflow == Presale, one mint per wallet, messageHash == keccak256(abi.encode(msg.sender)), and verifyAddressSigner (lines 119-127), which compares the stored signerAddress (slot 18, 0x6b66...605e) with ECDSA recover of the eth-signed hash. There is no ERC-1271 path. setSignerAddress (lines 216-219, onlyOwner) replaces the key. At the block workflow is 3 (SoldOut) and totalSupply is 7,777, the cap, so the presale is dormant. setUpPresale (lines 189-191, onlyOwner) sets workflow to Presale with no other guard, so the owner, an account without code that has sent 78 transactions, can reopen it. After a reopening, presaleMint mints the token id of its counter (slot 17, 1,067), which does not exist yet, then 1,068, which exists, so at most one more presale mint could succeed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifyAddressSigner has none (lines 119-127).
- Ruled out: the key unset or already a contract: slot 18 holds 0x6b666395701e0a98ed59b4053353c4e0e8a3605e, an account with no code and nonce 0.
- Ruled out: the path closed for good: setUpPresale lets the live owner reopen the presale; gift and publicSaleMint are capped at 7,777 and need no signature.
- Ruled out: a failure with nobody migrating: the recovery goes through the ECDSA library with all gas, and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
