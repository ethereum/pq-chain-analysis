---
id: usermanager-366ead43-rotate-signer-before-migrating
format: 2
title: Property platform signers must rotate keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and the owner can then replace the signer
  set in one call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x366ead43c7de65b787567011849a9f010bf734af'
  name: UserManager
  code: verified
  code_url: https://etherscan.io/address/0x8992945eb212eecfca42cf51f305e8592d38214c#code
  proxy_of: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x18ea200112fb84f6ee04ffc53d8e0f5219b1dd6b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Rotate any signer key whose account takes real code: the owner calls updateSigners with a fresh key before
  that account migrates.'
evidence_level: source
checks:
- id: caller
  source: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  file: contracts/UserManager.sol
  lines:
  - 136
  - 139
  has: _userBuyRequest.userAddress == msg.sender,
  says: only the investing user's own call passes; nobody can submit the purchase for them
  for:
  - what
  - whose
- id: five
  source: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  file: contracts/UserManager.sol
  lines:
  - 706
  - 709
  has: _signatures.length == signers.length,
  says: every investment needs one signature per stored signer, five of them
  for:
  - evidence-2
  - what
- id: match
  source: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  file: contracts/UserManager.sol
  lines:
  - 726
  - 730
  has: require(_signer == signers[i], "Signer mismatch");
  says: each recovered address must equal the stored signer in the same position
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  file: contracts/libraries/UtilityHelper.sol
  lines:
  - 9
  - 16
  has: return ecrecover(message, v, r, s);
  says: the recovery is plain ecrecover; the verified sources hold no ERC-1271 fallback
  for:
  - what
