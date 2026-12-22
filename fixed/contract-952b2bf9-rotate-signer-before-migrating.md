---
id: contract-952b2bf9-rotate-signer-before-migrating
format: 2
title: Linkdrop claim links stop working if their signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the master can add a new signer before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  code: bytecode
  code_url: https://etherscan.io/address/0x952b2bf9626ee9bdae11731be833d4f048595958#code
  proxy_of: '0x0169e8ef3e2d497f0cd7e9394eb7a42e8f68a18e'
  copies: 1
  upgradeable: 'no'
  admin: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
value:
  usd: 56
  whose: operator
  basis: held
activity: {}
impact: funds-locked
action: Withdraw the ETH before the master's account takes code; before a signer's does, add a new signer and remove
  the old.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  has: 363d3d373d3d3d363d730169e8ef3e2d497f0cd7e9394eb7a42e8f68a18e5af4
  says: the address is a minimal clone that runs the code at 0x0169…8a18e
  for:
  - what
- id: sigerr
  bytecode: '0x0169e8ef3e2d497f0cd7e9394eb7a42e8f68a18e'
  has: 496e76616c6964206c696e6b64726f70207369676e6572207369676e6174757265
  says: the code holds the revert reason Invalid linkdrop signer signature
  for:
  - evidence-1
- id: ethmsg
  bytecode: '0x0169e8ef3e2d497f0cd7e9394eb7a42e8f68a18e'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the code builds the Ethereum signed-message prefix that ECDSA signatures of links use
  for:
  - what
- id: no1271
  selector: '0x0169e8ef3e2d497f0cd7e9394eb7a42e8f68a18e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - what
- id: no1271old
  selector: '0x0169e8ef3e2d497f0cd7e9394eb7a42e8f68a18e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: ver-none
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: verifyLinkdropSignerSignature(uint256,address,uint256,uint256,address,bytes)(bool)
  args:
  - 1000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 2000000000
  - '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  - '0x604ce231fe301ffd4b04f99267088564a1c0a055ece8a52209a930a4080b3e0e2f5783c589e93dd405e4a47e9f2d4c87d1b14c87400f84e411e1b588e77d1e321b'
  is: false
  says: a link signed by a test key that is not a signer does not verify
  for:
  - what
- id: ver-signer
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: verifyLinkdropSignerSignature(uint256,address,uint256,uint256,address,bytes)(bool)
  args:
  - 1000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 2000000000
  - '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  - '0x604ce231fe301ffd4b04f99267088564a1c0a055ece8a52209a930a4080b3e0e2f5783c589e93dd405e4a47e9f2d4c87d1b14c87400f84e411e1b588e77d1e321b'
  override:
    '0x952b2bf9626ee9bdae11731be833d4f048595958':
      stateDiff:
        '0xdc7650c48de5cf00f484bb70bd6c7e289f258724008a4ca733979e35bcd7fb94': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: 'with the test key set in the slot-4 signer list, the same signature verifies: the recovered address is
    looked up there'
  for:
  - justification
  - what
- id: claim-none
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: claim(uint256,address,uint256,uint256,address,bytes,address,bytes,address,uint256)(bool)
  args:
  - 1000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 2000000000
  - '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  - '0x604ce231fe301ffd4b04f99267088564a1c0a055ece8a52209a930a4080b3e0e2f5783c589e93dd405e4a47e9f2d4c87d1b14c87400f84e411e1b588e77d1e321b'
  - '0x3333333333333333333333333333333333333333'
  - '0x45010dfa6e398e6c16fa11756a07cd7868a696a4aa083c2ceec3fc26d0e3b3a57524f9c6e7096c204c4a6626dddc54a768668d0cbb3ece657e79409e5b681d921b'
  - '0x3333333333333333333333333333333333333333'
  - 0
  from: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  reverts_with: Invalid linkdrop signer signature
  says: a claim sent by the factory with that link is refused while the key is not a signer
  for:
  - evidence-1
  - what
- id: claim-signer
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: claim(uint256,address,uint256,uint256,address,bytes,address,bytes,address,uint256)(bool)
  args:
  - 1000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 2000000000
  - '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  - '0x604ce231fe301ffd4b04f99267088564a1c0a055ece8a52209a930a4080b3e0e2f5783c589e93dd405e4a47e9f2d4c87d1b14c87400f84e411e1b588e77d1e321b'
  - '0x3333333333333333333333333333333333333333'
  - '0x45010dfa6e398e6c16fa11756a07cd7868a696a4aa083c2ceec3fc26d0e3b3a57524f9c6e7096c204c4a6626dddc54a768668d0cbb3ece657e79409e5b681d921b'
  - '0x3333333333333333333333333333333333333333'
  - 0
  from: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  override:
    '0x952b2bf9626ee9bdae11731be833d4f048595958':
      stateDiff:
        '0xdc7650c48de5cf00f484bb70bd6c7e289f258724008a4ca733979e35bcd7fb94': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: 'the same claim sent by the factory pays out once the key is a signer: no other guard of the campaign closes
    it'
  for:
  - evidence-1
  - what
