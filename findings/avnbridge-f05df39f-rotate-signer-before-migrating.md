---
id: avnbridge-f05df39f-rotate-signer-before-migrating
format: 2
title: AVNBridge stops accepting confirmations from authors that take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until an author's account takes real code, and the owner can rotate that author's
  address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  name: AVNBridge
  project: aventus
  code: verified
  code_url: https://etherscan.io/address/0x38872faddaf13876bfc60152d69f15f2bab85f36#code
  proxy_of: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdec28a1398bf876ecdb9c59b6022964565f7522d'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Rotate an author's Ethereum address with rotateT1, to an account without real code, before that author migrates.
evidence_level: source
checks:
- id: recover
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  line: 818
  has: '? t1AddressToId[ecrecover(ethSignedPrefixMsgHash, v, r, s)]'
  says: each confirmation is recovered with ecrecover and the recovered address is looked up in the stored author
    table
  for:
  - evidence-1
  - what
- id: table
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  line: 77
  has: mapping(address => uint256) public t1AddressToId;
  says: the recovered address is compared with a stored map from Ethereum address to author id
  for:
  - evidence-1
  - what
- id: active
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  line: 934
  has: if (!authorIsActive[authorId]) {
  says: a confirmation counts only for an author id that is active or still registered
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  line: 855
  has: required = (numActiveAuthors + 2) / 3;
  says: the confirmations required are a third of the active authors, rounded up
  for:
  - justification
  - what
- id: lower
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  line: 796
  has: _verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);
  says: claiming a lower verifies the authors' confirmations of the tier-2 data
  for:
  - what
- id: rotate
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  lines:
  - 315
  - 338
  has: function rotateT1(uint256[] calldata ids, address[] calldata newAddresses) external onlyOwner
  says: rotateT1 is owner-only and takes an author id and a new Ethereum address, with no confirmation asked
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-writes
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  line: 331
  has: idToT1Address[id] = newAddress;
  says: rotateT1 rewrites the author id's Ethereum address in the stored table
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: owner()(address)
  is: '0xdEC28A1398bF876eCDb9C59B6022964565F7522D'
  says: the account that can call rotateT1
  for:
  - action
  - evidence-2
- id: safe
  call: '0xdec28a1398bf876ecdb9c59b6022964565f7522d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0xdec28a1398bf876ecdb9c59b6022964565f7522d'
  fn: getOwners()(address[])
  is:
  - '0xB4eDCECD26F08b9008712Ca24B1966EA8eB06180'
  - '0x1C86a3e2249Ab40183f63De878e54c82201448a7'
  - '0xC675cAcdC7568E08628958ee057D6D19184168CE'
  says: the owner Safe has three owners, so two of three signatures move it
  for:
  - evidence-2
- id: authors
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: authorsEnabled()(bool)
  is: true
  says: author confirmations are switched on at the block, so the signed path is live
  for:
  - evidence-3
- id: nauthors
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: numActiveAuthors()(uint256)
  is: 6
  says: six authors are active, so two confirmations are required
  for:
  - evidence-3
  - justification
  - what
- id: author11
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: idToT1Address(uint256)(address)
  args:
  - 11
  is: '0xDDb56b813b4e7927d55E561C68494EB2cf8727b8'
  says: author id 11 is the Ethereum address 0xDDb56b813b4e7927d55E561C68494EB2cf8727b8
  for:
  - evidence-3
- id: author11-code
  code: '0xddb56b813b4e7927d55e561c68494eb2cf8727b8'
  is: empty
  says: that author's account is a plain account with no code, so its signature recovers
  for:
  - evidence-3
- id: author12
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: idToT1Address(uint256)(address)
  args:
  - 12
  is: '0x8e8e27ba8C75bfA3FFb3526fc4d99802D501b38a'
  says: author id 12 is the Ethereum address 0x8e8e27ba8C75bfA3FFb3526fc4d99802D501b38a
  for:
  - evidence-3
- id: author12-code
  code: '0x8e8e27ba8c75bfa3ffb3526fc4d99802d501b38a'
  is: empty
  says: that author's account is a plain account with no code, so its signature recovers
  for:
  - evidence-3
