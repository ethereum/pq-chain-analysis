---
id: market-41587349-rotate-signer-before-migrating
format: 2
title: NFT market's admin changes stop if all its managers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if managers move their accounts to real code; they can replace a manager key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x415873495d159dfca43d3016aa95f0645858a980'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0x415873495d159dfca43d3016aa95f0645858a980#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep at least one manager on an ECDSA key, or swap keys with changeManager, before moving manager accounts
  to real code.
evidence_level: source
checks:
- id: approve
  source: '0x415873495d159dfca43d3016aa95f0645858a980'
  file: Market.sol
  lines:
  - 1082
  - 1084
  has: require(mSigner != msg.sender, "Signature from different managers required");
  says: the signature is recovered with ECDSA, must be a manager's, and not the caller's
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x415873495d159dfca43d3016aa95f0645858a980'
  file: Market.sol
  line: 846
  has: require(managers[0] == msg.sender || managers[1] == msg.sender || managers[2] == msg.sender, "Not manager");
  says: the caller must be one of the three managers
  for:
  - action
  - what
- id: rotate
  source: '0x415873495d159dfca43d3016aa95f0645858a980'
  file: Market.sol
  lines:
  - 1089
  - 1094
  has: managers[_index] = _manager;
  says: changeManager replaces a manager after verifyApproval
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x415873495d159dfca43d3016aa95f0645858a980'
  file: Market.sol
  lines:
  - 1023
  - 1026
  has: verifyApproval(taskHash, _sig);
  says: adminCancelTrade requires a manager approval
  for:
  - what
- id: setters
  source: '0x415873495d159dfca43d3016aa95f0645858a980'
  file: Market.sol
  lines:
  - 1073
  - 1077
  has: verifyApproval(taskHash, _sig);
  says: setWallet, like the other settings, requires a manager approval
  for:
  - what
- id: m0
  call: '0x415873495d159dfca43d3016aa95f0645858a980'
  fn: managers(uint8)(address)
  args:
  - 0
  is: '0x00d6E1038564047244Ad37080E2d695924F8515B'
  says: first manager
  for:
  - what
- id: m1
  call: '0x415873495d159dfca43d3016aa95f0645858a980'
  fn: managers(uint8)(address)
  args:
  - 1
  is: '0xeA50CE6EBb1a5E4A8F90Bfb35A2fb3c3F0C673ec'
  says: second manager
  for:
  - what
- id: m2
  call: '0x415873495d159dfca43d3016aa95f0645858a980'
  fn: managers(uint8)(address)
  args:
  - 2
  is: '0xB1A951141F1b3A16824241f687C3741459E33225'
  says: third manager
  for:
  - what
- id: c0
  code: '0x00d6e1038564047244ad37080e2d695924f8515b'
  is: empty
  says: the first manager has no code
  for:
  - what
- id: c1
  code: '0xea50ce6ebb1a5e4a8f90bfb35a2fb3c3f0c673ec'
  is: empty
  says: the second manager has no code
  for:
  - what
- id: c2
  code: '0xb1a951141f1b3a16824241f687c3741459e33225'
  is: empty
  says: the third manager has no code
  for:
  - what
- id: tasks
  call: '0x415873495d159dfca43d3016aa95f0645858a980'
  fn: taskIndex()(uint16)
  is: '4'
  says: four approved admin tasks so far
  for:
  - what
- id: nft3d-off
  call: '0x415873495d159dfca43d3016aa95f0645858a980'
  fn: authorizedERC721(address)(bool)
  args:
  - '0xB20217bf3d89667Fa15907971866acD6CcD570C8'
  is: false
  says: the first NFT collection authorized in the constructor is switched off
  for:
  - what
- id: nft-off
  call: '0x415873495d159dfca43d3016aa95f0645858a980'
  fn: authorizedERC721(address)(bool)
  args:
  - '0x57E9a39aE8eC404C08f88740A9e6E306f50c937f'
  is: false
  says: the second NFT collection authorized in the constructor is switched off
  for:
  - what
- id: polc-off
  call: '0x415873495d159dfca43d3016aa95f0645858a980'
  fn: tradeCoins(uint256)(bool,address,string,string)
  args:
  - 2
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  - none
  - none
  says: the POLC payment coin set in the constructor is inactive and its token address cleared
  for:
  - what
- id: reopen-nft
  source: '0x415873495d159dfca43d3016aa95f0645858a980'
  file: Market.sol
  lines:
  - 1052
  - 1056
  has: authorizedERC721[_nftAddress] = true;
  says: authorizeNFT re-authorizes a collection after a manager approval
  for:
  - what
- id: reopen-coin
  source: '0x415873495d159dfca43d3016aa95f0645858a980'
  file: Market.sol
  lines:
  - 1042
  - 1049
  has: tradeCoins[_coinIndex].active = _active;
  says: addCoin sets a payment coin's token and switches it on after a manager approval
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
- who: r-41587349, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card speaks of a running market, but both NFT collections set at deployment are deauthorized
    and POLC payment is off at the block; it should say the market is dormant and that its managers could reopen
    it. (the card was edited after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: NFT Market admin actions need one manager to call and another to sign with ECDSA;
    changeManager replaces a manager. Corrected after a refuter: the card now says the market is dormant and managers
    could reopen it. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "f0e7420a8885f167432ea08a8a155157e57bf51d0a301f420aa1e07a516585ef"
related: []
---

## What happens

This NFT market is dormant: both NFT collections it was deployed with and its POLC coin are switched off. Managers could reopen it; that needs one manager to call and another to sign with ECDSA. A manager whose account takes real code stops counting as a signer; if all three do, admin actions stop.

## Evidence

- [verifyApproval](https://etherscan.io/address/0x415873495d159dfca43d3016aa95f0645858a980#code) recovers the signature with ECDSA and requires a manager other than the caller.
- [changeManager](https://etherscan.io/address/0x415873495d159dfca43d3016aa95f0645858a980#code) replaces a manager with the same caller-plus-signer approval.

## Reviewer notes

### Mechanism

isManager (lines 845-847) admits a caller that is one of managers[0..2]. verifyApproval (lines 1080-1087) recovers the signature over the task hash with OpenZeppelin ECDSA (ecrecover), requires the signer to be one of the three managers and different from msg.sender, then marks the task done. adminCancelTrade, addCoin, authorizeNFT, deauthorizeNFT, setFeesContract, setWallet and changeManager all pass through it. A manager with real code can still call, but its signature no longer recovers, so approvals need one other manager on an ECDSA key (or an EIP-7702 delegation). changeManager (lines 1089-1095) replaces a manager under the same approval. Listing and buying (createTrade, buyWithEth, receiveApproval, cancelTrade) take no signature and are unaffected. At block 26,438,999 both NFT collections set in the constructor are deauthorized and the POLC coin (index 2) is inactive with a cleared token; authorizeNFT and addCoin (lines 1042-1057) could switch them back on. The three managers are accounts with no code (nonces 607, 47 and 0) and taskIndex is 4.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for managers with code: verifyApproval has none (lines 1080-1087).
- Ruled out: a rated issue: the recovery uses the ecrecover builtin with all gas, and no party holds a signature that is checked later; nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade path: the scaffold reads no proxy slots and no upgrade selector; the market is not upgradeable.
- Ruled out: trading paths: createTrade, buyWithEth, receiveApproval and cancelTrade check no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: listing, buying and cancelling take no signature, so the managers' signatures gate only their own admin actions: covered, and it returns to fixed/.
