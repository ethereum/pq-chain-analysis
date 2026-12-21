---
id: nftfactoryerc721-c33223b6-signed-shortcut-lost
format: 2
title: NFT collection's pausers lose signed pause once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a pauser that moves its account to real code loses the signed pause; its direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc33223b685117679097a54aa85d07f35b8a01878'
  name: NFTFactoryERC721
  code: verified
  code_url: https://etherscan.io/address/0xc33223b685117679097a54aa85d07f35b8a01878#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4633285c38571878fe2155046505e45a6deaedb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pause or unpause by a direct call from the pauser account once it takes real code; signed relays for it
  stop.
evidence_level: source
checks:
- id: verify
  source: '0xc33223b685117679097a54aa85d07f35b8a01878'
  file: NFTFactoryERC721.sol
  lines:
  - 460
  - 469
  has: ecrecover(
  says: verify requires the named user to equal the ECDSA-recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xc33223b685117679097a54aa85d07f35b8a01878'
  file: NFTFactoryERC721.sol
  lines:
  - 425
  - 426
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the relay calls the contract itself with the user's address appended
  for:
  - evidence-1
  - evidence-2
  - what
- id: msgsender
  source: '0xc33223b685117679097a54aa85d07f35b8a01878'
  file: NFTFactoryERC721.sol
  line: 485
  has: if (msg.sender == address(this)) {
  says: msgSender() reads the appended address only in a relayed call
  for:
  - evidence-1
  - justification
  - what
- id: pause
  source: '0xc33223b685117679097a54aa85d07f35b8a01878'
  file: NFTFactoryERC721.sol
  line: 2515
  has: hasRole(PAUSER_ROLE, msgSender()),
  says: pause requires the relayed or direct caller to hold the pauser role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unpause
  source: '0xc33223b685117679097a54aa85d07f35b8a01878'
  file: NFTFactoryERC721.sol
  line: 2532
  has: hasRole(PAUSER_ROLE, msgSender()),
  says: unpause requires the relayed or direct caller to hold the pauser role
  for:
  - action
  - justification
  - what
- id: ctx
  source: '0xc33223b685117679097a54aa85d07f35b8a01878'
  file: NFTFactoryERC721.sol
  line: 727
  has: return msg.sender;
  says: _msgSender() returns msg.sender
  for:
  - evidence-2
  - what
- id: transfer
  source: '0xc33223b685117679097a54aa85d07f35b8a01878'
  file: NFTFactoryERC721.sol
  line: 1906
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers check _msgSender()
  for:
  - evidence-2
  - what
- id: deployer-pauser
  call: '0xc33223b685117679097a54aa85d07f35b8a01878'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x48011bdd1e9c5ce9db5a901828db3720e44fbe4a'
  is: 'true'
  says: the deployer holds the pauser role at the block
  for:
  - action
- id: deployer-code
  code: '0x48011bdd1e9c5ce9db5a901828db3720e44fbe4a'
  is: empty
  says: the pauser account has no code at the block
  for:
  - action
- id: deployer-nonce
  nonce: '0x48011bdd1e9c5ce9db5a901828db3720e44fbe4a'
  is: 63
  says: the pauser account has sent 63 transactions
  for:
  - notes
- id: grants
  logs: '0xc33223b685117679097a54aa85d07f35b8a01878'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 14665436
  to: 14665436
  count: 4
  says: at deployment the deployer got the admin, minter and pauser roles and the factory the minter role
  for:
  - notes
- id: paused
  call: '0xc33223b685117679097a54aa85d07f35b8a01878'
  fn: paused()(bool)
  is: 'false'
  says: the collection is not paused at the block
  for:
  - notes
- id: minted
  call: '0xc33223b685117679097a54aa85d07f35b8a01878'
  fn: current()(uint256)
  is: '61'
  says: 61 tokens are minted
  for:
  - notes
- id: max
  call: '0xc33223b685117679097a54aa85d07f35b8a01878'
  fn: maxSupply()(uint256)
  is: '10800'
  says: the mint cap is 10,800
  for:
  - notes
- id: factory-miner
  call: '0xc33223b685117679097a54aa85d07f35b8a01878'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa952726ef2588ad078edf35b066f7c7406e207cb0003bbaba8cb53eba9553e72'
  - '0x0364985688735f0949711d8a6036e75d07ebb72b'
  is: 'true'
  says: the factory holds the minter role
  for:
  - notes
- id: no-1271
  bytecode: '0xc33223b685117679097a54aa85d07f35b8a01878'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc33223b685117679097a54aa85d07f35b8a01878'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc33223b685117679097a54aa85d07f35b8a01878'
  is: '0'
  says: the collection holds no ETH
  for:
  - notes
- id: self-bal
  call: '0xc33223b685117679097a54aa85d07f35b8a01878'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc33223b685117679097a54aa85d07f35b8a01878'
  is: '0'
  says: the collection holds none of its own tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c33223b6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTFactoryERC721: ECDSA-only relay reaches only pause/unpause (pauser role); pause blocks all
    transfers, so in scope; pausers can call directly; 61 of 10,800 minted, minting open: INFORMATIONAL notice,
    refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Only pause/unpause (NFTFactoryERC721.sol:2515, 2532) use msgSender() after the ECDSA-checked relay (425-426); direct pause() stays open, no ERC-1271 or other path, no duplicate."
  claims: "a70c7bb8a02810015a8da3d76b48bfc439c119429f0224ff7316bbf46e9ddc4a"
related: []
---

## What happens

This NFT collection relays a call when an ECDSA signature recovers the account it names. Only pause and unpause act for that account, for a pauser; transfers see the collection itself. A pauser whose account takes real code loses the relay but can call directly; an EIP-7702 delegation still works.

## Evidence

- [pause](https://etherscan.io/address/0xc33223b685117679097a54aa85d07f35b8a01878#code) checks the pauser role of the account the ECDSA-checked relay appends to the call.
- [transferFrom](https://etherscan.io/address/0xc33223b685117679097a54aa85d07f35b8a01878#code) checks msg.sender, which in a relayed call is the collection, so a holder's signature moves nothing.

## Reviewer notes

### Mechanism

executeMetaTransactionWithExternalNonce (lines 396-431) requires verify (lines 453-470: userAddress != 0 and userAddress == ecrecover of the EIP-712 MetaTransaction hash), checks and bumps the user's nonce, then calls address(this) with the user address appended (lines 425-426). ContextMixin.msgSender (lines 480-498) reads that appended address when msg.sender is the contract, but only pause and unpause (lines 2513-2536) use it, each requiring PAUSER_ROLE. Every other caller check uses Context._msgSender, which returns msg.sender (line 727), the collection itself in a relayed call: ERC721 transfers and approvals, burn, onlyRole (minting), onlyOwner and onlyFactory. The collection holds no role, so a relay can only pause or unpause, and only for a pauser. At the block the deployer 0x48011bdd1e9c5ce9db5a901828db3720e44fbe4a holds PAUSER_ROLE, MINER_ROLE and the admin role, is an account with no code and has sent 63 transactions; it never used the relay (nonce 0). The contract is not paused, 61 of 10,800 tokens are minted, and minting stays open through the factory 0x0364985688735f0949711d8a6036e75d07ebb72b, which holds MINER_ROLE. Role grants after the deploy block were not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor 20c13b0b is in the runtime code.
- Ruled out: a holder's signed transfer or approval: those check _msgSender(), which is msg.sender, the collection itself during a relay.
- Ruled out: a stored signing key (PQ-17): the signature is the relayed account's own, and the role check is on the same account a direct call presents.
- Ruled out: a fixed gas amount: verify uses Solidity's ecrecover, which forwards all gas.
- Ruled out: holdings: the address holds no ETH and none of its own tokens at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