- id: claim-other
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: claim(uint256,address,uint256,uint256,address,bytes,address,bytes,address,uint256)(bool)
  args:
  - 1000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 2000000000
  - '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  - '0x604ce231fe301ffd4b04f99267088564a1c0a055ece8a52209a930a4080b3e0e2f5783c589e93dd405e4a47e9f2d4c87d1b14c87400f84e411e1b588e77d1e321b'
  - '0x3333333333333333333333333333333333333333'
  - '0x45010dfa6e398e6c16fa11756a07cd7868a696a4aa083c2ceec3fc26d0e3b3a57524f9c6e7096c204c4a6626dddc54a768668d0cbb3ece657e79409e5b681d921b'
  - '0x3333333333333333333333333333333333333333'
  - 0
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x952b2bf9626ee9bdae11731be833d4f048595958':
      stateDiff:
        '0xdc7650c48de5cf00f484bb70bd6c7e289f258724008a4ca733979e35bcd7fb94': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Only factory
  says: anyone but the factory is refused
  for:
  - what
- id: paused
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: paused()(bool)
  is: false
  says: the campaign is not paused
  for:
  - what
- id: master
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: linkdropMaster()(address)
  is: '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  says: the campaign's master
  for:
  - action
- id: sig-master
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  is: true
  says: the master's key is a signer
  for:
  - justification
  - what
- id: sig-2
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x5df8383df01cf9148f75cb3a22754f2d435d71da'
  is: true
  says: a second key, added by the master, is a signer
  for:
  - what
- id: addtx
  tx: '0x39e1c5fc7b917be76b3593c647ed0e0b24e7ff9b006f92bf920d08b9e4b3f22b'
  to: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  ok: true
  says: the master's addSigner transaction that added the second key succeeded
  for:
  - notes
- id: code-master
  code: '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  is: empty
  says: the master's account has no code
  for:
  - action
- id: code-2
  code: '0x5df8383df01cf9148f75cb3a22754f2d435d71da'
  is: empty
  says: the second signer's account has no code
  for:
  - notes
- id: nonce-master
  nonce: '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  is: 1314
  says: the master's key has sent 1,314 transactions
  for:
  - notes
- id: add
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: addSigner(address)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  from: '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  is: true
  says: the master can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-other
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: addSigner(address)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: Only linkdrop master or factory
  says: only the master or the factory can add a signer
  for:
  - evidence-2
  - what
- id: remove
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: removeSigner(address)(bool)
  args:
  - '0x5df8383df01cf9148f75cb3a22754f2d435d71da'
  from: '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  is: true
  says: the master can remove a signer
  for:
  - action
  - evidence-2
- id: remove-other
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: removeSigner(address)(bool)
  args:
  - '0x5df8383df01cf9148f75cb3a22754f2d435d71da'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: Only linkdrop master
  says: only the master can remove a signer
  for:
  - evidence-2
- id: withdraw
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: withdraw()(bool)
  from: '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  is: true
  says: the master can withdraw the ETH held
  for:
  - action
  - evidence-2
  - whose
- id: withdraw-other
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: withdraw()(bool)
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: Only linkdrop master
  says: only the master can withdraw
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x952b2bf9626ee9bdae11731be833d4f048595958'
  is: 31000000000000000
  says: the campaign holds 0.031 ETH
  for:
  - evidence-2
  - whose
- id: owner
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: owner()(address)
  is: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  says: the campaign's owner is the factory that deployed it
  for:
  - evidence-2
- id: relayer
  call: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  fn: isRelayer(address)(bool)
  args:
  - '0xd54f7e7ddc18a8354fe29506f609d46a662e8a76'
  is: true
  says: 0xd54f…8a76 is a relayer of the factory
  for:
  - evidence-3
  - what
- id: relayer-tx
  tx: '0x5707fcc7875f3639edb10c8bf2653b6bd4d0eef94020af9eeaeafb779d161efb'
  to: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  ok: true
  says: that relayer sent factory claims
  for:
  - evidence-3
- id: relayer-code
  code: '0xd54f7e7ddc18a8354fe29506f609d46a662e8a76'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the relayer's account carries an EIP-7702 delegation at the block
  for:
  - evidence-3
  - what
