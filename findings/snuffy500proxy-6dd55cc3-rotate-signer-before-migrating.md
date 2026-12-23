---
id: snuffy500proxy-6dd55cc3-rotate-signer-before-migrating
format: 2
title: Broker buyers lose signed mints unless the signing wallet is replaced first
status: confirmed
severity: INFORMATIONAL
justification: Works until the signing wallet takes real code; the token's owner can first name another broker.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  name: SNUFFY500Proxy
  code: verified
  code_url: https://etherscan.io/address/0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2#code
  proxy_of: '0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcf5439084322598b841c15d421c206232b553e78'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use setBroker to name a broker that signs with another registered wallet, before the current signer takes
  real code.
evidence_level: source
checks:
- id: route
  source: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  file: SNUFFY500Proxy.sol
  line: 28
  has: getCustomSource(0x760d8fd549489d03ac3713df7691c6343992aa824c4e75d3d990e8a5f46d8619)
  says: each call runs the code address that the CXIP registry returns
  for:
  - proxy_of
  - upgradeable
- id: impl
  call: '0xc267d41f81308d7773ecb3bdd863a902acc01ade'
  fn: getCustomSource(bytes32)(address)
  args:
  - '0x760d8fd549489d03ac3713df7691c6343992aa824c4e75d3d990e8a5f46d8619'
  is: '0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2'
  says: the registry returns this SNUFFY500 code at the block
  for:
  - proxy_of
- id: setsource
  source: '0xc267d41f81308d7773ecb3bdd863a902acc01ade'
  file: CxipRegistry.sol
  lines:
  - 147
  - 149
  has: function setCustomSource (string memory name, address source) public onlyOwner
  says: the registry's owner can replace the code
  for:
  - upgradeable
- id: regowner
  call: '0xc267d41f81308d7773ecb3bdd863a902acc01ade'
  fn: owner()(address)
  is: '0xf76119ba666fe838431544cdba513de9b6d851c1'
  says: the registry's owner is a Safe
  for:
  - upgradeable
