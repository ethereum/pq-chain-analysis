---
id: contract-37236cd0-rotate-signer-before-migrating
format: 2
title: Small Love Potion claims would stop for a minter that moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a minter moves its account to real code; the admin can replace minter keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  label: 'Small Love Potion: Old SLP Token'
  code: bytecode
  code_url: https://etherscan.io/address/0x37236cd05b34cc79d3715af2383e96dd7443dcf1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01bf1d7c5e192313c26414e134584275f46271cf'
value:
  usd: 405
  basis: held
activity:
  txs_90d: 93
impact: liveness
action: Add only minter keys without real code, and replace a minter's key with addMinters and removeMinters before
  it moves to real code.
evidence_level: bytecode
checks:
- id: checkpoint
  selector: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  fn: checkpoint(address,uint256,uint256,bytes)
  says: the signed claim function is in the code
  for:
  - what
- id: recover
  bytecode: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  has: ffffff6118b916565b90506114b28161130e565b15156114bd57600080fd5b6114c88787876118c7
  says: the claim recovers the signer (0x18b9), reverts unless isMinter(signer) (0x130e), then credits the claim
    (0x18c7)
  for:
  - evidence-1
  - justification
  - what
- id: isminter
  bytecode: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  has: 5b600160a060020a031660009081526002602052604090205460ff16
  says: isMinter reads the minter mapping at slot 2
  for:
  - evidence-1
  - what
- id: add
  bytecode: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  has: f44b4afac2b0732d9fcbe2b7fa0cf601805473ffffffffffffffffffffffffffffffffffffffff1916600160a060020a038516908117909155600081815260026020526040808220805460ff1916909417909355915190917f6ae172837ea30b801fbfcdd4108aa1d5bf8ff775444fd70256b44e6bf3dfc3f691a2
  says: addMinters appends the address to the minters array and sets its minter flag
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remove
  bytecode: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  has: 925060ff1615610e8a57600160a060020a038216600081815260026020526040808220805460ff19169055517fe94479a9f7e1952cc78f2d6baab678adc1b772d936c6583def489e524cb666929190a2
  says: removeMinters clears an address's minter flag
  for:
  - action
  - evidence-1
  - justification
- id: onlyadmin
  bytecode: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  has: 5b600054600160a060020a03163314610f
  says: addMinters starts by requiring msg.sender to be the admin in slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  call: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  fn: admin()(address)
  is: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  says: the admin at the block
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  is: empty
  says: the admin is an account without code
  for:
  - justification
- id: adminnonce
  nonce: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  min: 2857
  says: the admin account has sent transactions
  for:
  - justification
- id: empty
  storage: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  slot: 1
  is: 0
  says: the minters array is empty
  for:
  - what
- id: nominter
  call: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  fn: minters(uint256)(address)
  args:
  - 0
  reverts: true
  says: there is no first minter
  for:
  - what
- id: paused
  call: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: claimtx
  tx: '0x7714fb05fd6ecd6487d1cd98edca8794b7b2aefe2620f8a2766f0969d9e10dde'
  to: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  says: a checkpointAndCall claim sent to the token in block 9,135,361
  for:
  - evidence-2
- id: ecrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0xa4e95079134075daac7a1399700dc2a9ed73a59faa6abc96547c90e5d6338960000000000000000000000000000000000000000000000000000000000000001b3cc8f2702d4a9f20274ca9b451f4ce6b6c04d406b588e565cf7339b1fbe34f7e769c092661cb227a0895f31465e158bb2dba4ff58f212ea9829e690ff2fba49d'
  is: '0x000000000000000000000000c1e66dd70975cb432e55ba6361bc8d6187a5c216'
  says: that claim's signature over the signed-message hash of (owner, amount, createdAt) recovers 0xc1e66dd7…c216
  for:
  - evidence-2
- id: oldminter
  call: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  fn: isMinter(address)(bool)
  args:
  - '0xc1e66dd70975cb432e55ba6361bc8d6187a5c216'
  is: true
  at: 9135361
  says: that signer was a minter when the claim was made
  for:
  - evidence-2
- id: oldgone
  call: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  fn: isMinter(address)(bool)
  args:
  - '0xc1e66dd70975cb432e55ba6361bc8d6187a5c216'
  is: false
  says: that signer is no longer a minter at the block
  for:
  - evidence-2
- id: gas
  bytecode: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  has: 855afa15
  says: the precompile staticcall passes all remaining gas
  for:
  - notes
- id: no1271
  selector: '0x37236cd05b34cc79d3715af2383e96dd7443dcf1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract does not ask a signer through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37236cd0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: a minter can still mint to a user by calling mint(address,uint256) directly (onlyMinter
    on msg.sender, same _mint as the claim), so the card is PQ-19, not PQ-17, and should say the direct mint stays
    open'
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Small Love Potion (SLP, unverified): users claim tokens only with a signature from a key on the
    minter list, checked by ECDSA; the list is empty but the live admin (2,857 txs) can add minters. Dormant PQ-17
    notice, INFORMATIONAL (re-rated from LOW), candidate. Refuter''s objection (PQ-19, because a minter can call
    mint directly) not taken: that direct mint is another party''s path, not the user''s claim, so the signed path
    users take with an operator''s signature stays PQ-17 (tools/verify_card.md, not-affected rules).'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode shows checkpoint recovers the signer and requires minter[signer]; admin-only addMinters/removeMinters; minters array empty, admin is a live EOA; name() is Small Love Potion"
  claims: "846f24cc5af98cc3b7e0def7d0c1365112a024efa8add0cb8fbf4c770c080033"
related: []
---

## What happens

The SLP token mints a user's claim only when a key on its minter list signed it, checked with ECDSA. The list is empty at this block, so no claim passes now; the admin can add minters. A minter whose account has real code would stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x37236cd05b34cc79d3715af2383e96dd7443dcf1#code) reverts a claim unless the recovered signer is a minter; only the admin adds or removes minters.
- [A claim in 2019](https://etherscan.io/tx/0x7714fb05fd6ecd6487d1cd98edca8794b7b2aefe2620f8a2766f0969d9e10dde) was signed by 0xc1e66dd7…c216, a minter then and no longer one at this block.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. checkpoint(address,uint256,uint256,bytes) and checkpointAndCall (which passes msg.sender as the owner) both reach the internal claim at 0x1447: it hashes abi.encodePacked(owner, amount, createdAt), recovers the signer at 0x18b9/0x1b70 (a leading mode byte; mode 1 prefixes the Ethereum signed-message header; the precompile gets all remaining gas), requires minter[signer] (mapping at slot 2, read at 0x130e) and then credits the claim under a daily limit (slot 11). addMinters and removeMinters require msg.sender == admin (slot 0) and keep the minters array (slot 1) and the mapping together; removeMinters clears the mapping and prunes the array. mint(address,uint256) is callable directly by a minter (0x19fe checks minter[msg.sender]), so a minter with real code could still mint by a direct call; users' claims need its signature. At block 26,438,999 the array is empty, the token is not paused and the admin is an EOA with nonce 2857. The 2019 claim's signature (mode 1) recovers 0xc1e66dd70975cb432e55ba6361bc8d6187a5c216, which isMinter answered true at block 9,135,361 and false now.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS (bytes 855afa15), so nothing breaks at activation.
- Ruled out: an ERC-1271 path for minters with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a closed path: the minter list is empty, but the admin, an EOA with 2857 transactions, can add minters with addMinters, so the claim path can be reopened.
- Ruled out: the constructor's writes are not read; a minter set there without the array would not show in minters(), but the one known past minter is no longer a minter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
