---
id: bridgecontract-e2d8707a-fixed-signer
format: 2
title: "Users' bridged NFTs lock if the bridge's fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, users' NFTs held for this bridge lock; no function returns them or replaces the key."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  name: BridgeContract
  code: verified
  code_url: https://etherscan.io/address/0xe2d8707a7f994159bbcb196eb3d4212856597561#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Return users' NFTs, or approve a bridge with a replaceable signer, before the hot wallet's account takes real code."
evidence_level: onchain
checks:
- id: user-deposit
  tx: "0x8c0bd314f6097ef1731ea090c8b24f1135524f33d785c4511c49b7500e93fbd8"
  to: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  ok: true
  says: "a user minted an NFT through the bridge, which passed it on to the hot wallet"
  for:
  - what
  - justification
  - notes
- id: src-const
  source: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  file: BridgeContract.sol
  line: 15
  has: address constant hotwallet = address(0x51D87492c2FEf5a0edF6E23208D9a02C61b0d08B);
  says: the key is a constant written into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-withdraw
  source: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  file: BridgeContract.sol
  lines:
  - 114
  - 121
  has: function withdraw(
  says: withdraw is an external function with no modifier, so the caller is not restricted
  for:
  - what
- id: src-hash
  source: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  file: BridgeContract.sol
  line: 162
  has: bytes32 _hash = keccak256(abi.encodePacked(CONTRACT_VERSION, _timestamp, msg.sender, _requestID, _tokenID));
  says: the signed hash includes msg.sender, so a signature names its submitter
  for:
  - what
- id: src-recover
  source: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  file: BridgeContract.sol
  line: 188
  has: address _signer = ecrecover(_hash, _v, _r, _s);
  says: the signature is recovered with ecrecover, with no contract-signature branch
  for:
  - what
- id: src-compare
  source: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  file: BridgeContract.sol
  line: 191
  has: require(hotwallet == _signer, "bad-signature");
  says: a withdrawal passes only when the recovered address equals the hotwallet
  for:
  - evidence-1
  - justification
  - what
- id: src-transfer
  source: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  file: BridgeContract.sol
  line: 147
  has: IERC721(tokenContract).transferFrom(hotwallet, receiver, tokenID);
  says: a passing withdrawal moves the token from the hotwallet to the submitter, and the bridge calls only the
    token
  for:
  - what
- id: bytes-const
  bytecode: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  has: '0x7351d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  says: the deployed code contains the hotwallet address as a constant
  for:
  - what
- id: no-set-1
  selector: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner(address)
  for:
  - action
  - justification
  - what
- id: no-set-2
  selector: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  fn: setHotwallet(address)
  absent: true
  says: the code has no setHotwallet(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-1
  selector: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-2
  selector: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall(address,bytes)
  for:
  - action
  - justification
  - what
- id: hot-code
  code: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: empty
  says: the key's account has no code at the block, so its signatures recover today
  for:
  - evidence-2
- id: hot-nonce
  nonce: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: 65
  says: the key's account had sent 65 transactions by the block
  for:
  - evidence-2
- id: hot-bal
  call: '0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: 19
  says: the hotwallet holds 19 tokens at the block
  for:
  - what
- id: approved
  call: '0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  - '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  is: true
  says: the hotwallet has approved the bridge to move its tokens at the block
  for:
  - what
- id: token-owner
  call: '0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76'
  fn: owner()(address)
  is: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  says: the token's owner is the hotwallet at the block
  for:
  - evidence-3
- id: mint-refused
  call: '0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76'
  fn: mint(address,string)(uint256)
  args:
  - '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  - x
  from: '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  reverts_with: no-access
  says: at the block the token refuses a mint called by the bridge
  for:
  - evidence-3
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  is: 0
  says: the bridge holds no ETH at the block
  for:
  - notes
- id: token-bal
  call: '0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2d8707a7f994159bbcb196eb3d4212856597561'
  is: 0
  says: the bridge holds no tokens of this collection at the block
  for:
  - notes
- id: ref-readme
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6149e78d54a2197e3935480810bb0ecc22a8c95c/studies/eip-8151-impact/README.md#L26-L27
  says: 'the study''s own description: the recovery returns the address for empty code or an EIP-7702 delegation
    indicator'
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-e2d8707a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeContract (verified, not a proxy): withdraw checks an ECDSA signature against the constant hotwallet
    (lines 15, 188, 191) and moves the hotwallet''s token to the submitter; no setter, no upgrade, no ERC-1271.
    Hotwallet 0x51d8 has no code and nonce 65; the token approves the bridge and refuses bridge mints at the block.
    Users submit signatures and cannot make the hotwallet vouch: unfixed third-party, INFORMATIONAL, impact liveness.
    Reopened to reword a check says and reviewer notes; re-verified and settled kept.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: withdraw checks an ECDSA signature against the constant hotwallet, no setter or upgrade, no ERC-1271; users submit the hotwallet's signatures and cannot make it vouch: unfixed: third-party is right; the token refuses bridge mints at the block and withdrawals move the hotwallet's token to the submitter."
  claims: "fc6161effea0d979e64c3a1c2efc3981944ad12125123116cfb690802ad03864"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover signer compared to constant hotwallet; withdraw/lazyWithdraw need it, no setter or upgrade, hotwallet holds 19 and approved the bridge."
  claims: "39c3f045759960a301ed5c6e849c5823e6a8ade869026fbaf12ec5f2a67f9049"
---

## What happens

Users hand their NFTs to a hot wallet and get them back here only on that wallet's signature. The key is fixed in the code. If its account takes real code, withdrawals fail for good and users can't make it vouch. It holds 19. The holder may return them, but doesn't have to.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xe2d8707a7f994159bbcb196eb3d4212856597561#code): the key is a constant at line 15 and is checked against the recovered signer at line 191.
- [The key's account](https://etherscan.io/address/0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b): no code at the block, and 65 transactions sent by the block.
- [The token](https://etherscan.io/address/0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76#code): its owner is the hotwallet, and it refuses the bridge's mint at the block.

## Reviewer notes

### Mechanism

withdraw (lines 114-126) is open to all callers and checks that the withdrawal id is unused. _checkWithdrawSignature (lines 152-165) requires the timestamp not to have passed and hashes the contract version, the timestamp, msg.sender, the withdrawal id and the token id (line 162), so a signature names its submitter. _checkSig (lines 182-192) recovers the signer with ecrecover (line 188) and requires it to equal the constant hotwallet (line 191). A pass calls _withdrawFromHotwallet (lines 142-150), which calls the token's transferFrom(hotwallet, msg.sender, tokenID) (line 147). The bridge calls only the token, never the hotwallet, so the hotwallet's code does not run in a withdrawal and cannot vouch. The key is a constant (line 15), compiled into the runtime code (bytecode check). The selector checks show no setter and no upgrade function, and the verified source writes the key nowhere. Not a proxy: no proxy slot, no upgrade function (facts). Live: the token approves the bridge for the hotwallet's tokens, and the hotwallet holds 19. Mint paths (mint, batchMint, mintBySelf, batchMintBySelf, lazyWithdraw) check the same signature, but the token reverts the bridge's mint with no-access at the block. The token's owner is the hotwallet; the reads did not settle whether that owner can give the bridge mint rights again.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): the NFTs users handed in come back only on the key's signature, nothing can be updated, and the wallet's holder sending them by hand is its own choice, no way out for users.

### Checks

- Ruled out: Vouch: the bridge calls only the token (lines 43, 139, 147), so the hotwallet's code never runs in a withdrawal and cannot vouch.
- Ruled out: Setters and upgrades: setSigner, setHotwallet, transferOwnership, upgradeTo and upgradeToAndCall are absent from the code; the key is a constant (line 15).
- Ruled out: Mint paths: mint, batchMint, mintBySelf, batchMintBySelf and lazyWithdraw check the same signature, but the token refuses the bridge's mint at the block, so they revert today (mint-refused).
- Ruled out: Migration notice, not a voucher: the user holds a signature, but the hotwallet holds the tokens and can move them itself without migrating (hot-bal, approved), so migrating adds nothing.
- Ruled out: Value: the bridge holds 0 ETH and no tokens at the block (eth-bal, token-bal).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
