---
id: knitty-0ef63ff0-rotate-signer-before-migrating
format: 2
title: Knitty whitelist mints stop if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83'
  name: Knitty
  code: verified
  code_url: https://etherscan.io/address/0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a#code
  proxy_of: '0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a'
  copies: 2
  family: 9d3de54cbb866c2f581113ba15638493
  upgradeable: 'yes'
  admin: '0xffe7d4d5ad2297cba8c63c1f7c051697dd3bbb0b'
value:
  usd: 12
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setDesignatedSigner before the current signer account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a'
  file: contracts/utils/WhiteListSigner.sol
  line: 54
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a'
  file: contracts/Knitty.sol
  line: 144
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: WLmint requires the recovered address to equal the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a'
  file: contracts/Knitty.sol
  lines:
  - 230
  - 233
  has: designatedSigner = _signer;
  says: setDesignatedSigner, onlyOwner, replaces the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window
  source: '0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a'
  file: contracts/Knitty.sol
  line: 148
  has: require(block.timestamp > WL.startTime && block.timestamp <= WL.endTime, "WL sale not active");
  says: WLmint only runs inside the whitelist window
  for:
  - what
- id: reopen
  source: '0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a'
  file: contracts/Knitty.sol
  lines:
  - 245
  - 258
  has: WL.endTime = _endTime;
  says: setWLconditions, onlyOwner, sets a new whitelist window and allocation
  for:
  - evidence-2
  - what
- id: setmax
  source: '0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a'
  file: contracts/Knitty.sol
  lines:
  - 235
  - 238
  has: maxSupply = _supply;
  says: setMaxSupply, onlyOwner, raises the supply cap
  for:
  - evidence-2
  - what
- id: release
  source: '0x5ebefbc75dd2bf8d04392d88f53ab45f822bc10a'
  file: '@openzeppelin/contracts-upgradeable/finance/PaymentSplitterUpgradeable.sol'
  line: 150
  has: function release(address payable account) public virtual {
  says: the ETH held is paid out to the payees by share
  for:
  - whose
- id: owner
  call: '0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83'
  fn: owner()(address)
  is: '0xcd613e0fb6411106658479271b5f5af474694b92'
  says: the owner who can replace the signer and reopen the sale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0xcd613e0fb6411106658479271b5f5af474694b92'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xcd613e0fb6411106658479271b5f5af474694b92'
  is: 19
  says: the owner account has sent 19 transactions
  for:
  - what
- id: signer
  call: '0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83'
  fn: designatedSigner()(address)
  is: '0x26e7bcabc0513b910584bcf1651c1ed75fdb8a5e'
  says: the stored signer key
  for:
  - what
- id: signereoa
  code: '0x26e7bcabc0513b910584bcf1651c1ed75fdb8a5e'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: paused
  call: '0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83'
  fn: paused()(bool)
  is: false
  says: the mint functions are not paused
  for:
  - what
- id: wl
  call: '0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83'
  fn: WL()(uint256,uint256,uint256,uint256,uint256)
  is:
  - '1675938000'
  - '1675939200'
  - '5'
  - '2'
  - '1000000000000000'
  says: the whitelist window ended at 1675939200 (2023-02-09)
  for:
  - what
- id: supply
  call: '0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83'
  fn: totalSupply()(uint256)
  is: '10'
  says: 10 tokens are minted
  for:
  - what
- id: maxsupply
  call: '0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83'
  fn: maxSupply()(uint256)
  is: '10'
  says: the supply cap is 10, so the sale is sold out
  for:
  - what
- id: payee
  call: '0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83'
  fn: payee(uint256)(address)
  args:
  - 0
  is: '0x3436b92023eedac679940b148f4b4b40d5198470'
  says: the first payee of the mint proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ef63ff0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Knitty (on-chain name Test-Knitty; verified implementation behind a proxy): WLmint accepts a
    mint only when an ECDSA signature recovers the stored designatedSigner (codeless, 79 txs); no ERC-1271. The
    owner (codeless, 19 txs) replaces it with setDesignatedSigner. The card states the sale is dormant: the window
    ended 2023-02-09 and 10 of 10 are minted, but the owner can reopen it with setWLconditions and setMaxSupply.
    It breaks only if the signer''s holder moves that account to real code: migration notice, LOW to INFORMATIONAL,
    same pattern. whose operator: the 0.006475 ETH held is mint proceeds that release pays to the payees. Refuter
    agreed; no corrections.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WLmint requires ECDSA recover == designatedSigner (Knitty.sol:144, WhiteListSigner.sol:54); owner-only setDesignatedSigner (230-233); dormant by window and supply, reopenable by the live owner"
  claims: "89c3bfcb001c681760af0194872a7d3ec18a1a8364e8bf081da964ce24c7dbea"
related: []
---

## What happens

Whitelist mints need an ECDSA signature from a stored signer key that the owner can replace. The sale is dormant: its window closed in 2023 and supply is sold out, but the live owner can reopen both. If the signer moves to real code, mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [WLmint](https://etherscan.io/address/0x0ef63ff07a8e1cc5358daaf8ce526c2792c1bf83#code) requires the recovered signer to equal designatedSigner.
- The [owner](https://etherscan.io/address/0xcd613e0fb6411106658479271b5f5af474694b92) can replace the signer with setDesignatedSigner and reopen the sale.

## Reviewer notes

### Mechanism

WLmint (Knitty.sol 136-162) is whenNotPaused and checkSupply; it recovers the EIP-712 whitelist signature with ECDSAUpgradeable.recover (WhiteListSigner.sol 54) and requires it to equal designatedSigner (line 144), then checks the WL window (line 148), buy limit and WL.maxAvailable. setDesignatedSigner (230-233, onlyOwner) replaces the key. At the block: not paused; WL window ended 1675939200 (2023-02-09); totalSupply 10 equals maxSupply 10 and ownerReserve is 0, so checkSupply reverts. The owner, an account without code (nonce 19), can reopen with setWLconditions and setMaxSupply. The contract name on chain is Test-Knitty. The proxy is upgradeable through a ProxyAdmin owned by the same account. The ETH held is mint proceeds that PaymentSplitter release pays to payees.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: WLmint compares only the recovered address (line 144); no isValidSignature in the contracts.
- Ruled out: closed for good: the window and supply are spent, but the owner is a live account and setWLconditions and setMaxSupply reopen them.
- Ruled out: a direct path without signature: publicMint needs none but has its own window and the same supply cap; it does not replace the whitelist act.
- Ruled out: nothing breaks by itself: recovery is through the Solidity ecrecover with all gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