- id: fclaim-relayer
  call: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  fn: claim(uint256,address,uint256,uint256,address,address,uint256,bytes,address,bytes)(bool)
  args:
  - 1000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 2000000000
  - '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  - '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  - 1
  - '0x604ce231fe301ffd4b04f99267088564a1c0a055ece8a52209a930a4080b3e0e2f5783c589e93dd405e4a47e9f2d4c87d1b14c87400f84e411e1b588e77d1e321b'
  - '0x3333333333333333333333333333333333333333'
  - '0x45010dfa6e398e6c16fa11756a07cd7868a696a4aa083c2ceec3fc26d0e3b3a57524f9c6e7096c204c4a6626dddc54a768668d0cbb3ece657e79409e5b681d921b'
  from: '0xd54f7e7ddc18a8354fe29506f609d46a662e8a76'
  override:
    '0x952b2bf9626ee9bdae11731be833d4f048595958':
      stateDiff:
        '0xdc7650c48de5cf00f484bb70bd6c7e289f258724008a4ca733979e35bcd7fb94': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a valid factory claim for this campaign sent by that relayer reverts at the block
  for:
  - evidence-3
  - what
- id: fclaim-nocode
  call: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  fn: claim(uint256,address,uint256,uint256,address,address,uint256,bytes,address,bytes)(bool)
  args:
  - 1000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 2000000000
  - '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  - '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  - 1
  - '0x604ce231fe301ffd4b04f99267088564a1c0a055ece8a52209a930a4080b3e0e2f5783c589e93dd405e4a47e9f2d4c87d1b14c87400f84e411e1b588e77d1e321b'
  - '0x3333333333333333333333333333333333333333'
  - '0x45010dfa6e398e6c16fa11756a07cd7868a696a4aa083c2ceec3fc26d0e3b3a57524f9c6e7096c204c4a6626dddc54a768668d0cbb3ece657e79409e5b681d921b'
  from: '0xd54f7e7ddc18a8354fe29506f609d46a662e8a76'
  override:
    '0x952b2bf9626ee9bdae11731be833d4f048595958':
      stateDiff:
        '0xdc7650c48de5cf00f484bb70bd6c7e289f258724008a4ca733979e35bcd7fb94': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xd54f7e7ddc18a8354fe29506f609d46a662e8a76':
      code: 0x
  is: true
  says: the same factory claim succeeds when the relayer's account has no code
  for:
  - evidence-3
  - what
- id: fclaim-other
  call: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  fn: claim(uint256,address,uint256,uint256,address,address,uint256,bytes,address,bytes)(bool)
  args:
  - 1000000000000000
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 2000000000
  - '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  - '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  - 1
  - '0x604ce231fe301ffd4b04f99267088564a1c0a055ece8a52209a930a4080b3e0e2f5783c589e93dd405e4a47e9f2d4c87d1b14c87400f84e411e1b588e77d1e321b'
  - '0x3333333333333333333333333333333333333333'
  - '0x45010dfa6e398e6c16fa11756a07cd7868a696a4aa083c2ceec3fc26d0e3b3a57524f9c6e7096c204c4a6626dddc54a768668d0cbb3ece657e79409e5b681d921b'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x952b2bf9626ee9bdae11731be833d4f048595958':
      stateDiff:
        '0xdc7650c48de5cf00f484bb70bd6c7e289f258724008a4ca733979e35bcd7fb94': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Only relayer
  says: the factory refuses a claim from anyone who is not a relayer
  for:
  - what
- id: fowner
  call: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  fn: owner()(address)
  is: '0xa048fc2513baa9a51075ba11f56bfa29aa829f9e'
  says: the factory's owner
  for:
  - what
- id: fowner-code
  code: '0xa048fc2513baa9a51075ba11f56bfa29aa829f9e'
  is: empty
  says: the factory's owner is a key account with no code
  for:
  - what
- id: fowner-nonce
  nonce: '0xa048fc2513baa9a51075ba11f56bfa29aa829f9e'
  is: 5
  says: the factory owner's key has sent 5 transactions
  for:
  - notes
- id: addrelayer
  call: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  fn: addRelayer(address)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  from: '0xa048fc2513baa9a51075ba11f56bfa29aa829f9e'
  is: true
  says: the factory's owner can add a relayer
  for:
  - evidence-3
  - what
- id: addrelayer-other
  call: '0x5abdfcf089573c4e588e7278277e104e45b0fda9'
  fn: addRelayer(address)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  from: '0x3333333333333333333333333333333333333333'
  reverts: true
  says: anyone else cannot add a relayer
  for:
  - evidence-3
  - what