- id: author13
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: idToT1Address(uint256)(address)
  args:
  - 13
  is: '0x6886207B258EDD0eFD9946935fF86ca8Ba0bb57f'
  says: author id 13 is the Ethereum address 0x6886207B258EDD0eFD9946935fF86ca8Ba0bb57f
  for:
  - evidence-3
- id: author13-code
  code: '0x6886207b258edd0efd9946935ff86ca8ba0bb57f'
  is: empty
  says: that author's account is a plain account with no code, so its signature recovers
  for:
  - evidence-3
- id: author14
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: idToT1Address(uint256)(address)
  args:
  - 14
  is: '0x87B9Ac1fc6C4EBBeFF4f8f86Bc7cE04a360013e6'
  says: author id 14 is the Ethereum address 0x87B9Ac1fc6C4EBBeFF4f8f86Bc7cE04a360013e6
  for:
  - evidence-3
- id: author14-code
  code: '0x87b9ac1fc6c4ebbeff4f8f86bc7ce04a360013e6'
  is: empty
  says: that author's account is a plain account with no code, so its signature recovers
  for:
  - evidence-3
- id: author16
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: idToT1Address(uint256)(address)
  args:
  - 16
  is: '0x52c141c75b44FaBdc7AE3a0c4e4e939a829c0ad3'
  says: author id 16 is the Ethereum address 0x52c141c75b44FaBdc7AE3a0c4e4e939a829c0ad3
  for:
  - evidence-3
- id: author16-code
  code: '0x52c141c75b44fabdc7ae3a0c4e4e939a829c0ad3'
  is: empty
  says: that author's account is a plain account with no code, so its signature recovers
  for:
  - evidence-3
- id: author17
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: idToT1Address(uint256)(address)
  args:
  - 17
  is: '0xbc4D3b5510cB4Ec998B09AC56A7ccf4BFee4188d'
  says: author id 17 is the Ethereum address 0xbc4D3b5510cB4Ec998B09AC56A7ccf4BFee4188d
  for:
  - evidence-3
- id: author17-code
  code: '0xbc4d3b5510cb4ec998b09ac56a7ccf4bfee4188d'
  is: empty
  says: that author's account is a plain account with no code, so its signature recovers
  for:
  - evidence-3
- id: no-id0
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: isAuthor(uint256)(bool)
  args:
  - 0
  is: false
  says: id zero is no author, so a confirmation that recovers nothing counts for nobody
  for:
  - what
- id: impl
  storage: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  says: the proxy runs the implementation whose source these checks read
  for:
  - notes
- id: rotate-sel
  selector: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  fn: rotateT1(uint256[],address[])
  says: rotateT1 is in the deployed code, not only in the source
  for:
  - notes
- id: lift
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  line: 461
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: users' tokens are deposited into this contract by a lift, so what it holds is users' funds
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  is: 1000000
  says: the bridge holds 1 USDC of deposited tokens at the block
  for:
  - whose
- id: team
  source: '0x38872faddaf13876bfc60152d69f15f2bab85f36'
  file: contracts/AVNBridge.sol
  line: 5
  has: Aventus Network bridging contract
  says: the verified source names Aventus Network as the bridge's network
  for:
  - project
- id: lowering
  call: '0xf05df39f745a240fb133cc4a11e42467fab10f1f'
  fn: loweringEnabled()(bool)
  is: true
  says: lowering claims are switched on at the block, so the signed withdrawal path is live
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f05df39f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1: ''confirmations from six authors'' can be read as six confirmations, while the quorum is
    two of six (line 855, as what-3 says); wording only.; evidence-3: ''authors enabled'' is not the pause claimLower
    checks; loweringEnabled is (true at the block), and the card does not read it, though the path is live and the
    card''s conclusion holds. (the card was edited after this answer)'
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AVNBridge proxy 0xf05df39f runs implementation 0x38872fad (EIP-1967 slot read at the block);
    the implementation''s own row was removed as never initialized, so this proxy is the address in use (owner 0xdec28a1398bf876ecdb9c59b6022964565f7522d,
    a live 2-of-3 Safe, six active authors). A tier-2 transfer back needs ECDSA confirmations recovered with ecrecover
    and matched against the stored author table, two of six at the block; an author whose account takes real code
    stops counting, and five such authors halt new claims until the owner calls rotateT1 (owner-only, no confirmation
    asked, rewrites the stored address). PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW: nothing
    breaks unless the signing accounts move to real code, and rotateT1 installs new addresses first. The refuter
    agreed and raised two non-blocking objections, both resolved in draft.json: what-1 now says the confirmations
    come from the bridge''s authors (not ''six'' confirmations), and evidence-3 now reads the lowering switch as
    well as the author switch, with a new call check showing loweringEnabled is true at the block. Card checked
    again with tools/verify_card.py after the edit.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: each confirmation is recovered with ecrecover and matched to the stored author table with a two-of-six quorum, rotateT1 is owner-only through a live 2-of-3 Safe, and the author and lowering switches are on at the block."
  claims: "793f41152a6d0a552db73ee4dc733a4707935e5035ff55f3495131fdb4330f14"
