---
id: contract-c10f8792-rotate-signer-before-migrating
format: 2
title: Rotate a bridge relayer key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A relayer whose account takes real code stops counting toward the seven-signature quorum; replace
  its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  code: bytecode
  code_url: https://etherscan.io/address/0xc10f8792926dc85feded347c245d41be7818cdf0#code
  proxy_of: '0x10530280f2751773e1909079604d2c806a02d105'
  copies: 3
  family: baac5e89ab0bbde1f72319786a25e899
  upgradeable: 'yes'
  admin: '0xbbea88f8974c754d4182dd01d3bd36e03719f370'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace each relayer key whose account will take real code, with removeRelayer and addRelayer, before that
  relayer migrates.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x10530280f2751773e1909079604d2c806a02d105'
  says: the proxy's implementation slot holds 0x1053…, the code that runs
  for:
  - notes
- id: relayers
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: getRelayers()(address[])
  is:
  - '0xC20291c893EFcb737e7d83D2DA00eD9482a90367'
  - '0xbF1d834c3878857987Cc715A03A2136e530ba117'
  - '0xE5f085Baef52c864fa002aFb4ca43d13D7a07874'
  - '0x1eefBE434ddBf6c3B13Ad030105862f5a52F49da'
  - '0xFFB0b190b8b0cd861fa5F9485F673addaA44b761'
  - '0x719C80f0eCaa94B96c1404A6886b570Dd266b2A0'
  - '0xb8Ae5fB88E0EFB17cA5572a97334a89BB761886C'
  - '0x64a5579Db74fA934f5B64489F9CaeC98Ea4C6370'
  - '0x4e14d424D44B55670e04808B29447b343612336E'
  - '0x197018843776e2465E2335f796779BE5012B7949'
  says: ten relayer addresses are stored at the block
  for:
  - evidence-2
  - what
- id: quorum
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: quorum()(uint256)
  is: 7
  says: seven relayer signatures are required
  for:
  - evidence-2
  - what
- id: paused
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: admin()(address)
  is: '0x60745fCA64C92c0aBAC5b1bed145204FBF1e9d85'
  says: the contract's admin is 0x6074…, one account
  for:
  - action
  - evidence-3
- id: admincode
  code: '0x60745fca64c92c0abac5b1bed145204fbf1e9d85'
  is: empty
  bytes: 0
  says: the admin account has no code, so one key controls the set
  for:
  - evidence-3
- id: add-ok
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: addRelayer(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x60745fCA64C92c0aBAC5b1bed145204FBF1e9d85'
  is: 0x
  says: the admin can add a relayer
  for:
  - action
  - justification
  - what
- id: add-no
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: addRelayer(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Access Control: sender is not Admin'
  says: any other account cannot add a relayer
  for:
  - evidence-3
- id: remove-ok
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: removeRelayer(address)()
  args:
  - '0x197018843776e2465E2335f796779BE5012B7949'
  from: '0x60745fCA64C92c0aBAC5b1bed145204FBF1e9d85'
  is: 0x
  says: the admin can remove a relayer
  for:
  - action
  - justification
  - what
- id: remove-no
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: removeRelayer(address)()
  args:
  - '0x197018843776e2465E2335f796779BE5012B7949'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Access Control: sender is not Admin'
  says: any other account cannot remove a relayer
  for:
  - evidence-3
- id: renounce
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: renounceRelayer(address)()
  args:
  - '0x197018843776e2465E2335f796779BE5012B7949'
  from: '0x197018843776e2465E2335f796779BE5012B7949'
  is: 0x
  says: a relayer can renounce its own role
  for:
  - notes
- id: renounce-no
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: renounceRelayer(address)()
  args:
  - '0x197018843776e2465E2335f796779BE5012B7949'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'RelayerRole: can only renounce role for self'
  says: no other account can renounce a relayer
  for:
  - notes
- id: relayer-gate
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])()
  args:
  - []
  - []
  - []
  - []
  - 999999
  - - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Access Control: sender is not Relayer'
  says: only a relayer can submit a batch
  for:
  - what
