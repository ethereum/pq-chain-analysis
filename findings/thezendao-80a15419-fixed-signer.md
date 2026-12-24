---
id: thezendao-80a15419-fixed-signer
format: 2
title: Zenverse NFT composing stops if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the compose and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  name: TheZenDao
  code: verified
  code_url: https://etherscan.io/address/0x80a15419a4596f1723c2b416803b9ae7878ed640#code
  copies: 1
  upgradeable: 'no'
  admin: '0x29b7b4b6f5f7196683df1f60a073fbadaf7f4af9'
value:
  usd: 423
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signerAddress account free of real code, or move composing to a contract with a replaceable signer.
evidence_level: source
checks:
- id: compose-src
  source: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  file: contracts/zendao/TheZenDao.sol
  lines:
  - 188
  - 199
  has: if (recoverAddr != signerAddress) revert InvalidSignature(recoverAddr);
  says: compose accepts only a signature recovering signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  file: contracts/zendao/TheZenDao.sol
  line: 126
  has: signerAddress = signer;
  says: the constructor sets signerAddress
  for:
  - action
  - justification
  - what
- id: presale-gate
  source: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  file: contracts/zendao/TheZenDao.sol
  line: 88
  has: if (block.timestamp > publicSaleStartTime) revert PreSaleFinished(block.timestamp);
  says: the signed mints close after publicSaleStartTime
  for:
  - what
- id: pst
  call: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  fn: publicSaleStartTime()(uint256)
  is: 1664373600
  says: the signed mints closed in September 2022
  for:
  - what
- id: signer
  call: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  fn: signerAddress()(address)
  is: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  says: the signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  is: empty
  says: the signer has no code today
  for:
  - action
  - what
- id: owner
  call: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  fn: owner()(address)
  is: '0x29b7b4b6f5f7196683df1f60a073fbadaf7f4af9'
  says: the owner, a plain account
  for:
  - notes
- id: recover-src
  source: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  file: contracts/zendao/TheZenDao.sol
  lines:
  - 290
  - 294
  has: '(bool success, bytes memory data) = receiver.call{value: amount}(new bytes(0));'
  says: the owner sends ETH anywhere
  for:
  - evidence-2
- id: recover-works
  call: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  fn: recover(address,uint256)()
  args:
  - '0x29b7b4b6f5f7196683df1f60a073fbadaf7f4af9'
  - 1000000000000000
  from: '0x29b7b4b6f5f7196683df1f60a073fbadaf7f4af9'
  is: ''
  says: a simulated recover from the owner succeeds
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  is: 1166650000000000
  says: the contract holds about 0.00117 ETH
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  is: 233280000000000000
  says: the held token is 0.23328 WETH
  for:
  - justification
- id: no-erc20-transfer
  bytecode: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  has: a9059cbb
  absent: true
  says: the code never calls ERC-20 transfer
  for:
  - justification
- id: "who-sends"
  source: "0x80a15419a4596f1723c2b416803b9ae7878ed640"
  file: "contracts/zendao/TheZenDao.sol"
  line: 196
  has: "address recoverAddr = keccak256(abi.encodePacked(msg.sender, tokenA, tokenB, cType))"
  says: "the signed hash names the sender of compose: the holder sends it"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x80a15419a4596f1723c2b416803b9ae7878ed640"
  file: "contracts/zendao/TheZenDao.sol"
  line: 290
  has: "function recover(address receiver, uint256 amount) external onlyOwner {"
  says: "only the owner moves ETH out; no function lets holders take back anything"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-80a15419-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Zen DAO: composing two NFTs needs a signer set only in the constructor; signed mints closed
    in 2022; the held 0.23328 WETH is stuck already (no function moves an ERC-20 out), and the owner recovers only
    the 0.00117 ETH: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s objection (the WETH,
    whose) was applied by the author; a second round agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders send the key's signature and lose composing; signerAddress is constructor-set; they cannot make the key vouch"
  claims: "6990f42f4601f32970a65dde21bee0119d678ce9e35c80a95078f1546177c3fa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders send the key's signature and lose composing; signerAddress is constructor-set; they cannot make the key vouch"
  claims: "266e427499588433e598ac00d0ea32540ce908fefa3f1d925ab70a5a2ab44910"
related: []
---

## What happens

Zenverse burns two NFTs and mints one in compose only with an ECDSA signature of signerAddress, which only the constructor sets. If its account takes real code, holders lose composing and cannot make it vouch; an EIP-7702 delegation keeps working. The free mint and presale closed in 2022.

## Evidence

- [compose](https://etherscan.io/address/0x80a15419a4596f1723c2b416803b9ae7878ed640#code) has no time gate and requires the recovered address to equal signerAddress.
- [recover](https://etherscan.io/address/0x80a15419a4596f1723c2b416803b9ae7878ed640#code) lets the owner send the contract's ETH anywhere with a full-gas call.

## Reviewer notes

### Mechanism

compose (lines 188-222) recovers keccak(msg.sender, tokenA, tokenB, cType) with OpenZeppelin ECDSA and reverts unless it equals signerAddress (line 199); it has no time gate. signerAddress is written only in the constructor (line 126). freeMint and preSale use the same signer but are behind onPreSale, which reverts after publicSaleStartTime (1664373600, September 2022). publicSale needs no signature. The owner (a plain account) withdraws ETH with recover or distribute. Amended text: holders send the key's signature and lose the compose when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a signer with code: compose recovers with ECDSA only (lines 196-199).
- Ruled out: a direct path to compose without the signature: none in the source.
- Ruled out: funds locked by the change: the owner recovers the 0.00117 ETH (simulated recover succeeds); the 0.23328 WETH has no exit in the code, so it is stuck regardless of EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
