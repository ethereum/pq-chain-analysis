---
id: contract-13da1421-rotate-signer-before-migrating
format: 2
title: Thirdweb account operations need a vouching admin once the account takes code
status: candidate
severity: INFORMATIONAL
justification: The wallet trusts a stored admin key through ECDSA recovery; a key whose account takes real code
  no longer recovers.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  project: thirdweb
  code: bytecode
  code_url: https://etherscan.io/address/0x13da14214ea65a180e2a93b1006ba71c5ce88dab#code
  proxy_of: '0x7b71562a87bac2c4d8a1deed84a14a9e94215661'
  copies: 1
value:
  usd: 169
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell the admin a self-bundled operation with its vouch keeps the wallet working; the permission function
  can install a replacement key.
evidence_level: bytecode
checks:
- id: clone
  code: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  is: contract
  bytes: 45
  says: the address is a 45-byte clone whose calls run implementation 0x7b71562a87bac2c4d8a1deed84a14a9e94215661
  for:
  - notes
- id: admins
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: getAllAdmins()(address[])
  is:
  - '0x281ec0a2d39b5d32e7b5596615731085fc19fc00'
  says: the wallet's stored admin set is that one key
  for:
  - what
- id: nosigners
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: getAllSigners()(address[])
  is: []
  says: no session-key signers are registered on the wallet
  for:
  - notes
- id: isadmin
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: isValidSigner(address,(address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes))(bool)
  args:
  - '0x281ec0a2d39b5d32e7b5596615731085fc19fc00'
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - 0x
  is: true
  says: the wallet accepts its stored admin key as a signer for a userOp
  for:
  - justification
  - what