- id: short
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])()
  args:
  - []
  - []
  - []
  - []
  - 999998
  - []
  from: '0xC20291c893EFcb737e7d83D2DA00eD9482a90367'
  reverts_with: Not enough signatures to achieve quorum
  says: a batch with fewer than seven signatures is refused
  for:
  - what
- id: quorum-check
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])()
  args:
  - []
  - []
  - []
  - []
  - 999999
  - - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xC20291c893EFcb737e7d83D2DA00eD9482a90367'
  reverts_with: Quorum was not met
  says: seven signatures that recover to no relayer do not reach the quorum
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x10530280f2751773e1909079604d2c806a02d105'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ECDSA recovery precompile with all gas forwarded
  for:
  - evidence-1
  - justification
  - what
- id: malformed
  bytecode: '0x10530280f2751773e1909079604d2c806a02d105'
  has: 4d616c666f726d6564207369676e6174757265
  says: the recovery rejects a signature that is not 65 bytes
  for:
  - notes
- id: exec
  selector: '0x10530280f2751773e1909079604d2c806a02d105'
  fn: executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])
  says: the batch entry point takes an array of signatures
  for:
  - what
- id: add
  selector: '0x10530280f2751773e1909079604d2c806a02d105'
  fn: addRelayer(address)
  says: addRelayer is in the code
  for:
  - notes
- id: remove
  selector: '0x10530280f2751773e1909079604d2c806a02d105'
  fn: removeRelayer(address)
  says: removeRelayer is in the code
  for:
  - notes
- id: renounce-sel
  selector: '0x10530280f2751773e1909079604d2c806a02d105'
  fn: renounceRelayer(address)
  says: renounceRelayer is in the code
  for:
  - notes
- id: setquorum
  selector: '0x10530280f2751773e1909079604d2c806a02d105'
  fn: setQuorum(uint256)
  says: setQuorum is in the code
  for:
  - notes
- id: no1271
  selector: '0x10530280f2751773e1909079604d2c806a02d105'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check for a signer with code
  for:
  - notes
- id: init
  call: '0xc10f8792926dc85feded347c245d41be7818cdf0'
  fn: initialize(address[],uint256,address)()
  args:
  - []
  - 7
  - '0x2222222222222222222222222222222222222222'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xf92ee8a9'
  says: initialize is spent, so the set cannot be re-initialized
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc10f8792926dc85feded347c245d41be7818cdf0'
  is: 0
  says: the bridge holds no ETH at the block
  for:
  - notes
- id: nobatch
  call: '0xd1b537b9f9c119371976b2ccf37b607098d0f185'
  fn: isAnyBatchInProgress()(bool)
  is: false
  says: no batch is in progress in the bridge's batch contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c10f8792, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL, a candidate from unverified code: this 1,159-byte EIP-1967 proxy runs a bridge
    whose batch executes only with ECDSA signatures from a quorum of its relayer set. The implementation at 0x10530280f2751773e1909079604d2c806a02d105
    (9,335 bytes, unverified) recovers each signature with the ecrecover precompile and counts only distinct addresses
    in the relayer set (EnumerableSet positions at slot 2), requiring count >= quorum (slot 5 = 7) over ten relayers.
    A relayer whose account takes real code stops counting until the admin replaces its key; the admin 0x60745f...
    is one EOA with no code (nonce 184) that can addRelayer and removeRelayer, and it also owns the ProxyAdmin.
    The proxy is the live address: its implementation slot holds the implementation, its own state is initialized
    while the implementation''s set is empty. The address is in use but idle: not paused, ten relayers, quorum seven,
    no batch in progress, no ETH, and 0 calls in 90 days. The evidence is bytecode and eth_call: a sibling proxy''s
    seven real batch signatures replayed here revert Quorum was not met, which proves the set comparison. The study''s
    replay 0xb3fbc64e calls another copy (0x27bb...), not this address, and is not cited. The refuter agreed with
    no objection and re-ran the loop, the quorum, the admin and the proxy state; it noted that setQuorum (minimum
    3) is another admin remedy besides replacing a key, which the card''s action does not mention.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the proxy delegates to 0x1053, whose executeTransfer recovers each batch signature with ecrecover, keeps only distinct relayers and requires the count to reach quorum() = 7 over ten relayers; seven signatures recovering to non-relayers revert Quorum was not met, and only the admin 0x60745f (a code-free EOA) can add or remove a relayer."
  claims: "4562bc477bfdf2c062f35e7ba66c71869db84c0ef07c2ff258c648887a1f8589"
