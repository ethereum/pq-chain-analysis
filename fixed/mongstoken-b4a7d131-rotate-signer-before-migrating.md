---
id: mongstoken-b4a7d131-rotate-signer-before-migrating
format: 2
title: Promo mints stop if the project owner's key takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed promo path stops for an owner whose account takes real code, but that owner can mint directly
  for free.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  name: MongsToken
  code: verified
  code_url: https://etherscan.io/address/0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02e4b80ad58de2cdb32db1afdf9eed888cf3b92e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 229
impact: liveness
action: Tell the project owner to mint directly, or hand the project to a fresh signer, before its account takes
  real code.
evidence_level: source
checks:
- id: entry
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  line: 365
  has: function promo(address to, uint256 projectId, uint256 claimId, bytes memory signature) external
  says: promo is the entry point that takes a project id, a claim id and a signature
  for:
  - what
- id: ecdsa
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  line: 174
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(abi.encode(projectId,nonce))), signature);
  says: the claim's signer is recovered with ECDSA over the project id and the claim id
  for:
  - evidence-1
  - what
- id: compare
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  line: 175
  has: require(signer == _projectOwner[projectId], "BADSIG");
  says: the recovered address must equal the project owner stored for that project
  for:
  - evidence-1
  - justification
  - what
- id: supply-guard
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  lines:
  - 368
  - 369
  has: require(mintNumber <= maxSupply, "COMPLETE");
  says: promo mints only while the project is below its max supply
  for:
  - what
- id: transfer-caller
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  lines:
  - 225
  - 226
  has: require(_projectOwner[projectId] == _msgSender(), "NOTOWNER");
  says: transferProject can be called only by the project owner it replaces
  for:
  - action
  - evidence-2
  - justification
- id: transfer-write
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  line: 227
  has: _projectOwner[projectId] = newOwner;
  says: transferProject writes the new signer into the project owner mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  lines:
  - 221
  - 222
  has: function addProject(address owner, uint256 projectId) public onlyOwner
  says: addProject sets a project owner and only the contract owner can call it
  for:
  - evidence-2
- id: reopen-caller
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  line: 238
  has: require(_projectOwner[projectId] == _msgSender(), "NOTOWNER");
  says: configProject can be called only by that project's owner
  for:
  - what
- id: reopen-write
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  line: 248
  has: _projectSettings[projectId] = settings;
  says: configProject writes a new max supply for the project
  for:
  - what
- id: owner
  call: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  fn: owner()(address)
  is: '0x02e4b80ad58de2cdb32db1afdf9eed888cf3b92e'
  says: the contract owner that can call addProject
  for:
  - notes
- id: signer
  call: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  fn: _projectOwner(uint256)(address)
  args:
  - 1
  is: '0x02e4b80ad58de2cdb32db1afdf9eed888cf3b92e'
  says: project 1's stored signer at the block
  for:
  - action
- id: signer-plain
  code: '0x02e4b80ad58de2cdb32db1afdf9eed888cf3b92e'
  is: empty
  says: the stored signer's account holds no code, so it is a plain key
  for:
  - notes
- id: signer-live
  nonce: '0x02e4b80ad58de2cdb32db1afdf9eed888cf3b92e'
  min: 1
  says: the stored signer has sent transactions, so it is a live key
  for:
  - notes