- id: isdead
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: isValidSigner(address,(address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes))(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - 0x
  is: false
  says: an address that is not a stored key is not accepted as a signer
  for:
  - notes
- id: ep
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet names the canonical EntryPoint v0.6 as its entry point
  for:
  - what
- id: nonce0
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: getNonce()(uint256)
  is: 0
  says: the wallet has validated no userOp yet (its userOp nonce is zero at the block)
  for:
  - evidence-2
- id: eponly
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  args:
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: 'account: not from EntryPoint'
  says: a userOp validation asked from a sender other than the entry point reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsapath
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  args:
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  reverts_with: 'ECDSA: invalid signature length'
  says: from the entry point, the wallet goes into the ECDSA signature check
  for:
  - evidence-1
  - what
- id: ozecdsa
  bytecode: '0x7b71562a87bac2c4d8a1deed84a14a9e94215661'
  has: '0x45434453413a20696e76616c6964207369676e6174757265206c656e677468'
  says: the wallet's implementation carries the ECDSA library's signature checks
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x7b71562a87bac2c4d8a1deed84a14a9e94215661'
  has: '0x1626ba7e'
  absent: true
  says: the wallet's implementation holds no ERC-1271 selector bytes
  for:
  - what
- id: setperms
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: getImplementationForFunction(bytes4)(address)
  args:
  - '0x5892e236'
  is: '0x89cd807e11b4edc4acd25a18217c2708ea52355c'
  says: the signer-permission function runs from the wallet's permissions extension
  for:
  - action
- id: sigreq
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: setPermissionsForSigner((address,uint8,address[],uint256,uint128,uint128,uint128,uint128,bytes32),bytes)
  args:
  - - '0x4d4f4eae507a60f196141232f274259218663516'
    - 1
    - []
    - 0
    - 0
    - 340282366920938463463374607431768211455
    - 0
    - 340282366920938463463374607431768211455
    - '0x0000000000000000000000000000000000000000000000000000000000000042'
  - '0x4c875ecb41e84ada1f95c44332f931818442523e40951ed5bf3c1cdafbceb555118c56aa8aabc382ed94605a0e27bf639374c48f7f296498099ee48e0c0d36041b'
  reverts_with: '!sig'
  says: a signer-permission request whose signature verifies to neither the request's key nor an admin reverts
  for:
  - notes
- id: adminnonce
  nonce: '0x281ec0a2d39b5d32e7b5596615731085fc19fc00'
  is: 0
  says: the admin key has sent no transaction
  for:
  - evidence-2
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  is: 93647358802758022
  says: the wallet holds about 0.0936 ETH and no priced tokens
  for:
  - whose
- id: refdocs
  ref: https://raw.githubusercontent.com/thirdweb-dev/js/997beeac3aaef1cb889ffc7651f17c58f1631dd5/packages/thirdweb/src/extensions/erc4337/account/common.ts
  says: thirdweb's own SDK signs these permission requests with the EIP-712 domain and types the account's code
    carries
  for:
  - project
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: handleOps((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes)[],address)
  args:
  - - - '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
      - 0
      - 0x
      - 0x
      - 10000
      - 150000
      - 50000
      - 0
      - 0
      - 0x
      - 0x
  - '0x0000000000000000000000000000000000000042'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: '0x220266b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002e414132332072657665727465643a2045434453413a20696e76616c6964207369676e6174757265206c656e677468000000000000000000000000000000000000'
  says: 'the wallet''s entry point accepted a handleOps bundle containing an op for this wallet from a sender of
    my choosing and ran it into the '
  for:
  - action
  - what
- id: handleops-key
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: handleOps((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes)[],address)
  args:
  - - - '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
      - 0
      - 0x
      - 0x
      - 10000
      - 150000
      - 50000
      - 0
      - 0
      - 0x
      - 0x
  - '0x0000000000000000000000000000000000000042'
  from: '0x281ec0a2d39b5d32e7b5596615731085fc19fc00'
  reverts_with: '0x220266b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002e414132332072657665727465643a2045434453413a20696e76616c6964207369676e6174757265206c656e677468000000000000000000000000000000000000'
  says: the same bundle sent from the stored admin key's own account also reached the wallet's ECDSA validation
  for:
  - what
- id: team-extension
  call: '0x13da14214ea65a180e2a93b1006ba71c5ce88dab'
  fn: getImplementationForFunction(bytes4)(address)
  args:
  - '0x5892e236'
  is: '0x89cd807e11b4edc4acd25a18217c2708ea52355c'
  says: the wallet runs its permission function from the extension contract 0x89cd807e
  for:
  - project
- id: team-source
  source: '0x89cd807e11b4edc4acd25a18217c2708ea52355c'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: '@author thirdweb'
  says: that extension's verified source names thirdweb as its author
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13da1421, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: the no-vouch reason does not hold - handleops-open and handleops-key show the wallet''s
    entry point taking a handleOps bundle with an op for this wallet from a sender of my choosing and from the key''s
    own account, so per the lead''s 2026-12-20 ruling on sorting batch D (#3673) the holder can bundle its own operation,
    counts as the holder sending, and as the sender its account is already warm and its own code runs first; the
    card belongs in fixed/ and must drop unfixed; what-2: drop the cl (the card was edited after this answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A thirdweb-style smart wallet (a 45-byte clone of the account''s singleton), unverified code established
    by executed calls at the block: validateUserOp accepts only the ECDSA signature of the single stored admin key
    (a keyless account, userOp nonce 0, holding 0.0936 ETH). PQ-17, INFORMATIONAL migration notice. The census''s
    not-covered (no-vouch) reading corrected to covered on the refuter''s objections: the wallet names the canonical
    v0.6 entry point (its v0.6-only simulateValidation present and behaving), and its handleOps took bundles both
    from a sender of the refuter''s choosing and from the admin key''s own account - so per the 2026-12-20 ruling
    on the sorting batch the holder can bundle its own operation, warm as sender, and the card carries no unfixed
    reason and waits for the lead''s sweep to move it to fixed/. The card stays a candidate on its open questions:
    which signatures the permission function accepts (the rotation action rests on the routing and the rejecting
    side, which the refuter re-ran) and where the guard''s exact code sits in the bytecode.'
- who: "reader-176"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The entry-point gate, the admin-key recovery and the executed handleOps bundles from a chosen sender and the admin's own account settle the corrected covered card."
  claims: "af7c8530418740bc64c2b65f792aa04f229cbac3f7b0cb8eec015de4de60fd31"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team name now rests on the verified source of the extension the wallet runs, which names thirdweb as its author; every check passes again and no other claim changed."
  claims: "44605d5cad9182b97e67e0fb792e0e93f14806312c1c744733cc49bf32323a19"
related: []
---

## What happens

This wallet executes userOps the canonical EntryPoint validates by the ECDSA signature of its stored admin key. A key whose account takes real code stops validating in a bundle the holder does not join; the holder can send its own bundle, warm as sender, or route via its wallet.

## Evidence

- A sender other than the EntryPoint is reverted; from the EntryPoint the ECDSA check runs ([implementation](https://etherscan.io/address/0x7b71562a87bac2c4d8a1deed84a14a9e94215661)).
- The stored admin key has sent no transaction and the wallet has validated no userOp ([explorer](https://etherscan.io/address/0x13da14214ea65a180e2a93b1006ba71c5ce88dab)).

## Reviewer notes

### Mechanism

Every call runs the 45-byte clone's implementation 0x7b71562a87bac2c4d8a1deed84a14a9e94215661, an unverified thirdweb Account smart wallet judged from bytecode. The permissions extension 0x89cd807e11b4edc4acd25a18217c2708ea52355c serves the signer and admin functions; validateUserOp, the entry point getter, the nonce and the signer check run in the implementation itself. validateUserOp reverts unless the caller is the stored entry point (the canonical EntryPoint v0.6); from it, the wallet verifies the userOp's ECDSA signature and accepts the recovered address when it is a stored key: isValidSigner answers true for the admin and false for an unrelated address; no session keys are registered. Key changes run through setPermissionsForSigner in the extension; the request must carry a signature the wallet accepts (a well-formed signature from a third key reverts '!sig'),...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A rotation path beside the signed permission request: the addAdmin and removeAdmin selectors appear in neither the implementation's nor the extension's code.
- Ruled out: An ERC-1271 ask to a key with code: the implementation's runtime code holds no ERC-1271 selector bytes; the only ERC-1271 selector is the permissions extension's, for other contracts checking the account's own signature.
- Ruled out: A key installed without a signature: a well-formed third-key signature over a permission request reverts '!sig'; no signature-free key change was found.
- Ruled out: Dormancy: the wallet was created with its admin stored and its entry point set and holds value, so the notice stands; the study's tables list no copies or dependents of this address.
- Ruled out: A rated sibling: no fixed gas amount is claimed and no replay is recorded for this address; this card is the migration notice only.
- Ruled out: The amended text covers the card per the 2026-12-20 ruling on the sorting batch: the wallet names the canonical v0.6 entry point and its handleOps took bundles from a chosen sender and from the admin key own account, so the holder can bundle its own

### Questions

- Which signatures the signer-permission function accepts: a request signed by the requested key itself reverts '!sig', so the accepted signer set is not settled.
- Where the EntryPoint guard and the recovery run (the implementation or code it delegates to): behavior is proven by calls at the block; the exact lines were not resolved.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4840: the team name backed by a verified source line.
