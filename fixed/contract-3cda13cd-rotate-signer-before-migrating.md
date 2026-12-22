---
id: contract-3cda13cd-rotate-signer-before-migrating
format: 2
title: 'apxUSD-USDC CoW order contract: rotate the order signer before real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an order signer moves to real code; the admin Safe can grant role 43 to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cda13cdab0c80339980721822689d998eca761a'
  code: decompiled
  code_url: code/0xc387b1800a78958e86460e9bcca1ead83bf9ce0b3abd96ce6933ac9c1d480bf1.sol
  copies: 2
  family: 9693f5f50a65b5f7068078e2bb56d40a
  upgradeable: 'no'
value:
  usd: 554057
  whose: operator
  basis: held
activity:
  txs_90d: 2841
impact: liveness
action: Grant role 43 to a new order-signing key and revoke the old one before a signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: ivs
  bytecode: '0x3cda13cdab0c80339980721822689d998eca761a'
  has: 5b5f8054600160a81b900460ff161561064357506001600160e01b03196106d6565b60405163199ed7c960e11b8152309063333daf929061066a90879087908790600401611bd9565b602060405180830381865afa
  says: isValidSignature returns 0xffffffff when paused, else asks this contract's own order check (0x333daf92)
    by a static call
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x3cda13cdab0c80339980721822689d998eca761a'
  has: 5b5f3330146106ec57505f6106d6565b5f546001600160a01b031660405163a166aa8960e01b81523060048201526001600160a01b03919091169063a166aa8990602401602060405180830381865afa
  says: the order check runs only when called by this contract and asks the access manager whether this contract
    is closed
  for:
  - evidence-1
  - what
- id: hash
  bytecode: '0x3cda13cdab0c80339980721822689d998eca761a'
  has: 7fd5a25ba2e97094ad7d83dc28a6572da797d6b3e7fc6663bd93efb789fc17e48982526101a08220915260405161190160f01b8152600281019290925260228201526042902090565b14610d1757
  says: it rebuilds the CoW Protocol order hash (GPv2 order type hash, settlement domain) and refuses a mismatch
  for:
  - what
- id: sigck
  bytecode: '0x3cda13cdab0c80339980721822689d998eca761a'
  has: 5b5f5f5f5f61107b856115eb565b9250925092508260ff165f03611096575f935050505061115556
  says: the signature is recovered with ECDSA; a recovery error refuses the order
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x3cda13cdab0c80339980721822689d998eca761a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a static call to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: hasrole
  bytecode: '0x3cda13cdab0c80339980721822689d998eca761a'
  has: 5b5f80546001600160a01b03166040516368fc2b7760e11b8152602b60048201526001600160a01b038581166024830152919091169063d1f856ee906044016040805180830381865afa
  says: the recovered address must hold role 43 (0x2b) in the access manager (slot 0), asked with hasRole
  for:
  - evidence-1
  - what
- id: auth
  call: '0x3cda13cdab0c80339980721822689d998eca761a'
  fn: authority()(address)
  is: '0xe65a5868542dfe3ab13134C550b7fc6fFD0c1bbB'
  says: this contract's access manager
  for:
  - evidence-1
- id: paused
  call: '0x3cda13cdab0c80339980721822689d998eca761a'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the contract is not paused at the block
  for:
  - what
- id: open
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0xa166aa890000000000000000000000003cda13cdab0c80339980721822689d998eca761a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the access manager has not closed this contract
  for:
  - what
- id: signerrole
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0xd1f856ee000000000000000000000000000000000000000000000000000000000000002b0000000000000000000000008a3fcb61e48984998daf6caa5b5184c6b9967445'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 0x8a3fcb61e48984998daf6caa5b5184c6b9967445 holds role 43 with no delay
  for:
  - evidence-2
  - justification
- id: scode
  code: '0x8a3fcb61e48984998daf6caa5b5184c6b9967445'
  is: empty
  says: the order signer is a plain account today
  for:
  - notes
- id: snonce
  nonce: '0x8a3fcb61e48984998daf6caa5b5184c6b9967445'
  is: 1774
  says: the order signer has nonce 1774
  for:
  - notes
