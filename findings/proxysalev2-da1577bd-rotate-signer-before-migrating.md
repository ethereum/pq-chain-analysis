---
id: proxysalev2-da1577bd-rotate-signer-before-migrating
format: 2
title: ProxySaleV2 refuses its signers' signatures once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer key's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  name: ProxySaleV2
  code: verified
  code_url: https://etherscan.io/address/0xda1577bd1e0afb30fe2db43558273755fe105adb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc65e45608daf485ed676da88b2c7b508e05143b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace a signer key with setSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  file: contracts/ProxySaleV2.sol
  line: 106
  has: return _hash.toEthSignedMessageHash().recover(_token);
  says: each signature is recovered with ECDSA over the ecrecover precompile
  for:
  - evidence-1
  - what
- id: compare
  source: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  file: contracts/ProxySaleV2.sol
  line: 101
  has: return _signer == _recover(_hash, _token);
  says: the recovered address must equal the stored signer key
  for:
  - evidence-1
  - what
- id: mintsig
  source: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  file: contracts/ProxySaleV2.sol
  line: 147
  has: require(_verify(signerList["mint"], _hash(_salt, msg.sender), _signature), "Invalid signature");
  says: public minting needs a signature from the stored mint key
  for:
  - what
- id: unstakesig
  source: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  file: contracts/ProxySaleV2.sol
  line: 206
  has: require(_verify(signerList["unStake"], _hash(_salt, msg.sender), _signature), "Invalid signature");
  says: unstaking needs a signature from the stored unstake key
  for:
  - what
