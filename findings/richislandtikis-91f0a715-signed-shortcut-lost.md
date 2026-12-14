---
id: richislandtikis-91f0a715-signed-shortcut-lost
format: 2
title: 2Rich Island Tikis holders lose relayed transfers if they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed call stops for a holder with real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  name: RichIslandTikis
  code: verified
  code_url: https://etherscan.io/address/0x91f0a715e2aae48afcfe5cada415652881feec94#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d4bc6ea2e35d22e65dfcb09679bad08e8c2a71d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to approve and transfer by direct calls once their accounts take real code; relayed signed
  calls stop.
evidence_level: source
checks:
- id: recover
  source: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  file: RichIslandTikis.sol
  lines:
  - 467
  - 469
  has: ecrecover(
  says: verify() requires the recovered ECDSA signer to equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay-entry
  source: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  file: RichIslandTikis.sol
  lines:
  - 403
  - 409
  has: function executeMetaTransaction(
  says: executeMetaTransaction is public with no modifier
  for:
  - what
- id: relay-call
  source: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  file: RichIslandTikis.sol
  lines:
  - 431
  - 433
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: relay-sender
  source: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  file: RichIslandTikis.sol
  line: 2338
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user in a relayed call, else the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  file: RichIslandTikis.sol
  line: 1528
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the holder as caller
  for:
  - action
  - evidence-2
  - what
- id: approval-all-direct
  source: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  file: RichIslandTikis.sol
  line: 1548
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the caller
  for:
  - action
- id: transfer-direct
  source: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  file: RichIslandTikis.sol
  line: 1567
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved operator as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-scope
  source: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  file: RichIslandTikis.sol
  lines:
  - 813
  - 818
  has: pause or resume the pledge function and the claim function
  says: the pause flag is meant for pledge and claim only
  for:
  - what
- id: paused
  call: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: minted
  call: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  fn: tokenCount()(uint256)
  is: 186
  says: 186 Tikis are minted, held by their owners
  for:
  - what
- id: owner
  call: '0x91f0a715e2aae48afcfe5cada415652881feec94'
  fn: owner()(address)
  is: '0x5d4bc6ea2e35d22e65dfcb09679bad08e8c2a71d'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x5d4bc6ea2e35d22e65dfcb09679bad08e8c2a71d'
  is: 55
  says: the owner is an account that sends transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91f0a715e2aae48afcfe5cada415652881feec94'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: spam-1155
  call: '0xa5d0834cd82db464d6b7c5defef9f537bad3c30a'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x91f0a715e2aae48afcfe5cada415652881feec94'
  - 0
  is: 1
  says: it holds one unsolicited ERC-1155 token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-91f0a715, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RichIslandTikis'' relayed signed call accepts only ECDSA, no ERC-1271; a holder whose account takes
    real code loses it and keeps direct approve and transfer. INFORMATIONAL PQ-19; live (only a per-user nonce guards
    the relay; the pause covers only pledge and claim and is off). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover==user (RichIslandTikis.sol:467-469), no pause on it; approve/transferFrom take _msgSender direct (1528,1567); paused only gates pledge/claim"
  claims: "dac04d8e61b7d585817cf6265227e35d8da3aaaf6eb46f9bb467179aa7f215f5"
related: []
---

## What happens

2Rich Island Tikis is an NFT whose holders approve and transfer by direct calls, or by a relayed call they sign with ECDSA. The relay is live: it has no pause or switch. A holder whose account takes real code loses only the relay; an EIP-7702 delegation keeps it.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x91f0a715e2aae48afcfe5cada415652881feec94#code) runs a call as the user only if ecrecover returns that user.
- [transferFrom and approve](https://etherscan.io/address/0x91f0a715e2aae48afcfe5cada415652881feec94#code) accept the direct caller as the holder, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 403-437) builds a MetaTransaction from the user's nonce, requires verify() (lines 459-476: signer == ecrecover of the EIP-712 hash, no ERC-1271), increments the nonce and calls the contract itself with the user's address appended (line 432). _msgSender (line 2338) returns ContextMixin.msgSender, which reads that appended address when msg.sender is the contract itself, else msg.sender. approve (1528), setApprovalForAll (1548), transferFrom (1567) and safeTransferFrom (1592) authorise _msgSender, so the same acts are open to the holder's direct call. The relay's only guard is the per-user nonce; paused (lines 808-819) guards only pledge and claim. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for that holder only; an EIP-7702 delegation still recovers. State at block 26,438,999: 186 Tikis minted, paused false, owner 0x5d4bc6ea (an account without code, nonce 55).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify has none (lines 459-476); only ECDSA can pass, which keeps the notice.
- Ruled out: pledge and claim by relay: both use msg.sender (lines 858-873, 2264-2279), so a relayed call would act for the contract itself; they are only direct calls and unaffected.
- Ruled out: anything breaking with nobody migrating: the recovery is Solidity's ecrecover, which forwards all gas; the scan lists no replay.
- Ruled out: the owner's functions: onlyOwner checks _msgSender (line 643); the owner is an account without code (nonce 55) and is one more user of the same shortcut.
- Ruled out: holdings: 0 ETH; Etherscan lists no ERC-20 or ERC-721 received and one unsolicited ERC-1155 (0xa5d0834c, id 0, balance 1); the card states no holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