- id: withdraw-code
  call: '0x952b2bf9626ee9bdae11731be833d4f048595958'
  fn: withdraw()(bool)
  from: '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b'
  override:
    '0x6c0f58ad4eb24da5769412bf34ddee698c4d185b':
      code: '0x600160005500'
  reverts: true
  says: 'a simulated receive path that writes storage reverts the 2,300-gas withdraw: a simulation, not named
    code'
  for:
  - action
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
- who: r-952b2bf9, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: withdraw() pays the master with a 2,300-gas stipend, so the card must tell the master
    to withdraw the ETH before its own account takes code; adding a signer is not enough; impact: for an unprepared
    master the only exit it controls alone is that 2,300-gas transfer and claims need a working relayer (none known
    today), so impact should be funds-locked, not liveness (the card was edited after this answer)'
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter objected (withdraw pays the master by a 2,300-gas transfer: funds-locked) and the card check
    found ''cannot withdraw'' too broad; both fixed with a check simulating a master whose code needs over 2,300
    gas. Candidate INFORMATIONAL PQ-17, dormant.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer-list ECDSA gate shown by claim-none/claim-signer overrides; not paused, known relayer reverts, owner can addRelayer; master add/remove/withdraw and 2,300-gas withdraw checked"
  claims: "1c17d0c9a1643847d4245a94b242cc2d3751468c82addbc5cfd782251c758267"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the master''s withdraw pays the master itself — the holder sends the push and its own withdrawal runs the holder''s code first, so the push arrives warm (the owners'' option-B ruling, #3455); the withdraw-code check''s storage-writing stub was a simulation, not the master''s named receive code, and the claims side leaves the held ETH with the master, whose exit does not lock'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok, and the option-B ground holds: only the master can call withdraw, the withdraw-code check itself shows the push goes to the master (overriding the master's account code reverted the withdraw), the master is an empty account at the block and the storage-writing stub was an author simulation, not named receive code; the signer list is rotatable by the master (addSigner/removeSigner behind plain caller checks), so PQ-17 is covered."
  claims: "62690b51a1d87ae6baf47fecb97aa7557a0868d92d6a378bee7baaf568a86995"
related: []
---

## What happens

This Linkdrop campaign pays links a stored signer approved by ECDSA; it is not paused. Claims need a factory relayer: the known one fails; the factory owner can add one. A signer with code loses its links (the master can add one); a master whose code needs >2,300 gas to take ETH cannot withdraw.

## Evidence

- The [campaign](https://etherscan.io/address/0x952b2bf9626ee9bdae11731be833d4f048595958#code) refuses a claim whose ECDSA signer is not in its signer list; the same claim pays once the key is listed.
- Only the [master](https://etherscan.io/address/0x6c0f58ad4eb24da5769412bf34ddee698c4d185b) or the factory can add a signer; only the master can remove one or withdraw the 0.031 ETH held.
- The factory's [relayer](https://etherscan.io/address/0xd54f7e7ddc18a8354fe29506f609d46a662e8a76) carries an EIP-7702 delegation and its claims revert; the [factory](https://etherscan.io/address/0x5abdfcf089573c4e588e7278277e104e45b0fda9#code)'s owner can add a relayer.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code at 0x0169…8a18e; read from its bytecode, selectors and simulated calls. claim and claimERC721 accept calls only from the factory (owner() = 0x5abd…fda9). They hash the link parameters with version 1, chain id 1, the link id and the campaign address, add the Ethereum signed-message prefix, recover the signer with ECDSA and require isLinkdropSigner[signer] (mapping at slot 4); a second recovery checks that the link key signed the receiver. A test key's signature fails, and passes once its slot-4 entry is set by state override, both through verifyLinkdropSignerSignature and through claim from the factory. The factory's claim accepts only relayers (Only relayer) and forwards to the campaign; the relayer 0xd54f…8a76 now has an EIP-7702 delegation and the same claim it sends reverts, while it succeeds with that account's code removed. The factory owner, a key account, can addRelayer. addSigner (master or factory) and removeSigner, withdraw and pause (master) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a rated finding: the master can cancel unclaimed links and withdraw the ETH without migrating, so no party relies on a signature the signer cannot take back; no replay of this code is on record.
- Ruled out: an unused address: the clone is initialized with its own master, holds 0.031 ETH and got an addSigner transaction from its master.
- Ruled out: token holdings: Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to this address up to the block (a lead only); the card says nothing about tokens.
- Ruled out: the relayer's failing claim is a state of today caused by its EIP-7702 delegation, not by EIP-8151; it is stated as the path's state, not as a separate finding.

### Questions

- Which addresses are relayers of the factory 0x5abd…fda9 at the block (its relayer-added events)? Only 0xd54f…8a76 was checked.
- Which team runs the factory 0x5abd…fda9? Its code is unverified and no Linkdrop page names it, so contract.project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: moved under the owners' option-B ruling (#3455): the master's own withdrawal sends the push to itself and runs its code first; the withdraw-code check's stub was a simulated receive path, not named receive code, so the exit does not lock.