- id: setsigner
  source: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  file: contracts/ProxySaleV2.sol
  lines:
  - 229
  - 231
  has: function setSigner(string memory _key, address _signer) public onlyOwner{
  says: the owner can replace a stored signer key with setSigner
  for:
  - action
  - justification
  - what
- id: publicstate
  source: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  file: contracts/ProxySaleV2.sol
  line: 145
  has: require(status == Status.PublicSale, "PublicSale not avalible for now");
  says: public minting runs only while the sale is in its public phase
  for:
  - what
- id: presalestate
  source: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  file: contracts/ProxySaleV2.sol
  line: 117
  has: require(status == Status.PreSale, "WhiteList not avalible for now");
  says: presale minting runs only while the sale is in its presale phase
  for:
  - what
- id: status
  call: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  fn: status()(uint8)
  is: 0
  says: the sale sits in its initial state (Pending) at the block
  for:
  - what
- id: owner
  call: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  fn: owner()(address)
  is: '0xc65e45608daf485ed676da88b2c7b508e05143b1'
  says: the owner that can rotate the keys and set the sale phase
  for:
  - justification
  - what
- id: ownereoa
  code: '0xc65e45608daf485ed676da88b2c7b508e05143b1'
  is: empty
  says: the owner is an EOA
  for:
  - justification
- id: owneralive
  nonce: '0xc65e45608daf485ed676da88b2c7b508e05143b1'
  min: 1
  says: the owner has sent 74 transactions by the block, so it can act
  for:
  - justification
- id: mintersigner
  storage: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  slot: '0xcb6d113e29fa5a4343d48a9de16222d6e775f23ba1406516b9c25a0e70382237'
  is: '0x000000000000000000000000017d88bb0eac76993c76bf9d39e0995f6f1a6442'
  says: the stored mint key at the block (signerList slot keccak256("mint" ++ 11))
  for:
  - notes
- id: unstakesigner
  storage: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  slot: '0x1d8d8d005cb60c7563b88a5224617c18334651887212cfed4df9ac23cfc5d2ee'
  is: '0x000000000000000000000000835c8000ea393601d591d3f00085dfc3f7ddafa9'
  says: the stored unstake key at the block, the address past recoveries returned
  for:
  - evidence-2
  - what
- id: mintsignereoa
  code: '0x017d88bb0eac76993c76bf9d39e0995f6f1a6442'
  is: empty
  says: the mint key's account holds no code today
  for:
  - notes
- id: unstakesignereoa
  code: '0x835c8000ea393601d591d3f00085dfc3f7ddafa9'
  is: empty
  says: the unstake key's account holds no code today
  for:
  - what
- id: proxyaddr
  call: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  fn: proxyAddress()(address)
  is: '0x9ab2bdcd7c18be6c1a09d61fb064fb259f0d45da'
  says: the token collection this sale mints and tracks stakes of
  for:
  - notes
- id: collection
  call: '0x9ab2bdcd7c18be6c1a09d61fb064fb259f0d45da'
  fn: totalSupply()(uint256)
  is: 341
  says: 341 tokens of the collection are minted at the block
  for:
  - notes
- id: nftname
  call: '0x9ab2bdcd7c18be6c1a09d61fb064fb259f0d45da'
  fn: name()(string)
  is: MetaBus Pass
  says: the collection's name on chain
  for:
  - notes
- id: staked
  call: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  fn: stakeList(uint256)(uint256,uint256,uint256)
  args:
  - 3
  is:
  - 3
  - 0
  - 1660288113
  says: token 3 is still recorded as staked at the block
  for:
  - what
- id: used
  tx: '0xbb9d876f6a7b44e2030e155e08ebab638cb836d9eff9158f097f3b6b47a3e9a3'
  to: '0xda1577bd1e0afb30fe2db43558273755fe105adb'
  ok: true
  says: a real unstake through the stored key's signature, in August 2022
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da1577bd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProxySaleV2 ''MetaBus Pass'' (verified source): the public mint and unstake paths recover each
    signature with plain ECDSA and require it to equal one of two stored, owner-replaceable keys (mint 0x017d88bb,
    unStake 0x835c8000 — the address the study''s table saw recover 26 times, last at block 17,567,955); the presale
    path is Merkle-gated (noted by the refuter as a scope clarification). Re-rated LOW to INFORMATIONAL: PQ-17 migration
    notice, dormant — the sale sits in state 0 (Pending) so nothing can be minted, but the unstake path has no state
    gate and is live, and the live owner EOA (nonce 74) can set a sale phase and rotate keys via setSigner; once
    used, a signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The refuter
    decoded the cited unstake tx himself and recovered its signature to exactly the still-stored unstake key. 0
    ETH held; tokens still recorded staked since 2022. project left empty. Author and refuter agree (20 re-run checks);
    no correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: source lines 101/106/147/206 verify stored-key ECDSA signatures, node shows both keys set as EOAs at block, live owner rotates via setSigner, no ERC-1271 or signature-free path, no duplicate"
  claims: "6eec47f145a3e9d9b23063bcf8a6a46a40681d90e199e531c9d383a335be2949"
related: []
---

## What happens

Minting and unstaking on this NFT sale need an ECDSA signature from a stored key. A signature counts only if it recovers that key: a signer whose account takes real code stops counting until the owner rotates it. The sale is not open, and staked tokens still need the unstake key to unstake.

## Evidence

- The [verified source](https://etherscan.io/address/0xda1577bd1e0afb30fe2db43558273755fe105adb#code) recovers each signature with ECDSA and requires the recovered address to equal the stored key.
- An [August 2022 unstake](https://etherscan.io/tx/0xbb9d876f6a7b44e2030e155e08ebab638cb836d9eff9158f097f3b6b47a3e9a3) succeeded with a signature recovered to the unstake key that is still set.

## Reviewer notes

### Mechanism

Two signed paths read stored keys. publicMint and publicMintOfStake run only while status is PublicSale and require _verify(signerList["mint"], _hash(_salt, msg.sender), _signature) (lines 143-179). unStake (lines 199-213) checks the token staked and owned by the caller, then requires _verify(signerList["unStake"], _hash(_salt, msg.sender), _signature); it reads no status. _verify (line 101) compares the stored key with _recover (line 106), OpenZeppelin 4.5 ECDSA over the ecrecover precompile; a zero recovery reverts. The keys sit in the private mapping signerList at slot 11: keccak256(key ++ 11) reads "mint" = 0x017d88bb0eac76993c76bf9d39e0995f6f1a6442 and "unStake" = 0x835c8000ea393601d591d3f00085dfc3f7ddafa9 at the block, both EOAs; 26 past recoveries of 0x835c..., the last at block 17,567,955. setSigner and delSigner (lines 229-235, onlyOwner) rewrite or clear a key; owner() is 0xc65e45608daf485ed676da88b2c7b508e05143b1, an EOA with 74 transactions at the block. Under the change the precompile returns nothing for an account with real code (a delegation still recovers), so that signer's signatures stop verifying until the owner installs another key. The contract mints the "MetaBus Pass" collection (341 of 577 minted) and keeps its stake records (token 3 staked since August 2022); those holders meet the unstake key on every unstake. status() is 0 (Pending): nothing can be minted now; the owner can set a phase and new keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The keys are unset: at the block both signerList entries hold addresses (storage reads mintersigner, unstakesigner).
- Ruled out: The paths are closed for good: no. Unstaking reads no sale state and its key is set; minting is state-gated, but the owner (an EOA, 74 transactions) can set a phase and new keys.
- Ruled out: A signer with code is asked another way (ERC-1271, a code-size branch): none — _verify runs only the precompile comparison (lines 99-107).
- Ruled out: The same act is possible by a direct call without a signature: none — no function mints or unstakes without the stored key's signature; the owner's other functions change settings or sweep ETH only.
- Ruled out: A signature another party already holds and the contract checks in a later transaction: no — the same call that checks the signature does the unstake or mint.
- Ruled out: A fixed gas amount for the recovery: the recovery runs inside OpenZeppelin's recover (line 106) with no gas constant, and the study's scan found none for this code.
- Ruled out: A real transaction that fails under the change on its sender's gas limit: the study's record lists no replay of this contract's transactions.
- Ruled out: Copies of this code elsewhere in use: the family has this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