- id: supply
  call: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  fn: projectSupply(uint256)(uint256)
  args:
  - 1
  is: 6969
  says: project 1 has minted 6,969 tokens at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  fn: projectSettings(uint256)(uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  is:
  - 6969
  - 30000000000000000
  - 1641686400
  - 10
  - 0
  says: project 1's max supply is 6,969, so it is sold out at the block
  for:
  - evidence-3
  - what
- id: not-paused
  call: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block, so only the supply stops promo
  for:
  - evidence-3
- id: sig-ok
  call: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  fn: checkSignature(uint256,uint256,bytes)(uint256)
  args:
  - 1
  - 1
  - '0xe81d7a5c41990c4f4c8ed680cfabdb2801fa868b1684550683656dbc30a459eb14a165fdddcacc6b03f493e0dd9d7791512b32a681677a8166e6c83f32b58fdb1c'
  is: 6969
  says: the stored key's signature for project 1, claim 1 still recovers to the stored project owner at the block
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a signer with real code is never asked
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: used-tx
  tx: '0x983249ffcf990bd50121cca31c4dc94a62c589e31c02a97ffdb7ceb0d788b087'
  to: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  ok: true
  says: a transaction to this address succeeded in January 2022
  for:
  - evidence-3
- id: promo-call
  call: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  data: '0x899df819000000000000000000000000dda4bcd9acb1f197ebf471bb373e440fdc9218d50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e81d7a5c41990c4f4c8ed680cfabdb2801fa868b1684550683656dbc30a459eb14a165fdddcacc6b03f493e0dd9d7791512b32a681677a8166e6c83f32b58fdb1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xdda4bcd9acb1f197ebf471bb373e440fdc9218d5'
  at: 13961644
  is: 0x
  says: the 2022 promo calldata for project 1, claim 1 succeeds one block before the transaction
  for:
  - evidence-3
- id: free-mint
  source: '0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf'
  file: contracts/GenBlocks/MongsToken.sol
  line: 506
  has: if(projectOwner != _msgSender()) {
  says: the payment check is skipped when the project owner mints
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4a7d131, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 should be PQ-19, since the key the signature recovers to (the project owner) can
    mint to any recipient for free with mint (line 506 skips the payment check for it; proved with an overridden
    call), so the same act stays open by a direct call (patterns.md step 3).; what-2, justification and action:
    none tells the reader the project owner keeps the same act by a direct free mint; under PQ-19 they should say
    so, and the action should not rest only on handing the project over.; evidenc (the card was edited after this
    answer)'
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from PQ-17 to PQ-19, INFORMATIONAL: the promo path (MongsToken.sol 365) does trust one
    stored ECDSA key per project, _projectOwner[projectId] (recover at 174, compare at 175), which the project owner
    hands on with transferProject (225) and the contract owner sets with addProject (221). But the same act stays
    open to the same party by a direct call: mint (322) reaches _internalMint (497), whose payment check at 506
    is skipped when the caller is the project owner, so the owner can mint any quantity for free. That makes it
    a signed shortcut beside a surviving direct path, which is PQ-19, not PQ-17. The stored signer 0x02e4b80ad58de2cdb32db1afdf9eed888cf3b92e
    is a plain key with no code and is also the contract owner. The path is dormant, not closed: project 1 has minted
    its 6,969 supply and no other project is configured, so promo reverts today, but configProject (230) and addProject
    (221) can reopen it, and the owner can raise the supply. The code has no ERC-1271 selector. The refuter disagreed
    on three points and I resolved all three: the pattern is now PQ-19 with the free direct mint in the reader-facing
    text, justification and action; and the 2022 promo transaction is now backed by a call check with its exact
    calldata (selector 0x899df819, project 1, claim 1) succeeding one block before it, while the transaction check
    says only that a transaction to this address succeeded.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: promo recovers the claim signer with ECDSA and requires it to equal _projectOwner[projectId] (lines 174-175), the project owner hands the project on with transferProject and the contract owner sets it with addProject, and _internalMint skips the payment check when the caller is the project owner (line 506), so the direct free mint keeps the same act open."
  claims: "6888b0133b51a0662f8dfe3e4dd6fb2c6ac7ca0a1974646ad9a5aae0331245bb"
related: []
---

## What happens

It mints promo tokens against a claim signed by the project owner's key. If that key's account takes real code, promo stops until the project is handed on; the owner can still mint for free. Project 1 has minted its 6,969 supply, so promo reverts until its owner raises it with configProject.

## Evidence

- [the promo function](https://etherscan.io/address/0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf#code) recovers the claim's signer with ECDSA and requires the project owner stored for the project (lines 174-175).
- [transferProject](https://etherscan.io/address/0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf#code) lets the project owner hand the project to a new key; addProject lets the contract owner set a project owner (lines 221-228).
- [the contract](https://etherscan.io/address/0xb4a7d131436ed8ec06ad696fa3bf8d23c0ab3acf#readContract) has minted 6,969 of project 1's 6,969 tokens and is not paused; [a 2022 promo call](https://etherscan.io/tx/0x983249ffcf990bd50121cca31c4dc94a62c589e31c02a97ffdb7ceb0d788b087) minted one against the stored key.

## Reviewer notes

### Mechanism

promo (contracts/GenBlocks/MongsToken.sol, line 365) is external and not payable: it rejects a used claim id (line 366), calls checkSignature (line 367), requires the next mint number to be within the project's max supply (lines 368-369) and mints one token to the recipient. checkSignature (line 167) recovers the signer from the eth-signed hash of keccak256(abi.encode(projectId, claimId)) (line 174) and requires it to equal _projectOwner[projectId] (line 175). Two functions write that mapping: addProject (line 221, onlyOwner) and transferProject (line 225), which the current project owner calls to name a new owner (lines 226-227). At the block _projectOwner[1] is 0x02e4b80ad58de2cdb32db1afdf9eed888cf3b92e, the same plain key as owner() (no code, nonce 14). Project 1 has 6,969 mints against a 6,969 max supply, so promo reverts COMPLETE; paused() is false; the project owner can raise the max supply with configProject (lines 238-248) and the contract owner can add a project with addProject, so the path is dormant, not closed. The runtime code holds no ERC-1271 selector, so a signer whose account has real code is never asked as a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the runtime code holds neither 1626ba7e nor 20c13b0b, so a signer whose account has real code is never asked as a contract.
- Ruled out: Not an unused implementation or a copy: this address holds its own 18,818-byte verified code and no proxy, with 229 calls in the 90 days to the block; the code family has one address.
- Ruled out: The path is not closed for good: paused() is false, the project owner can raise project 1's supply with configProject and the contract owner can add a project with addProject, so the signed path can run again.
- Ruled out: The compared key is not the contract's Ownable owner: the check reads _projectOwner[projectId] (line 175), which only addProject and transferProject write (lines 222, 227); at the block both roles are the same address.
- Ruled out: The project owner can also mint to an address directly with mint, free when it is the caller (line 506), so it can still hand out tokens after migrating if its new account can transact; what stops is the promo voucher path it signs.
- Ruled out: Not a fixed-gas or replay finding: the recovery is OpenZeppelin's ECDSA.recover, which forwards all gas to the precompile, and the dossier holds no replay of this code family that fails under the change alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