- id: roleadmin
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  fn: getRoleAdmin(uint64)(uint64)
  args:
  - '43'
  is: '0'
  says: role 43 is administered by the admin role 0
  for:
  - action
  - evidence-3
  - justification
- id: grantdelay
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  fn: getRoleGrantDelay(uint64)(uint32)
  args:
  - '43'
  is: '0'
  says: a grant of role 43 takes effect at once
  for:
  - action
  - evidence-3
- id: safeadmin
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0xd1f856ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d178ce047041cc3b200d5d8a3af2c7745535af1'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 0x0d178ce047041cc3b200d5d8a3af2c7745535af1 holds the admin role with no delay
  for:
  - action
  - evidence-3
  - justification
- id: safecode
  code: '0x0d178ce047041cc3b200d5d8a3af2c7745535af1'
  is: contract
  says: the admin is a contract (a Safe proxy)
  for:
  - evidence-3
- id: safever
  call: '0x0d178ce047041cc3b200d5d8a3af2c7745535af1'
  fn: VERSION()(string)
  is: 1.5.0
  says: the admin is a Safe 1.5.0
  for:
  - evidence-3
- id: safethr
  call: '0x0d178ce047041cc3b200d5d8a3af2c7745535af1'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs three owner approvals
  for:
  - evidence-3
- id: grant
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0x25c471a0000000000000000000000000000000000000000000000000000000000000002b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0d178ce047041cc3b200d5d8a3af2c7745535af1'
  is: 0x
  says: the admin Safe can grant role 43 to a new key at the block
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0xb7d2b162000000000000000000000000000000000000000000000000000000000000002b0000000000000000000000008a3fcb61e48984998daf6caa5b5184c6b9967445'
  from: '0x0d178ce047041cc3b200d5d8a3af2c7745535af1'
  is: 0x
  says: the admin Safe can revoke role 43 from the current signer at the block
  for:
  - action
  - evidence-3
  - justification
- id: grantdenied
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0x25c471a0000000000000000000000000000000000000000000000000000000000000002b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8a3fcb61e48984998daf6caa5b5184c6b9967445'
  reverts_with: '0xf07e038f0000000000000000000000008a3fcb61e48984998daf6caa5b5184c6b99674450000000000000000000000000000000000000000000000000000000000000000'
  says: the order signer itself cannot grant the role
  for:
  - evidence-3
- id: base
  call: '0x3cda13cdab0c80339980721822689d998eca761a'
  data: '0xec342ad0'
  is: '0x00000000000000000000000098a878b1cd98131b271883b390f68d2c90674665'
  says: the contract's first trading token is 0x98a878b1cd98131b271883b390f68d2c90674665
  for:
  - what
- id: quote
  call: '0x3cda13cdab0c80339980721822689d998eca761a'
  data: '0x9c579839'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: its second trading token is USDC
  for:
  - what
- id: apxname
  call: '0x98a878b1cd98131b271883b390f68d2c90674665'
  fn: symbol()(string)
  is: apxUSD
  says: that token's symbol is apxUSD
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3cda13cdab0c80339980721822689d998eca761a'
  is: '554197182764'
  says: the contract holds 554,197.18 USDC
  for:
  - what
- id: apxbal
  call: '0x98a878b1cd98131b271883b390f68d2c90674665'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3cda13cdab0c80339980721822689d998eca761a'
  is: '11754760742187500000000'
  says: the contract holds 11,754.76 apxUSD
  for:
  - notes
- id: relayer
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x3cda13cdab0c80339980721822689d998eca761a'
  - '0xc92e8bdf79f0507f65a392b0ab4667716bfe0110'
  is: '115792089237316195423570985008687907853269984665640564039457583991205624840914'
  says: the CoW Protocol vault relayer may pull this contract's USDC
  for:
  - what
- id: tx
  tx: '0x134b783f0c77d87c5dead79bdf531ba4662cf341efad3d7bf917b0489235916a'
  to: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  ok: true
  says: a real CoW settlement whose one trade is this contract's ERC-1271 order
  for:
  - evidence-2
- id: rp-today
  replay: '0x134b783f0c77d87c5dead79bdf531ba4662cf341efad3d7bf917b0489235916a'
  run: today
  ok: true
  says: the settlement passes today
  for:
  - evidence-2