- id: senders
  source: '0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2'
  file: SNUFFY500.sol
  line: 570
  has: require(isOwner() || msg.sender == getBroker()
  says: mint takes calls from an owner wallet or the broker
  for:
  - evidence-1
- id: signed
  source: '0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2'
  file: SNUFFY500.sol
  lines:
  - 573
  - 587
  has: require(isIdentityWallet(signer)
  says: a caller that is not an owner wallet must pass the signature of a wallet registered in the owner's identity
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2'
  file: SNUFFY500.sol
  lines:
  - 1426
  - 1433
  has: return target == derived;
  says: the signature counts only when ecrecover returns the named signer; no other way of asking the signer
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2'
  file: SNUFFY500.sol
  line: 813
  has: isIdentityWallet(msg.sender)
  says: a registered wallet counts as an owner by its caller address alone
  for:
  - evidence-1
- id: broker
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  fn: getBroker()(address)
  is: '0x079eec7a45b03c34ed06efa710b656d76caf8409'
  says: the broker allowed to mint
  for:
  - evidence-2
  - what
- id: target
  call: '0x079eec7a45b03c34ed06efa710b656d76caf8409'
  fn: getTarget()(address)
  is: '0xe104d65eccdde29dada6b0d22db19942453ff2b0'
  says: the broker runs this NFTBroker code
  for:
  - evidence-2
  - what
- id: pay
  source: '0xe104d65eccdde29dada6b0d22db19942453ff2b0'
  file: NFTBroker.sol
  lines:
  - 229
  - 244
  has: ISNUFFY500(_tokenContract).mint(0, tokenId, tokenData, _admin, verification, msg.sender);
  says: any buyer who passes the sale checks can call payAndMint; the broker names its stored admin wallet as signer
    and the buyer as recipient
  for:
  - evidence-2
  - what
- id: claim
  source: '0xe104d65eccdde29dada6b0d22db19942453ff2b0'
  file: NFTBroker.sol
  lines:
  - 184
  - 199
  has: ISNUFFY500(_tokenContract).mint(1, tokenId, tokenData, _admin, verification, msg.sender);
  says: a wallet with a reserved token calls claimAndMint itself, with the same signer
  for:
  - evidence-2
  - what
- id: signer
  storage: '0x079eec7a45b03c34ed06efa710b656d76caf8409'
  slot: '0x0'
  is: '0x0000000000000000000000000de817bec631f2a08e78a43b3e4fb7d4c99e49aa'
  says: the broker's stored admin, the wallet whose signature it asks for
  for:
  - evidence-2
  - what
- id: registered
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  fn: isOwner()(bool)
  from: '0x0de817bec631f2a08e78a43b3e4fb7d4c99e49aa'
  is: true
  says: 'the signing wallet is registered: the token accepts it as an owner when it calls'
  for:
  - what
- id: keycode
  code: '0x0de817bec631f2a08e78a43b3e4fb7d4c99e49aa'
  is: empty
  says: the signing wallet has no code at the block
  for:
  - what
- id: direct
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  data: '0xc04b7a9b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000270f00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000de817bec631f2a08e78a43b3e4fb7d4c99e49aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de817bec631f2a08e78a43b3e4fb7d4c99e49aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0de817bec631f2a08e78a43b3e4fb7d4c99e49aa'
  is: 0x
  says: a direct mint by the signing wallet to another address passes with an empty signature at the block
  for:
  - evidence-1
- id: badsig
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  data: '0xc04b7a9b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000270f00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000de817bec631f2a08e78a43b3e4fb7d4c99e49aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de817bec631f2a08e78a43b3e4fb7d4c99e49aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x079eec7a45b03c34ed06efa710b656d76caf8409'
  reverts_with: 'CXIP: invalid signature'
  says: the same mint sent by the broker reaches the signature check and fails when no signer is recovered
  for:
  - what
- id: none
  call: '0x079eec7a45b03c34ed06efa710b656d76caf8409'
  fn: totalSupply()(uint256)
  is: 0
  says: the broker lists no token for sale at the block
  for:
  - what
- id: listed
  source: '0xe104d65eccdde29dada6b0d22db19942453ff2b0'
  file: NFTBroker.sol
  line: 232
  has: 'require(_exists(tokenId), "CXIP: token not for sale");'
  says: a paid mint needs a listed token
  for:
  - what
- id: relist
  source: '0xe104d65eccdde29dada6b0d22db19942453ff2b0'
  file: NFTBroker.sol
  lines:
  - 365
  - 369
  has: function setOpenTokens (uint256[] calldata tokens) public onlyOwner
  says: an owner of the broker can list more tokens
  for:
  - what
- id: bowner
  call: '0x079eec7a45b03c34ed06efa710b656d76caf8409'
  fn: owner()(address)
  is: '0xcf5439084322598b841c15d421c206232b553e78'
  says: the broker's owner, which can list tokens
  for:
  - what
- id: ownercode
  code: '0xcf5439084322598b841c15d421c206232b553e78'
  is: empty
  says: the broker's owner has no code
  for:
  - what
- id: ownernonce
  nonce: '0xcf5439084322598b841c15d421c206232b553e78'
  min: 461
  says: the broker's owner has sent transactions
  for:
  - what
- id: upgrade
  source: '0x079eec7a45b03c34ed06efa710b656d76caf8409'
  file: NFTBrokerProxy.sol
  lines:
  - 84
  - 86
  has: function setTarget(address target) public onlyOwner
  says: the broker proxy's owner can replace the broker's code
  for:
  - notes
- id: powner
  call: '0x079eec7a45b03c34ed06efa710b656d76caf8409'
  fn: getOwner()(address)
  is: '0x0de817bec631f2a08e78a43b3e4fb7d4c99e49aa'
  says: the signing wallet itself owns the broker proxy
  for:
  - notes
- id: second
  call: '0xa11bf8acbf121ec32e11ec5d9b80701a0de2530c'
  fn: isWalletRegistered(address)(bool)
  args:
  - '0xcf5439084322598b841c15d421c206232b553e78'
  is: true
  says: a second wallet is registered, so its signatures are accepted too
  for:
  - action
- id: identity
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  fn: getIdentity()(address)
  is: '0xa11bf8acbf121ec32e11ec5d9b80701a0de2530c'
  says: the identity contract whose wallets may sign
  for:
  - notes
- id: tokens
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  fn: totalSupply()(uint256)
  is: 555
  says: tokens exist at the block
  for:
  - notes
- id: setbroker
  source: '0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2'
  file: SNUFFY500.sol
  lines:
  - 219
  - 221
  has: function setBroker(address broker) public onlyOwner
  says: an owner replaces the broker by a direct call; the function takes no signature
  for:
  - action
  - justification
  - what
- id: plain-check
  source: '0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2'
  file: SNUFFY500.sol
  lines:
  - 812
  - 814
  has: return (msg.sender == _owner || msg.sender == _admin || isIdentityWallet(msg.sender));
  says: 'onlyOwner compares the caller only: the owner, the admin or any registered wallet'
  for:
  - what
- id: setbroker-owner
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  data: '0xbf0d0213000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xcf5439084322598b841c15d421c206232b553e78'
  is: 0x
  says: setBroker at this address passes for the token's owner at the block
  for:
  - action
  - justification
  - what
- id: setbroker-other
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  data: '0xbf0d0213000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'CXIP: caller not an owner'
  says: setBroker refuses a caller that is not an owner
  for:
  - what
- id: token-owner
  call: '0x6dd55cc3a318c20d6ac1c570ef814d327351e629'
  fn: owner()(address)
  is: '0xcf5439084322598b841c15d421c206232b553e78'
  says: the token's owner
  for:
  - what
- id: owner-live
  nonce: '0xcf5439084322598b841c15d421c206232b553e78'
  min: 461
  says: the owner's account has sent transactions
  for:
  - notes
- id: owner-eoa
  code: '0xcf5439084322598b841c15d421c206232b553e78'
  is: empty
  says: the owner has no code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6dd55cc3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17, not PQ-19. The signer is a service key whose signatures buyers submit for their
    own mints; its own direct mint is not the buyers'' act. File it under the replaceable-key issue (rotate-signer-before-migrating).;
    unfixed: remove third-party. setBroker(address) at this address replaces the broker and the signer it names
    by a direct call with a plain caller check; it passes at the block for the owner and for the signing wallet.
    The card is covered.; action: name setBroker, for example (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SNUFFY 500 (CXIP): buyers mint through a broker that passes on the signature of a registered wallet.
    Moved from PQ-19 to PQ-17, INFORMATIONAL, liveness, covered: the refuter showed that the signer is a service
    key whose signature buyers submit, and that the token''s owner replaces the broker with setBroker, a direct
    call without a signature. The author had third-party. Mine: the pattern, title, justification, action and notes
    follow the refuter; its checks are on the card.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. SNUFFY 500 (CXIP): buyers mint through a broker that passes on the signature of a registered wallet. Moved from PQ-19 to PQ-17, INFORMATIONAL, liveness"
  claims: "18df0baa9f2e67754294d5a3b815f78b2e0855b576073b7babb0b1e7f33ef407"
related: []
---

## What happens

Buyers can mint through a broker that passes on a signature by one registered wallet. If that wallet takes real code, those mints fail. The token's owner can replace the broker by a direct call. The broker lists no token for sale now; its owner can list more.

## Evidence

- [mint](https://etherscan.io/address/0xf9bb5cb42d6b65ec6dc796eee939700a19e16cf2#code) accepts the broker's call only with an ECDSA signature by a registered wallet; a registered wallet that calls needs none.
- [The broker](https://etherscan.io/address/0xe104d65eccdde29dada6b0d22db19942453ff2b0#code) lets the buyer send the mint and always names its stored admin wallet as the signer.

## Reviewer notes

### Mechanism

The address delegates each call to the code the CXIP registry returns; the registry's owner, a Safe, can replace it. mint (lines 569-608) takes calls from an owner wallet or from the broker. Owner wallets are the owner, the admin and any wallet registered in the owner's identity contract; they need no signature. For the broker, the named signer must be a registered wallet and Signature.Valid must recover it with ecrecover. The broker's payAndMint, claimAndMint and proofOfStakeAndMint are called by the buyer or claimant and name the broker's stored admin, 0x0de8...49aa, as signer. Once that account has real code and does not vouch, the recovery is empty and mint reverts. The buyer loses the mint, not the payment: the whole call reverts. The buyer cannot make the signer vouch. But an owner wallet of the token replaces the broker with setBroker, a plain caller check with no signature, and a new broker names its own signer, so the key is replaceable at this address by a direct call: covered. The signer is a service key whose signature buyers submit for their own mints, so this is the stored-key notice and not a signed shortcut of the signer; that registered wallets can also mint directly does not serve a buyer. The path is dormant for paid mints: the broker lists no token, and its owner can list more.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good: the token's limit is unset, 555 tokens exist, a direct mint passes at the block, and a broker mint gets as far as the signature check. The mintingClosed flag is not read by mint.
- Ruled out: a contract signer asked through ERC-1271: Signature.Valid has only ecrecover (lines 1404-1434).
- Ruled out: a key nobody can replace: the broker has no function dedicated to its signer, but the token's owner wallets can name another broker with setBroker. The broker proxy's owner (the signing wallet itself) can also install new code with setTarget.
- Ruled out: reserved claims: claimAndMint also serves wallets with a reserved token id, which need no listed token. No function lists those wallets, so whether a reservation is still open was not established; the card speaks of listed tokens only.
- Ruled out: the unused-implementation case: this address holds the collection's own state, read through it at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
