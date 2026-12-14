---
id: paw-45ac1e44-signed-shortcut-lost
format: 2
title: PAW NFT holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for a holder whose account takes real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  name: Paw
  code: verified
  code_url: https://etherscan.io/address/0x45ac1e44e84351bf17418e481e52bbac2f08c8b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa15161f087854750e09a7571bbf43361d95ed099'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts take real code to send transfers and approvals directly, not as relayed signed
  calls.
evidence_level: source
checks:
- id: ecdsa
  source: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  file: /Users/macone/Documents/workspace/relipa/paw_crowdsale2/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer ==
  says: verify requires the ECDSA-recovered address to equal the named user, with no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  file: /Users/macone/Documents/workspace/relipa/paw_crowdsale2/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 64
  has: address(this).call(
  says: after the signature check, the contract calls itself with the user's call data and address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  file: /Users/macone/Documents/workspace/relipa/paw_crowdsale2/contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is treated as coming from the appended user address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a holder's NFT when the caller is its owner or approved, so a holder can call it directly
  for:
  - action
  - justification
  - what
  - whose
- id: supply
  call: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  fn: totalSupply()(uint256)
  is: '2343'
  says: 2,343 PAW NFTs exist, held by their holders
  for:
  - whose
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: no-own-nft
  call: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  is: '0'
  says: the contract holds none of its own NFTs
  for:
  - whose
- id: sale-off
  call: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  fn: getSaleState()(uint8)
  is: '0'
  says: the sale is inactive at the block
  for:
  - what
- id: no-relay-recent
  logs: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 26268000
  to: 26269999
  count: 0
  says: no relayed call in the window of the latest logged transfer
  for:
  - notes
- id: recent-transfer
  logs: '0x45ac1e44e84351bf17418e481e52bbac2f08c8b1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26268000
  to: 26269999
  min: 1
  says: a transfer took place in that window
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45ac1e44, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: PAW relayed calls are ECDSA-only, direct calls open; the refuter
    agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d577125602473ee9bf2626d26c7388b5157e77185c821fcc6773a13adfe1e11e"
related: []
---

## What happens

This NFT contract runs any of its functions for a user whose ECDSA signature a relayer brings. The relay has no switch and stays open while the sale is off; direct calls do the same acts. A holder whose account takes real code loses only the relayed path; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x45ac1e44e84351bf17418e481e52bbac2f08c8b1#code) accepts a call only if ecrecover returns the named user, then runs it as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed hash of the user's nonce, address and call data, and verify (lines 89-105) requires ecrecover of it to equal userAddress. It then calls the contract itself with the call data and userAddress appended; ContextMixin.msgSender (lines 9-25) reads that appended address as the sender when msg.sender is the contract, and ERC721Tradable overrides _msgSender with it. So transfers, approvals and the owner's functions can all be relayed. Every one of them is also callable directly: transferFrom checks _isApprovedOrOwner(_msgSender()) (ERC721.sol line 158), which is the caller itself on a direct call. The contract holds no ETH (buyPaw forwards payment to the owner) and no own tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify (lines 89-105) only compares the recovered address.
- Ruled out: a pause or switch on the relay: executeMetaTransaction has no guard besides the signature and nonce.
- Ruled out: a rated issue: nothing is locked, since every relayed function is callable directly and the contract holds no ETH and none of its own NFTs.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards all gas.
- Ruled out: the sale: getSaleState is 0 (inactive) at the block, but the relay serves transfers and approvals, not only sales.
- Ruled out: the latest logged transfer (block 26,269,478) came by a direct call: no MetaTransactionExecuted log in blocks 26,268,000 to 26,269,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