- id: rp-8151
  replay: '0x134b783f0c77d87c5dead79bdf531ba4662cf341efad3d7bf917b0489235916a'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: rp-code
  replay: '0x134b783f0c77d87c5dead79bdf531ba4662cf341efad3d7bf917b0489235916a'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 with real code at the order signer
  for:
  - evidence-2
  - what
- id: rp-deleg
  replay: '0x134b783f0c77d87c5dead79bdf531ba4662cf341efad3d7bf917b0489235916a'
  run: eip8151_signer_delegated
  ok: true
  says: it passes when the order signer holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: wrole
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0x6d5115bd0000000000000000000000003cda13cdab0c80339980721822689d998eca761a06b091f900000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000002c'
  says: withdrawTokens needs role 44
  for:
  - whose
- id: wsafe
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0xd1f856ee000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000d178ce047041cc3b200d5d8a3af2c7745535af1'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the admin Safe holds role 44 with no delay
  for:
  - whose
- id: withdraw
  call: '0x3cda13cdab0c80339980721822689d998eca761a'
  data: '0x06b091f9000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x0d178ce047041cc3b200d5d8a3af2c7745535af1'
  is: 0x
  says: the admin Safe can withdraw USDC directly, without a signature, at the block
  for:
  - whose
- id: wdenied
  call: '0x3cda13cdab0c80339980721822689d998eca761a'
  data: '0x06b091f9000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x068ca9d8000000000000000000000000000000000000000000000000000000000000dead'
  says: an account without role 44 cannot withdraw
  for:
  - whose
- id: receiver
  call: '0x3cda13cdab0c80339980721822689d998eca761a'
  fn: withdrawReceiver()(address)
  is: '0x162c92aAca2825B3763A9bc5d8FbF52f5f902AB5'
  says: withdrawals go to this receiver, set by the contract's team
  for:
  - whose
- id: nopresign
  bytecode: '0x3cda13cdab0c80339980721822689d998eca761a'
  absent: true
  says: the contract never calls the settlement's setPreSignature, so it has no signature-free way to place an order
  has: ec6cb13f
  for:
  - notes
- id: k2role
  call: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  data: '0xd1f856ee000000000000000000000000000000000000000000000000000000000000002b000000000000000000000000643078d05d486976e0dbe699774e5cbee2cf9c67'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 0x643078d05d486976e0dbe699774e5cbee2cf9c67 also holds role 43 with no delay
  for:
  - notes
- id: k2code
  code: '0x643078d05d486976e0dbe699774e5cbee2cf9c67'
  is: empty
  says: the second order signer is a plain account
  for:
  - notes
- id: k2nonce
  nonce: '0x643078d05d486976e0dbe699774e5cbee2cf9c67'
  is: 0
  says: the second order signer has nonce 0
  for:
  - notes
- id: grant1
  logs: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  topic: '0xf98448b987f1428e0e230e1f3c6e2ce15b5693eaf31827fbd0b1ec4b424ae7cf'
  topics:
  - '0x000000000000000000000000000000000000000000000000000000000000002b'
  from: 26227656
  to: 26229655
  count: 1
  has: 8a3fcb61e48984998daf6caa5b5184c6b9967445
  says: role 43 was granted to 0x8a3fcb61e48984998daf6caa5b5184c6b9967445 at block 26,228,031
  for:
  - notes
- id: grant2
  logs: '0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb'
  topic: '0xf98448b987f1428e0e230e1f3c6e2ce15b5693eaf31827fbd0b1ec4b424ae7cf'
  topics:
  - '0x000000000000000000000000000000000000000000000000000000000000002b'
  from: 26359000
  to: 26360999
  count: 1
  has: 643078d05d486976e0dbe699774e5cbee2cf9c67
  says: role 43 was granted to 0x643078d05d486976e0dbe699774e5cbee2cf9c67 at block 26,359,441
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cda13cd, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified CoW trading contract (bytecode evidence, candidate; 554,197 USDC and 11,754.76 apxUSD,
    the operator''s). isValidSignature (unless paused) requires a type-1 signature, rebuilds the CoW order hash,
    recovers ECDSA (all gas) and requires role 43 in access manager 0xe65a...1bbb; no ERC-1271 to the signer. Re-rated
    LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: the admin Safe 0x0d17...5af1 (3-of-9, role 0, no
    delay) can grant and revoke role 43; holders are 0x8a3f...7445 and 0x6430...9c67 only (both refuter and author
    read every grant/revoke since the manager''s first block, 26,227,656). Funds leave directly via withdrawTokens
    (role 44) to the withdraw receiver. Replay 0x134b...916a passes under EIP-8151 alone, fails with code at the
    signer, passes with a delegation. Copy (the other address with this code) not named in the dossier. Refuter
    agreed with no objection.'