related: []
---

## What happens

Batch transfers out of this bridge need ECDSA signatures from at least seven of its ten relayers. If enough relayers move their accounts to real code that fewer than seven can sign, batches stop until the admin replaces their keys. The bridge is not paused.

## Evidence

- The [code behind the proxy](https://etherscan.io/address/0x10530280f2751773e1909079604d2c806a02d105#code) recovers each batch signature with ECDSA; seven signatures that recover to no relayer revert with 'Quorum was not met'.
- [The bridge's state](https://etherscan.io/address/0xc10f8792926dc85feded347c245d41be7818cdf0#readContract) holds ten relayers and a quorum of seven, and it is not paused.
- [The admin](https://etherscan.io/address/0x60745fca64c92c0abac5b1bed145204fbf1e9d85) is one account with no code; a call from any other account to add or remove a relayer reverts 'Access Control: sender is not Admin'.

## Reviewer notes

### Mechanism

The proxy at 0xc10f… delegates (EIP-1967 slot) to 0x1053…, 9,335 bytes of unverified code. Its executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[]) (0x51db0518) requires the bridge not paused, msg.sender a relayer (revert 'Access Control: sender is not Relayer'), at least quorum()=7 signatures (revert 'Not enough signatures to achieve quorum') and an unexecuted batchId. It hashes the batch data with the EIP-191 personal-sign prefix (code at 0x117c) and verifies the signatures at 0x11ea: each is recovered with ecrecover (0x174b, 65-byte check, revert 'Malformed signature'), kept when isRelayer(signer), deduped, and the count must reach quorum (slot 5) or it reverts 'Quorum was not met'. The set is the array at slot 1 (10 addresses); quorum at slot 5 is 7; paused at slot 3 is false. addRelayer, removeRelayer, setQuorum, transferAdmin and renounceAdmin require msg.sender == slot 0, the admin 0x60745f… (an EOA with no code); renounceRelayer requires msg.sender == its argument. setQuorum also requires at least 3. EIP-8151 makes ecrecover return nothing for an account with real code, so that signature is skipped and the quorum can fail.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: The study's replay 0xb3fbc64e50cc3a9006f807401579c70f39f40792a80afa056a22de1d8a92099c calls another copy of this code, 0x27bbda5aecf49cdd0bde23a3061687d46d621985, not this address; replaying its calldata here reverts 'Quorum was not met' because the relayer sets differ, so it is not evidence for this address.
- Ruled out: No ERC-1271 path: the code has no isValidSignature selector, so a signer with code is never asked; every signature is recovered with ecrecover and compared with the stored list.
- Ruled out: Not an unused implementation: this address is an EIP-1967 proxy whose implementation slot holds 0x1053…, and the OpenZeppelin initializable slot is 1, so initialize() reverts 0xf92ee8a9.
- Ruled out: The path is live at the block: paused() is false, ten relayers and a quorum of seven, the admin is an EOA with no code, and the batch contract at slot 16 (0xd1b537…) is set and not paused.
- Ruled out: A second fix path: the proxy admin 0xbbea88… is a ProxyAdmin whose owner is the same EOA 0x60745f…, so an upgrade can also replace the code.
- Ruled out: The instance is idle: no batch is in progress in its batch contract, it holds no ETH at the block, and the batch data read for ids 1, 2 and 1411 is empty; the finding rests on the liveness of the bridge, not on funds held now.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
