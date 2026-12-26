---
id: angelshare001nftdistributor-a9988d6e-signed-shortcut-lost
format: 2
title: Angelshare NFT holders whose accounts take real code lose signed redemption
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the primary user sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  name: AngelShare001NFTDistributor
  code: verified
  code_url: https://etherscan.io/address/0xa9988d6e266f52851a8e524f1797904e2ad99eda#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f1fc73223abcdc157a877a2a781e0a047687cbb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders to redeem before their accounts take real code; later they can move the NFT to an account without
  code and redeem from there.
evidence_level: source
checks:
- id: redeem
  source: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  file: /contracts/nft/AngelShare001NFTDistributor.sol
  lines:
  - 159
  - 170
  has: bool isNftOwner = verify(nftOwner, _message, _nonce, _signature);
  says: redeem reads the NFT's owner, requires that owner's signature and then burns the NFT; it does nothing else
  for:
  - evidence-1
  - justification
  - what
- id: no-pay
  source: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  file: /contracts/nft/AngelShare001NFTDistributor.sol
  line: 169
  has: nft.burnToken(_tokenId);
  says: redeem burns the token and pays the sender nothing
  for:
  - justification
  - what
- id: gate
  source: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  file: /contracts/nft/AngelShare001NFTDistributor.sol
  lines:
  - 159
  - 164
  has: ) external onlyPrimaryUser {
  says: only the primary user can call redeem
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  file: /contracts/nft/AngelShare001NFTDistributor.sol
  lines:
  - 186
  - 196
  has: return ethSignedMessageHash.recover(_signature) == _signer;
  says: the address ECDSA recovers must equal the NFT's owner; there is no other way to pass
  for:
  - action
  - evidence-1
  - justification
  - what
- id: user
  call: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  fn: primaryUser()(address)
  is: '0x069b6bfe91b7f0d8ecf463d27f8656feb414c935'
  says: a primary user is set at the block
  for:
  - what
- id: user-eoa
  code: '0x069b6bfe91b7f0d8ecf463d27f8656feb414c935'
  is: empty
  says: the primary user is an account without code, so its call reaches redeem directly and no holder's code runs
    before it
  for:
  - justification
  - what
- id: other-sender
  call: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  fn: redeem(uint256,string,uint256,bytes)()
  args:
  - 2
  - test
  - 1
  - '0x40d547779f4568cd8038b2bc595bbfafbaf2a6e92c4eecb7ec2f02d24b5705317b6e4bdf2d6c1d3b464fe7e1e59209adfd6ff28599832ceb54240d51b3ae7ad31c'
  from: '0x02b8a1c4f59653096c1d92e81724f4028397f942'
  reverts_with: caller is not the primary User
  says: 'the holder of token 2 cannot send redeem itself: the call reverts'
  for:
  - action
  - what
- id: wrong-signer
  call: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  fn: redeem(uint256,string,uint256,bytes)()
  args:
  - 2
  - test
  - 1
  - '0x40d547779f4568cd8038b2bc595bbfafbaf2a6e92c4eecb7ec2f02d24b5705317b6e4bdf2d6c1d3b464fe7e1e59209adfd6ff28599832ceb54240d51b3ae7ad31c'
  from: '0x069b6bfe91b7f0d8ecf463d27f8656feb414c935'
  reverts_with: 'validation fail: invalid signature'
  says: sent by the primary user, redeem passes every earlier step at the block and stops only because another account
    signed
  for:
  - what
- id: registry
  call: '0x841dee9e35f30cfba5e02ecd6662c099c614f4eb'
  fn: getAddr(string)(address)
  args:
  - AngelShareNFTCore
  is: '0x9dcb9106f910d1b16ed8c0f04d054036668dab9d'
  says: the registry this contract reads names the NFT contract it burns on
  for:
  - what
- id: in-use
  call: '0x841dee9e35f30cfba5e02ecd6662c099c614f4eb'
  fn: getAddr(string)(address)
  args:
  - AngelShare001NFTDistributor
  is: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  says: the registry names this address as the distributor in use
  for:
  - what
- id: minter
  call: '0x9dcb9106f910d1b16ed8c0f04d054036668dab9d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  is: true
  says: this contract holds the NFT's minter role, which burnToken requires
  for:
  - what
- id: burn-ok
  call: '0x9dcb9106f910d1b16ed8c0f04d054036668dab9d'
  data: '0x7b47ec1a0000000000000000000000000000000000000000000000000000000000000002'
  from: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  is: 0x
  says: the burn redeem makes succeeds at the block when this contract calls it
  for:
  - what
- id: nft-name
  call: '0x9dcb9106f910d1b16ed8c0f04d054036668dab9d'
  fn: name()(string)
  is: Angelshare 001
  says: the NFT is named Angelshare 001
  for:
  - what
- id: supply
  call: '0x9dcb9106f910d1b16ed8c0f04d054036668dab9d'
  fn: totalSupply()(uint256)
  is: 81
  says: 81 of these NFTs exist at the block
  for:
  - evidence-3
  - what
- id: holder
  call: '0x9dcb9106f910d1b16ed8c0f04d054036668dab9d'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0x02b8a1c4f59653096c1d92e81724f4028397f942'
  says: token 2 has a holder at the block
  for:
  - evidence-3
  - what
- id: direct-burn
  call: '0x02b8a1c4f59653096c1d92e81724f4028397f942'
  data: '0x42966c680000000000000000000000000000000000000000000000000000000000000002'
  override:
    '0x02b8a1c4f59653096c1d92e81724f4028397f942':
      code: '0x6342966c6860e01b600052600260045260006000602460006000739dcb9106f910d1b16ed8c0f04d054036668dab9d5af1506318160ddd60e01b6000526020600060046000739dcb9106f910d1b16ed8c0f04d054036668dab9d5afa5060206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000050'
  says: with code placed at the holder of token 2, that account's own burn(2) call lowers the supply from 81 to
    80, with no signature
  for:
  - evidence-3
  - what
- id: burn-stranger
  call: '0x9dcb9106f910d1b16ed8c0f04d054036668dab9d'
  data: '0x42966c680000000000000000000000000000000000000000000000000000000000000002'
  from: '0x000000000000000000000000000000000000d34d'
  reverts_with: caller is not token owner or approved
  says: the NFT's own burn takes the token's owner or an approved account; a stranger is refused
  for:
  - evidence-3
- id: tx
  tx: '0x18e8a2fbbeb9118024ccef4fe6aba9fb2bb65204e9df93e924a76d51b2a6bd2b'
  to: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  ok: true
  says: a real redemption succeeded; it burned token 1
  for:
  - evidence-2
- id: tx-sender
  call: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  data: '0xe32687df00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000fc5200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000022416e67656c53686172653030314e46544469737472696275746f722e72656465656d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413c26ff12f2bbc03303a37eb962b38f513f64dba8f33fa301f96adf0f0589f5c773eef33ff520732a800e4beeb4375c4882765994ccce0116fabfa0866d6adbea1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x069b6bfe91b7f0d8ecf463d27f8656feb414c935'
  at: 17562753
  is: 0x
  says: the same redemption, called by the primary user one block earlier, succeeds
  for:
  - evidence-2
- id: tx-self
  call: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  data: '0xe32687df00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000fc5200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000022416e67656c53686172653030314e46544469737472696275746f722e72656465656d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413c26ff12f2bbc03303a37eb962b38f513f64dba8f33fa301f96adf0f0589f5c773eef33ff520732a800e4beeb4375c4882765994ccce0116fabfa0866d6adbea1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb6a81ef21619d06804d1131138ee02858aee7ca3'
  at: 17562753
  reverts_with: caller is not the primary User
  says: the same redemption sent by the NFT's holder reverts
  for:
  - evidence-2
- id: tx-holder
  call: '0x9dcb9106f910d1b16ed8c0f04d054036668dab9d'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  at: 17562753
  is: '0xb6a81ef21619d06804d1131138ee02858aee7ca3'
  says: the account that signed held token 1 just before the redemption
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xa9988d6e266f52851a8e524f1797904e2ad99eda'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector is in the code, so a holder with code is not asked
  for:
  - what
- id: move-with-code
  call: '0x02b8a1c4f59653096c1d92e81724f4028397f942'
  data: '0x00000000'
  override:
    '0x02b8a1c4f59653096c1d92e81724f4028397f942':
      code: '0x6323b872dd60e01b6000527302b8a1c4f59653096c1d92e81724f4028397f942600452731111111111111111111111111111111111111234602452600260445260006000606460006000739dcb9106f910d1b16ed8c0f04d054036668dab9d5af150636352211e60e01b600052600260045260206000602460006000739dcb9106f910d1b16ed8c0f04d054036668dab9d5af15060206000f3'
  is: '0x0000000000000000000000001111111111111111111111111111111111111234'
  says: with code at the holder, its own transferFrom moves token 2 to an account without code, which is then the
    owner redeem compares with
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a9988d6e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''can only burn the NFT themselves'' is false; a holder with code can move the NFT to
    an account without code, which can sign. Use: Before your account takes real code, redeem, or move the NFT to
    an account without code; do not count a direct burn as a redemption.; what-2: say that whether the team honours
    a direct burn as a redemption is not known. Use for the whole section: The distributor burns an NFT when its
    holder signs with ECDSA. Only the primary user can send that call, and it is  (the card was edited after this
    answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Angelshare''s NFT distributor: the holder signs a redemption and only the primary user sends it.
    Moved from PQ-16 to PQ-19: the holder can move or burn the NFT itself, so nothing is stuck. INFORMATIONAL, liveness,
    no-vouch. Mine after the refuter''s objections: the card says that it is not known whether the team honours
    a direct burn, and the action and justification name the move to an account without code, with a check that
    it works.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Angelshare's NFT distributor: the holder signs a redemption and only the primary user sends it. Moved from PQ-16 to PQ-19: the holder can move or burn"
  claims: "2873528425b09409a63a97759495d7035fb47a94ebba654ee1fa5d731724648f"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: only the primary user sends redeem and earns nothing, so no-vouch stays; the holder loses the signed redemption; checks ok on node"
  claims: "9a810e2f5832823f18178f2aec00454e34758518bd34c9374af66f7f3d7db38f"
related: []
---

## What happens

The distributor burns an NFT when its holder signs with ECDSA. Only the primary user can send that call, a set role that earns nothing, so a holder whose account has real code cannot vouch and redeem fails. The holder can still move or burn the NFT; whether a direct burn counts is not known.

## Evidence

- [redeem](https://etherscan.io/address/0xa9988d6e266f52851a8e524f1797904e2ad99eda#code) accepts calls from the primary user only and requires the recovered signer to be the NFT's owner.
- [A real redemption](https://etherscan.io/tx/0x18e8a2fbbeb9118024ccef4fe6aba9fb2bb65204e9df93e924a76d51b2a6bd2b) was sent by the primary user; the same call reverts when the holder sends it.
- [The NFT's own burn](https://etherscan.io/address/0x9dcb9106f910d1b16ed8c0f04d054036668dab9d) takes its owner's direct call, also from an account with code.

## Reviewer notes

### Mechanism

redeem (AngelShare001NFTDistributor.sol, lines 159-170) requires msg.sender to be primaryUser, looks up the NFT contract in the registry, reads ownerOf(tokenId), and requires that the address ECDSA.recover returns for the message and nonce equals that owner (verify, lines 186-196). It then calls burnToken on the NFT, which needs the minter role this contract holds. It emits nothing and records nothing else. With real code at the holder, ecrecover returns no address and the library reverts. The primary user has no code at the block and calls redeem directly; it is a set role that earns nothing (redeem burns the NFT through burnToken and pays the sender nothing (checks gate, redeem, no-pay)), so under the owner's sender ruling it is a set party that loses nothing if the check fails and no-vouch stays. The holder loses; the primary user only relays. The NFT contract's burn(uint256) lets the owner destroy the token by a direct call: the same effect on chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-16 (the row's issue): the NFT stays in the holder's account and its own burn has the same on-chain effect as redeem, so the signature is not the only way. What Angelshare delivers for a redemption is not on chain; whether it honours a direct burn is not known.
- Ruled out: a closed path: redeem does not read the pause flag, a primary user is set, this contract holds the minter role and 81 NFTs exist; a call from the primary user with another account's signature stops only at the signature.
- Stays no-vouch: the primary user is a set role that sends redeem and earns nothing (checks gate, user-eoa, redeem, no-pay).
- Ruled out: a retired copy: the registry names this address as AngelShare001NFTDistributor, and it holds the NFT's minter role.
- Ruled out: a stored signer key: the only recovery is in verify, called only by redeem, and it compares with the NFT's current owner. mintNft checks a Merkle proof and setRoot stores its root; neither checks a signature.
- Ruled out: an account that vouches first: that needs the primary user to be a contract that calls the holder's wallet before redeem. The SU role can set another primary user; today's is an account without code.
- Ruled out: PQ-15: the signature is checked in the call that uses it, and the contract records no reliance on it.
- Ruled out: fixed gas: the precompile call is Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: the NFT contract's source is not verified on Sourcify or Routescan (Blockscout gave no answer); its burn, burnToken and roles were tested by calls at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the primary user is a set role that sends redeem and earns nothing; stays no-vouch.