related: []
---

## What happens

This contract trades apxUSD and USDC on CoW Protocol; it accepts an order when a key holding role 43 signs it with ECDSA. It holds 554,197 USDC. If a signing key's account takes real code, its orders stop settling; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x3cda13cdab0c80339980721822689d998eca761a#code) recovers the order signer with ECDSA and asks the access manager if it holds role 43.
- [A real settlement](https://etherscan.io/tx/0x134b783f0c77d87c5dead79bdf531ba4662cf341efad3d7bf917b0489235916a) reverts with real code at the order signer; with an EIP-7702 delegation it passes.
- [0x0d178ce047041cc3b200d5d8a3af2c7745535af1](https://etherscan.io/address/0x0d178ce047041cc3b200d5d8a3af2c7745535af1), a 3-of-9 Safe, can grant and revoke role 43 at once.

## Reviewer notes

### Mechanism

Unverified, not a proxy; AccessManaged, manager 0xe65a5868542dfe3ab13134c550b7fc6ffd0c1bbb (slot 0). isValidSignature(bytes32,bytes) returns 0xffffffff when paused, else static-calls its own 0x333daf92, which runs only for this contract as caller and only if the manager has not closed it. It requires signature kind 1, decodes a GPv2 order and a 64- or 65-byte signature, rebuilds the order hash from the GPv2 order type hash and the settlement 0x9008d19f58aabd9ed0d60971565aa8510560ab41's domain separator, recovers the signer with OpenZeppelin tryRecover (precompile 1, all gas), and asks the manager hasRole(43, signer). It then checks the order's terms (time to live, a Chainlink price) before returning 0x1626ba7e. Role 43 is held by 0x8a3fcb61e48984998daf6caa5b5184c6b9967445 (plain account, nonce 1774; granted at 26,228,031), the only address the study saw recovered (947 of 950 calls in the window), and by 0x643078d05d486976e0dbe699774e5cbee2cf9c67 (plain account, nonce 0; granted at 26,359,441). Role 43 also gates invalidateOrder and its batch form. The admin role 0 is held by the Safe 1.5.0 0x0d178ce047041cc3b200d5d8a3af2c7745535af1 (threshold 3, nine owners), which grants and revokes role 43 with no grant delay. withdrawTokens needs role 44 (the Safe and the order signer hold it) and pays withdrawReceiver 0x162c92aaca2825b3763a9bc5d8fbf52f5f902ab5.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the only 0x1626ba7e bytes are this contract's own dispatcher entry and return value; the recovered signer is never asked by ERC-1271.
- Ruled out: breaks-by-itself: the recovery forwards all gas; the replayed settlement passes under EIP-8151 with nobody migrating.
- Ruled out: replay scope: the settlement's one trade is this contract's order; its other steps are a one-argument hook and a swap.
- Ruled out: direct-path: the contract never calls setPreSignature, so an order needs the signature; the admin Safe can still withdraw the tokens directly (withdrawTokens), so nothing is locked.
- Ruled out: rechecked-later: orders live at most 3,600 s and the signer can invalidate them without migrating; solvers settle atomically and hold nothing at risk.
- Ruled out: key-state: the access manager's RoleGranted and RoleRevoked logs for role 43, read in 2,000-block steps from its deployment (26,227,656) to the block, show the two grants above and no revocation.
- Ruled out: project: no verified source names the team; the chain shows only the token symbol apxUSD. The row covers 2 addresses with this code; the dossier does not name the other copy.
- Ruled out: old card rated LOW; a key holder that must move its own account to real code is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