related: []
---

## What happens

AVNBridge moves tokens between Ethereum and Aventus; a transfer back needs ECDSA confirmations from its authors. An author whose account takes real code stops counting; an EIP-7702 delegation keeps working. Two of six are enough; five such authors halt new withdrawals until the owner rotates them.

## Evidence

- The [verified source](https://etherscan.io/address/0x38872faddaf13876bfc60152d69f15f2bab85f36#code) recovers each confirmation with ecrecover and matches the address in a stored author table.
- [rotateT1](https://etherscan.io/address/0x38872faddaf13876bfc60152d69f15f2bab85f36#code) is owner-only and swaps an author's Ethereum address with no confirmation; the owner is a 2-of-3 Safe.
- The [bridge](https://etherscan.io/address/0xf05df39f745a240fb133cc4a11e42467fab10f1f) has author confirmations and lowering switched on, six authors active, and every author's account holds no code, so the path is live.

## Reviewer notes

### Mechanism

_recoverAuthorId (AVNBridge.sol 799-819) reads v, r, s from the confirmation bytes, adds 27 to v when it is below 27, and returns t1AddressToId[ecrecover(hash, v, r, s)], or 0 when v is out of range or s is above the half order. _verifyConfirmations (908-960) counts a confirmation only for an id that isAuthor and authorIsActive, and needs (numActiveAuthors + 2) / 3 of them; for a call other than a lower the sender's own id counts implicitly (927). Under EIP-8151 an author whose account has real code recovers to nothing, id 0 is no author (isAuthor(0) is false), so its confirmation is dropped. rotateT1 (315-338), onlyOwner, rewrites idToT1Address[id] and t1AddressToId for an existing id and calls no confirmation check, so the owner can replace a migrated author's address even when the quorum cannot be reached. At the block authorsEnabled is true, numActiveAuthors is 6 (two confirmations), and the six authors' addresses (ids 11-14, 16, 17) hold no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature path anywhere; _recoverAuthorId (799-819) is the only recovery and compares the recovered address with the stored table.
- Ruled out: A pattern for a signature another party relied on (PQ-15): no party holds an author's confirmation and acts on it before the contract checks it, the confirmation travels in the call that uses it and anyone may submit it, and the value it is compared with is the bridge's own stored, replaceable author set, so the code shows the rotation root issue.
- Ruled out: A fixed gas amount on the way to the recovery: ecrecover at 818 is called with all gas available, no gas() operand, so the change costs more gas but does not fail the call here.
- Ruled out: A dormant or closed path: authorsEnabled is true and numActiveAuthors is 6 at the block, and loweringEnabled and liftingEnabled are true, so confirmations are still required and accepted.
- Ruled out: releaseLower (579-587) re-checks no confirmation, so a lower already claimed and held can still be released after its lock period; what the migrated authors stop is a new claim and the other signed calls.
- Ruled out: The implementation 0x38872fad: it is never initialized at its own address; this card is the proxy 0xf05df39f that runs its code (EIP-1967 slot), has its owner and authors set, and holds tokens.
- Ruled out: The study's replay 0x8a9b1fe8: the dossier's scan lists no replay and the published replays table has no line for it, so nothing on this card rests on it; a gas finding beside this notice belongs to the separate row for it.
- Ruled out: An author that keeps working through an EIP-7702 delegation: it still recovers, which is why the card says real code and not code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
