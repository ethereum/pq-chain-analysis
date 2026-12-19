---
id: gen2sales-17cbabee-rotate-signer-before-migrating
format: 2
title: Godjira Gen 2 whitelist sales stop if the signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  name: Gen2Sales
  code: verified
  code_url: https://etherscan.io/address/0x17cbabee420494ad46bb53618793aad0a7fdcdd5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b0c7fb36ccf7bb203e5126b2192371af91831bf'
value:
  usd: 715
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with modifySigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  file: Gen2Sales.sol
  line: 449
  has: return ECDSA.recover(digest, list.signature);
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp-private
  source: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  file: Gen2Sales.sol
  line: 791
  has: require(getSigner(whitelist) == designatedSigner, "Invalid signature");
  says: privateSale requires the recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: cmp-white
  source: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  file: Gen2Sales.sol
  line: 804
  has: require(getSigner(whitelist) == designatedSigner,"Invalid signature");
  says: whitelistSale requires the recovered address to be the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  file: Gen2Sales.sol
  lines:
  - 873
  - 874
  has: designatedSigner = _signer;
  says: modifySigner, owner only, replaces the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  fn: owner()(address)
  is: '0x3b0c7fb36ccf7bb203e5126b2192371af91831bf'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-eoa
  nonce: '0x3b0c7fb36ccf7bb203e5126b2192371af91831bf'
  min: 247
  says: the owner is a live account that has sent 247 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  slot: '0x4'
  is: '0x0000000000000000000000002141fc90f4d8114e8778447d7c19b5992f6a0611'
  says: the stored signer key at the block
  for:
  - evidence-1
- id: signer-code
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the signer's account has no code, so it signs today
  for:
  - notes
- id: gname
  call: '0xedc3ad89f7b0963fe23d714b34185713706b815b'
  fn: name()(string)
  is: Project Godjira Generation 2
  says: the token this contract sells is Godjira Generation 2
  for:
  - what
- id: wtime-src
  source: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  file: Gen2Sales.sol
  line: 808
  has: block.timestamp < WHITELIST_TIME + 1 days
  says: the whitelist sale is open for one day from WHITELIST_TIME
  for:
  - what
- id: wtime
  call: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  fn: WHITELIST_TIME()(uint256)
  is: '1646881200'
  says: the whitelist window started 2022-03-10 and ended 2022-03-11
  for:
  - what
- id: ptracker
  call: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  fn: privateSaleTracker()(uint16)
  is: '440'
  says: the next private-sale token is 440
  for:
  - what
- id: pxfer
  source: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  file: Gen2Sales.sol
  line: 799
  has: Godjira2.safeTransferFrom(CORE_TEAM_ADDRESS, msg.sender, privateSaleTracker);
  says: a private sale hands out the next token from the seller's address
  for:
  - what
- id: core
  storage: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  slot: '0x3'
  is: '0x000000000000000000000000c79b099e83f6ecc8242f93d35782562b42c459f3'
  says: the seller's address (CORE_TEAM_ADDRESS)
  for:
  - what
- id: owner440
  call: '0xedc3ad89f7b0963fe23d714b34185713706b815b'
  fn: ownerOf(uint256)(address)
  args:
  - '440'
  is: '0x959cBbCb54DDA0290ED8e245103A96ecBB532090'
  says: token 440 is held by another address than the seller's
  for:
  - what
- id: withdraw
  source: '0x17cbabee420494ad46bb53618793aad0a7fdcdd5'
  file: Gen2Sales.sol
  lines:
  - 857
  - 858
  has: payable(msg.sender).transfer(address(this).balance);
  says: withdraw, owner only, sends the whole balance to the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17cbabee, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Godjira''s Gen2Sales (verified): whitelist and private sales need an ECDSA signature recovering
    the stored designatedSigner (no ERC-1271), and the owner, a live account with no code, can replace it with modifySigner.
    A signer that takes real code stops these sales until then: a migration notice (PQ-17), re-rated from the old
    LOW to INFORMATIONAL, impact liveness. Dormant: the whitelist window ended in March 2022 and the next private
    token is not the seller''s, but the owner can move the window and nothing is paused. The 0.396 ETH is sale proceeds
    (operator). The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateSale/whitelistSale need ECDSA.recover (449) to equal designatedSigner (791, 804); modifySigner (873) is onlyOwner, the owner is a live EOA; dormancy matches WHITELIST_TIME and owner440"
  claims: "7e198e49f1f87ecfe15bd1c087e1074c9c3b6fa85b8ead7ed0fbcf3ed6cc7fd6"
related: []
---

## What happens

This sale gives Godjira NFTs to buyers who show a signature by a stored signer key. If that key's account takes real code, these sales stop until the owner sets a new one. Both sales are dormant: the whitelist window ended in March 2022, and the next private token is not the seller's.

## Evidence

- [privateSale and whitelistSale](https://etherscan.io/address/0x17cbabee420494ad46bb53618793aad0a7fdcdd5#code) accept a buyer only with an ECDSA signature by the stored signer key.
- The [owner](https://etherscan.io/address/0x3b0c7fb36ccf7bb203e5126b2192371af91831bf) can replace the signer key with modifySigner.

## Reviewer notes

### Mechanism

privateSale (lines 790-801) and whitelistSale (803-815) call getSigner, which recovers an EIP-712 signature over (whiteListAddress, isPrivateListed) with ECDSA.recover (line 449), and require the result to equal designatedSigner (lines 791, 804). designatedSigner is storage slot 4, 0x2141...0611 at the block, an account with no code (nonce 9), so it signs today. modifySigner (873-875) is onlyOwner; the owner 0x3b0c...31bf is an account with no code and nonce 247. If the signer's account takes real code, recover returns nothing and both sales revert until the owner sets a new key; an EIP-7702 delegation keeps recovering. State at the block: not paused; the whitelist window (WHITELIST_TIME to one day later) ended 2022-03-11; the private sale has no end time but hands out token privateSaleTracker (440) from CORE_TEAM_ADDRESS (0xc79b...59f3), and token 440 is held by 0x959c...2090, so a private sale reverts today. The owner can reopen both with modifyWhitelistTime, modifyCoreTeamAddress and modifyGodjira2. The 0.396 ETH held is sale proceeds that withdraw (onlyOwner) sends to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: getSigner uses ECDSA.recover only (line 449) and compares with one stored address.
- Ruled out: a direct path for whitelisted buyers: genesisSale, genesisClaim and privateSalesClaim serve holders of Godjira tokens, a different eligibility; no function sells to a whitelisted buyer without the signature.
- Ruled out: the path closed for good: the owner is a live account with no code and can reset the window, the token and its source.
- Ruled out: a break with nobody migrating: the recovery uses the ecrecover builtin, which forwards all gas; the dossier lists no replays and no fixed gas.
- Ruled out: copies: the dossier lists none; the contract is not a proxy and not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