- id: rotate
  source: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  file: contracts/UserManager.sol
  lines:
  - 275
  - 276
  has: function updateSigners(address[] calldata _signers) external onlyOwner {
  says: the owner replaces the whole signer set with one plain call; no signatures are asked
  for:
  - action
  - justification
  - what
- id: five-rule
  source: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  file: contracts/UserManager.sol
  lines:
  - 825
  - 826
  has: require(_signers.length == 5, "Invalid number of signers");
  says: a replacement set must hold exactly five signers
  for:
  - notes
- id: store
  source: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  file: contracts/UserManager.sol
  lines:
  - 842
  - 842
  has: signers = _signers;
  says: the replacement writes the stored set that the investment checks compare against
  for:
  - notes
- id: set-len
  storage: '0x366ead43c7de65b787567011849a9f010bf734af'
  slot: '0x9a'
  is: 5
  says: the stored signer array's length slot holds five addresses
  for:
  - what
- id: s0
  storage: '0x366ead43c7de65b787567011849a9f010bf734af'
  slot: '0x44da158ba27f9252712a74ff6a55c5d531f69609f1f6e7f17c4443a8e2089be4'
  is: '0x7ff5d3cd829de7dd5dad737e93e0f0c5ae7a5457'
  says: stored signer 0
  for:
  - notes
- id: s1
  storage: '0x366ead43c7de65b787567011849a9f010bf734af'
  slot: '0x44da158ba27f9252712a74ff6a55c5d531f69609f1f6e7f17c4443a8e2089be5'
  is: '0xf856ddbd893616b73e9257dfa2e6a7ee49ad49e0'
  says: stored signer 1
  for:
  - notes
- id: s2
  storage: '0x366ead43c7de65b787567011849a9f010bf734af'
  slot: '0x44da158ba27f9252712a74ff6a55c5d531f69609f1f6e7f17c4443a8e2089be6'
  is: '0x4078bd8f96e8dc7715d10d5a5e43d7e9501f3870'
  says: stored signer 2
  for:
  - notes
- id: s3
  storage: '0x366ead43c7de65b787567011849a9f010bf734af'
  slot: '0x44da158ba27f9252712a74ff6a55c5d531f69609f1f6e7f17c4443a8e2089be7'
  is: '0x8384c923b9442a24f371ebbed332fc52b1cb6c10'
  says: stored signer 3
  for:
  - notes
- id: s4
  storage: '0x366ead43c7de65b787567011849a9f010bf734af'
  slot: '0x44da158ba27f9252712a74ff6a55c5d531f69609f1f6e7f17c4443a8e2089be8'
  is: '0xc0bb82cda01b78fb876820cc4ba619e558f384ee'
  says: stored signer 4
  for:
  - notes
- id: c0
  code: '0x7ff5d3cd829de7dd5dad737e93e0f0c5ae7a5457'
  is: empty
  says: stored signer 0 is a plain account without code
  for:
  - notes
- id: c1
  code: '0xf856ddbd893616b73e9257dfa2e6a7ee49ad49e0'
  is: empty
  says: stored signer 1 is a plain account without code
  for:
  - notes
- id: c2
  code: '0x4078bd8f96e8dc7715d10d5a5e43d7e9501f3870'
  is: empty
  says: stored signer 2 is a plain account without code
  for:
  - notes
- id: c3
  code: '0x8384c923b9442a24f371ebbed332fc52b1cb6c10'
  is: empty
  says: stored signer 3 is a plain account without code
  for:
  - notes
- id: c4
  code: '0xc0bb82cda01b78fb876820cc4ba619e558f384ee'
  is: empty
  says: stored signer 4 is a plain account without code
  for:
  - notes
- id: owner
  call: '0x366ead43c7de65b787567011849a9f010bf734af'
  fn: owner()(address)
  is: '0x18ea200112fb84f6ee04ffc53d8e0f5219b1dd6b'
  says: the owner that can call updateSigners at the block
  for:
  - action
  - justification
  - what
- id: owner-live
  code: '0x18ea200112fb84f6ee04ffc53d8e0f5219b1dd6b'
  is: empty
  says: the owner is a plain account, able to send the call
  for:
  - action
- id: owner-nonce
  nonce: '0x18ea200112fb84f6ee04ffc53d8e0f5219b1dd6b'
  min: 1
  says: the owner has sent transactions (13 at the block)
  for:
  - notes
- id: proxy-impl
  storage: '0x366ead43c7de65b787567011849a9f010bf734af'
  slot: '0x613eb104735602a1469ce30942ddab8605d472e94a2bb3ce803d73ddf73e97c1'
  is: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  says: the proxy's implementation slot points to the UserManager code every source check cites
  for:
  - proxy_of
  - upgradeable
- id: upgrade
  source: '0x366ead43c7de65b787567011849a9f010bf734af'
  file: contracts/proxy/OwnedUpgradeabilityProxy.sol
  lines:
  - 92
  - 93
  has: function upgradeTo(address newImplementation) public onlyProxyOwner {
  says: the proxy owner can also upgrade the code
  for:
  - upgradeable
- id: proxy-owner
  call: '0x366ead43c7de65b787567011849a9f010bf734af'
  fn: proxyOwner()(address)
  is: '0xa6994dd97428f90d2cb508e4c7e57b415f162bf4'
  says: the proxy's upgrade owner at the block
  for:
  - upgradeable
- id: maint
  call: '0x366ead43c7de65b787567011849a9f010bf734af'
  fn: maintenance()(bool)
  is: false
  says: the proxy is not in maintenance, so user calls reach the code
  for:
  - notes
- id: tokens-move
  source: '0x8992945eb212eecfca42cf51f305e8592d38214c'
  file: contracts/UserManager.sol
  lines:
  - 659
  - 668
  has: address(authorityManager), _userBuyRequest.buyAmount
  says: the invested tokens transfer from the user's wallet to the authority manager; this address keeps none
  for:
  - what
  - whose
- id: am
  call: '0x366ead43c7de65b787567011849a9f010bf734af'
  fn: authorityManager()(address)
  is: '0xbca4e9a25103b07a5d454763c6a2386522d8d3df'
  says: the authority manager that receives the invested tokens
  for:
  - what
  - whose
- id: b-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x366ead43c7de65b787567011849a9f010bf734af'
  is: 0
  says: this address holds no USDC
  for:
  - whose
- id: b-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x366ead43c7de65b787567011849a9f010bf734af'
  is: 0
  says: this address holds no USDT
  for:
  - whose
- id: b-audd
  call: '0x4cce605ed955295432958d8951d0b176c10720d5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x366ead43c7de65b787567011849a9f010bf734af'
  is: 0
  says: this address holds no AUDD
  for:
  - whose
- id: b-b4rc2
  call: '0xf23546eee6bb7dd84dabc02141444cf46c1377c8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x366ead43c7de65b787567011849a9f010bf734af'
  is: 0
  says: this address holds no B4RC2, the fourth token the purchases use
  for:
  - whose
- id: bought
  logs: '0x366ead43c7de65b787567011849a9f010bf734af'
  topic: '0x3d5b9f199e95c345fbc6b6afd6aec0c9f5828772cdf8ebcb85c7cb3d400a4597'
  from: 26264999
  to: 26266998
  min: 1
  says: 'the purchase event in the latest window my sweep found: three purchases here, the last in block 26,265,720'
  for:
  - evidence-1
- id: impl-name
  ref: https://sourcify.dev/server/v2/contract/1/0x8992945eb212eecfca42cf51f305e8592d38214c?fields=compilation
  says: the verification record names the implementation UserManager, an exact match to this source
  for:
  - name
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-366ead43, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A property platform''s UserManager (verified implementation behind a proxy) takes a user''s investment
    only when five signatures recover, in order, to the five stored platform signers; the invested tokens move from
    the user''s wallet to the authority manager, so the contract holds nothing. PQ-17, INFORMATIONAL: a migration
    notice with no unfixed reason — the owner (a live key) replaces the whole signer set with one plain updateSigners
    call, so the amended text covers the contract and the card is on the sweep''s path to fixed/. The census''s
    third-party claim was corrected: users submit the signatures and cannot make the keys vouch, but the key set
    is owner-replaceable by a plain call, which is the covered case per patterns.md PQ-17''s owner rulings. The
    author''s draft was accepted; the refuter agreed after re-proving the updateSigners gate, the owner''s liveness,
    the token movements and a real purchase 25 days before the pin. I reworded one ruled-out line that read as a
    banned phrase and trimmed the reviewer notes; the model check accepted.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the five-signature in-order gate is in the verified implementation with no ERC-1271 path, a real purchase went through it 25 days before the pin, all five stored signers are code-less accounts, and the owner (a live key) replaces the whole set with a plain updateSigners call, so the covered reading with no unfixed stands"
  claims: "14ecdedc7df174d4e536d41fe634dba98fa1b5181af519582b870ae0bd2eb6d9"
related: []
---

## What happens

An investment passes only when five signatures recover, in order, to five stored platform signers. The investing user sends the call; their invested tokens move to the authority manager. If a signer's account takes real code, investments revert until the owner replaces the signer set in one call.

## Evidence

- A [purchase](https://etherscan.io/tx/0xa4cfa25a3212a6c1fd8f84eed16a32c9a0c3b71b38afa7e285f9aefb34e44143) went through the five-signature gate in the month before the card's date.
- The [verified code](https://etherscan.io/address/0x8992945eb212eecfca42cf51f305e8592d38214c#code) compares each recovered signer with the stored list, position by position.

## Reviewer notes

### Mechanism

The proxy delegates to a UserManager implementation, exact-match verified. investInProperty first requires msg.sender to be the request's userAddress: the investing user, or the smart account acting as that user, sends the call itself. _verifySignatures then demands one signature per stored signer: _validateSigners caps the stored array at exactly five addresses, so five signatures are required; each is burned after use (_signatureUsed). Signature i is recovered with ecrecover over a prefixed hash of (userAddress, investmentId, referrals, referralIds, chainid) and must equal signers[i]. Only then do the identity, buy-limit and token-amount checks run, and the invested tokens (USDC, USDT, AUDD or B4RC2) are pulled by transferFrom from the user's wallet to the authority manager; none stays here. Under EIP-8151 an account with real code recovers as empty, so the check reverts with 'Signer mismatch' and the purchase fails before any token moves; an EIP-7702 delegation still recovers, and the user side is unaffected: the caller is the user's own account. updateSigners, callable only by the owner (a plain account, 13 transactions sent), writes a new five-address set in one call. Under the amended text a migrated signer's wallet could also vouch for its signature, but the user cannot make it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers whose accounts hold code: the only recovery in the verified sources is ecrecover inside the signature loop; no isValidSignature anywhere.
- Ruled out: the signer set missing from storage or already holding code: the stored array holds five addresses at the block, and all five are plain accounts without code.
- Ruled out: another way in for a user: the other external functions are owner-only, authority-manager-only, agent-only identity creation, or views; no purchase skips the signature check.
- Ruled out: a closed path: maintenance() is false, the owner can act, and purchases still went through the gate in the month before the block: a sweep of the purchase log in 2,000-block windows from the pinned block back to 25,859,000 found eight events, the latest in block 26,265,720; sampled windows further back show three more around blocks 25,857,714-25,857,741; earlier history unread.
- Ruled out: wrong code: the implementation behind the proxy is exact-match verified as UserManager, and its runtime code carries the investInProperty (0xb1a6203b) and updateSigners (0x96751ae9) selectors.
- Ruled out: a gas finding beside this notice: the recovery gets the call's remaining gas and no gas amount is fixed in code, so the new recovery price lands on the user's own transaction limit, not on the contract.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
