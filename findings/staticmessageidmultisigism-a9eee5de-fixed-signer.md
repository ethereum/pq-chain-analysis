---
id: staticmessageidmultisigism-a9eee5de-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  name: StaticMessageIdMultisigIsm
  code: bytecode
  code_url: https://etherscan.io/address/0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  fn: getOwners()(address[])
  is: ["0xfbe810101064e326f871bf20576d8e42c75d5dd7", "0x7ceda1f4d12cb1e82cb95585fda78ae05e6ea662", "0x9bff7667c1619d4cf9f309f74584b192bc05513b"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0x287cf56e5b1435ae59bf9ce6443f055a0321a063"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000a9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: money-holds-01f80b
  call: "0x9ca8530ca349c966fe9ef903df17a75b8a778927"
  fn: "balanceOf(address)(uint256)"
  args: ["0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353"]
  is: "4849452690429558902409201229"
  at: 26700000
  says: "the route 0x01f80bb8 holds 4,849,452,690.43 LCAI"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353"
  data: "0x0e72cc06000000000000000000000000a9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  from: "0xa95bcce605fd9a6ed570f33e5004af9de4946365"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353"
  data: "0x0e72cc06000000000000000000000000a9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: code-stub
  code: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  is: contract
  bytes: 278
  says: this address holds 278 bytes of code
  for:
  - evidence-2
  - what
- id: code-impl
  code: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  is: contract
  bytes: 3804
  says: the implementation the stub embeds is 3,804 bytes of code
  for:
  - notes
- id: stub-impl
  bytecode: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  has: 73bf25d8d83dfc1fdd094c58b177e8d3ff37cb833b
  says: the stub's code pushes the implementation address and delegatecalls it
  for:
  - evidence-2
  - upgradeable
- id: tail
  bytecode: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  has: 000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000389a41ee30dd967c4446a998cda5915016aaadc700000000000000000000000072e3bd30851320e33b775e018536ee0a4e1609950000000000000000000000001a25ece52e61a16664dd233d0e834abe68d3b31a00000000000000000000000000000000000000000000000000000000000000c0
  says: the stub's code ends with the three validators, threshold 2 and the tail's length
  for:
  - evidence-2
- id: vt
  call: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x389a41ee30dd967c4446a998cda5915016aaadc7'
    - '0x72e3bd30851320e33b775e018536ee0a4e160995'
    - '0x1a25ece52e61a16664dd233d0e834abe68d3b31a'
  - 2
  says: the ISM answers with these three validators and a threshold of 2
  for:
  - evidence-2
  - justification
  - what
- id: mod
  call: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  fn: moduleType()(uint8)
  is: 5
  says: the ISM reports module type 5, the message-id multisig type
  for:
  - notes
- id: recover
  source: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  line: 110
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: each signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  line: 119
  has: require(_validatorIndex < _validatorCount, "!threshold");
  says: a recovered address that is not in the validator list reverts the check
  for:
  - evidence-1
  - what
- id: pure
  source: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  lines:
  - 23
  - 24
  has: public pure override returns (address[] memory, uint8) { return abi.decode(MetaProxy.metadata(), (address[],
    uint8));
  says: the validators and threshold are decoded from the call's own code tail, not from storage
  for:
  - action
  - justification
  - what
- id: noowner
  selector: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  fn: owner()
  absent: true
  says: the code holds no owner function
  for:
  - notes
  - what
- id: noset
  selector: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  fn: setValidators(address[],uint8)
  absent: true
  says: the code holds no function that sets validators
  for:
  - action
  - notes
  - justification
  - what
- id: noupgrade
  selector: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  fn: upgradeTo(address)
  absent: true
  says: the code holds no upgrade function
  for:
  - action
  - notes
  - upgradeable
  - what
- id: no1271
  selector: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - notes
- id: owner-call
  call: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - notes
- id: v1
  code: '0x389a41ee30dd967c4446a998cda5915016aaadc7'
  is: empty
  says: the first validator has no code at the block
  for:
  - justification
  - what
- id: v2
  code: '0x72e3bd30851320e33b775e018536ee0a4e160995'
  is: empty
  says: the second validator has no code at the block
  for:
  - justification
  - what
- id: v3
  code: '0x1a25ece52e61a16664dd233d0e834abe68d3b31a'
  is: empty
  says: the third validator has no code at the block
  for:
  - justification
  - what
- id: refuse
  call: '0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e'
  fn: verify(bytes,bytes)(bool)
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000c300000000000000000000000000000000000000000000000000000000000000d400000000ac6a83e90c7eacb3f9dabda0781265a488765b4084a0ffc16d72096abb0d9a6556f96b9d34863a0511d3ad49f7f97c2a1e5bc6b1a455e66518c664ee553913091c'
  - '0x00000000010000000100000000000000000000000000000000000000000000000000000000000000a10000000200000000000000000000000000000000000000000000000000000000000000b2'
  reverts_with: '!threshold'
  says: a valid signature from a key that is not a validator is refused, so verify recovers and matches ECDSA signatures
  for:
  - evidence-1
  - what
- id: name-src
  source: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 49
  has: contract StaticMessageIdMultisigIsm is
  says: the code this address runs is StaticMessageIdMultisigIsm
  for:
  - name
- id: ecdsa-zero
  source: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 141
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: an empty answer from ecrecover becomes address(0) and an invalid-signature error
  for:
  - what
- id: ecdsa-throw
  source: '0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on that error instead of returning false
  for:
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the pinned EIP text: ecrecover returns nothing when the recovered account has real code'
  for:
  - justification
  - what
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
  - notes
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-a9eee5de, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to fixed-signer: the clone''s validator set is decoded from its own code and no owner, setter
    or upgrade can replace it, so nothing rotates; author a-a9eee5de + refuter r-a9eee5de agree, and the mailbox''s
    owner can only set a new default ISM'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the 278-byte clone decodes three validators at threshold 2 from its own code, all three have no code, verification recovers ECDSA signatures only, and no owner, setter or upgrade can replace one, so two migrations stop message verification."
  claims: "4c4832376b08effdfdb655918a28f0d4114c24522fcf125d3b78a963d65090ea"
- who: "skylenet:T-01a2bf2f-ba7a-7623-b421-fb62aaa2f91f, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks back every claim: the MetaProxy fixes 3 validators with threshold 2 in its code, verify recovers and matches ECDSA signatures, and the route's owner Safe can switch its module."
  claims: "57f09a1f6b17aea086c1008a403400a8d171c055198bc713af3152320462fd45"
---

## What happens

This Hyperlane module passes messages from chain 9200 only when two of its three fixed validators sign. One token route relies on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The code it runs](https://eth.blockscout.com/address/0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b?tab=contract) recovers each signature with ECDSA and requires a match against the stored validators.
- [Its own 278 bytes](https://etherscan.io/address/0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e#code) end with the three validators and threshold 2, which it appends to every call.
- [A contract that relies on it](https://etherscan.io/address/0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353#code) accepts no message from chain 9200 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The 278 bytes at this address are Hyperlane's MetaProxy: 54 bytes that copy the calldata and then the code tail into one buffer and delegatecall a fixed implementation, and a 224-byte tail that is abi.encode(address[] validators, uint8 threshold) followed by its own length. The tail is the set: three validators and threshold 2, appended to every call. The implementation, 0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b (3,804 bytes, StaticMessageIdMultisigIsm), reports module type 5, the message-id multisig type. Its verify(metadata, message) builds the checkpoint digest from the metadata (merkle tree hook, root, index) and the message id, then for each of the threshold signatures calls ECDSA.recover(digest, signatureAt(metadata, i)) and walks the validator list until the recovered address matches, reverting with !threshold otherwise. validatorsAndThreshold is pure: it decodes MetaProxy.metadata(), the calldata tail, so the set is in code, not storage, and no function writes it. The implementation holds only moduleType, PACKAGE_VERSION, verify, signatureCount and validatorsAndThreshold, all pure or view. ECDSA.recover reverts with ECDSA: invalid signature when ecrecover answers nothing, which EIP-8151 makes it do for a signer with real code. A replacement needs a new MetaProxy (a different tail is a different Create2 address) and a repoint by whoever uses this one. Amended text: any account can deliver a message through the Mailbox (Mailbox.sol line 13115), and a relayer does. The recipient loses the message, not the validator, and neither can run the validator's own code to vouch; no function replaces a validator: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not. It can get another module: 1 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks


### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: moved back from fixed/ with unfixed third-party: the recipient of a message cannot make a validator vouch, and no direct call replaces one (#4920).
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
