---
id: contract-8f8e8b3c-signer-key
format: 2
title: Loom-style gateway pays tokens out on one validator's forgeable signature
status: confirmed
severity: CRITICAL
justification: One forged validator key withdraws the LOOM held; nobody can change the check, and its own payout isn't a fix.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
value:
  usd: 46
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the validator sign the LOOM over to a gateway that checks post-quantum signatures.
evidence_level: bytecode
checks:
- id: wsig
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 5b600160a060020a03811660009081526003602052604090205490915060ff161515610535576040805160e560020a62461bcd02815260206004820152602160248201527f4d657373616765206e6f74207369676e656420627920612076616c696461746f60448201
  says: withdrawERC20 requires the recovered address to be set in the validator mapping (slot 3), else reverts
  for:
  - what
  - evidence-1
  - justification
- id: wpay
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 7fa9059cbb00000000000000000000000000000000000000000000000000000000815233
  says: after the check, withdrawERC20 calls the token's transfer to the caller
  for:
  - what
  - evidence-1
- id: ecall
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 60019360a0808501949193601f19840193928390039091019190865af1
  says: the withdrawal signature is recovered by calling precompile 1 with all remaining gas
  for:
  - what
  - evidence-1
  - action
- id: thr
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 60045460055460ff610100830481169216028115156112c457fe5b04885110151515
  says: a validator change needs at least numValidators (slot 5) times the two threshold bytes of slot 4 signatures
  for:
  - evidence-2
- id: each
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 82600160a060020a031681600160a060020a03161180156114c05750600160a060020a03811660009081526003602052604090205460ff165b151561
  says: each signature of a validator change must recover, in ascending order, to an address set in the validator mapping
  for:
  - evidence-2
  - justification
- id: nvalid
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: numValidators()(uint256)
  is: '1'
  says: the gateway has one validator
  for:
  - what
  - evidence-2
- id: vslot
  storage: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  slot: '0xbe53b25f8adc1be288f3aa8d92594aa4ebd57f760e4b0a4a102f2ac784b7c210'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x8efd82f00b86702186d7ce5849de1d565ad2ec75 is set in the validator mapping (slot 3)
  for:
  - evidence-2
- id: bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  is: '100000000000000000'
  says: the gateway holds 0.1 BNB
  for:
  - evidence-3
- id: bnb-noret
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  data: '0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  is: 0x
  says: BNB's transfer, called by the gateway, succeeds but returns no data
  for:
  - evidence-3
- id: held-a4e8
  call: '0xa4e8c3ec456107ea67d3075bf9e3df3a75823db0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  says: the gateway holds 378 LOOM
  is: 378238784441298126377
  for:
  - what
  - evidence-3
- id: len66
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 5b600080600080600085516042141515610f7657
  says: the withdrawal signature must be 66 bytes (a mode byte, r, s, v)
  for:
  - evidence-1
  - what
- id: addtag
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 7f6164640000000000000000000000000000000000000000000000000000000000
  says: addValidator signs a message tagged 'add'
  for:
  - action
  - evidence-2
- id: addwrite
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 5b600160a060020a038b16600081815260036020908152604091829020805460ff19166001908117909155600580549091019055
  says: addValidator sets the new address in the validator mapping and increments numValidators
  for:
  - action
  - evidence-2
  - justification
- id: remtag
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 7f72656d6f76650000000000000000000000000000000000000000000000000000
  says: removeValidator signs a message tagged 'remove'
  for:
  - action
  - evidence-2
- id: rem1
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 5b600554600110610dd257600080fd
  says: removeValidator reverts unless more than one validator remains before the removal
  for:
  - action
  - evidence-2
  - justification
- id: nonceinc
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: '600680546001019055'
  says: each validator change increments the change nonce in slot 6
  for:
  - evidence-2
- id: vcode
  code: '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: empty
  says: the validator's account has no code at the block
  for:
  - evidence-2
  - notes
- id: vnonce
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: nonce()(uint256)
  is: '0'
  says: 'the change nonce is 0: no validator was added or removed after deployment'
  for:
  - evidence-2
- id: slot4
  storage: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000403'
  says: 'the threshold bytes are 3 and 4: three quarters of the validators, rounded down'
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: isValidSignature(bytes32,bytes)
  absent: 'true'
  says: the code does not ask a validator through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: isValidSignature(bytes,bytes)
  says: the old ERC-1271 selector is absent
  for:
  - what
  - notes
  absent: 'true'
- id: rds
  bytecode: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  has: 505af11580156105b1573d6000803e3d6000fd5b505050506040513d60208110156105c757600080fd5b
  says: after the token transfer, withdrawERC20 reverts when the token returns fewer than 32 bytes
  for:
  - what
- id: owner
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: owner()(address)
  is: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: owner-nonce
  nonce: '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  is: 58
  says: the owner's nonce is 58
  for:
  - notes
- id: check-owner
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: checkValidator(address)(bool)
  args:
  - '0x620118ad98f2f2c02c823edf96555f8c6494c163'
  is: 'true'
  says: checkValidator accepts the owner; used only by the token-toggle functions
  for:
  - notes
- id: check-val
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: checkValidator(address)(bool)
  args:
  - '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: 'true'
  says: checkValidator accepts the stored validator
  for:
  - notes
- id: check-dead
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: checkValidator(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: 'false'
  says: checkValidator refuses an unrelated address
  for:
  - notes
- id: sel-toggle
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: toggleToken(address)
  says: the owner can toggle a token
  for:
  - notes
  - justification
- id: sel-allow
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: toggleAllowAnyToken(bool)
  says: the owner can toggle allowing any token
  for:
  - notes
  - justification
- id: sel-transfer
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: transferOwnership(address)
  says: the owner can transfer ownership
  for:
  - notes
- id: sel-renounce
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: renounceOwnership()
  says: the owner can renounce ownership
  for:
  - notes
- id: val-code
  code: '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: empty
  says: the validator's account has no code at the block
  for:
  - evidence-2
  - notes
- id: val-nonce
  nonce: '0x8efd82f00b86702186d7ce5849de1d565ad2ec75'
  is: 1
  says: the validator account has sent one transaction
  for:
  - evidence-2
  - notes
- id: deposit-sel
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: depositERC20(uint256,address)
  says: the gateway has a function that takes tokens from its caller
  for:
  - whose
  - what
- id: deposit-tx
  tx: '0x0aed61d105f4da37475521ec4d8d9a291cfa28f3af0e0e605b06f0449e7b456c'
  to: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  ok: 'true'
  says: a user account called depositERC20 with 3 LOOM
  for:
  - whose
  - notes
- id: deposit-log
  logs: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  topic: '0x91557346f7592c9279b67cc52709a00442f0597658ec38a5fe84568c016331d7'
  from: 6985309
  to: 6985309
  says: a user deposited 3 LOOM into the gateway in block 6,985,309
  for:
  - whose
  - notes
  count: 1
  has: f1459f9efdc06c7c278a1e9d6187050efe517ab5
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: impl-slot
  storage: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - justification
  - action
- id: admin-slot
  storage: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - justification
  - action
- id: noupgrade
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: upgradeTo(address)
  absent: 'true'
  says: the code has no upgradeTo selector
  for:
  - justification
  - action
- id: noupgrade2
  selector: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  fn: upgradeToAndCall(address,bytes)
  absent: 'true'
  says: the code has no upgradeToAndCall selector
  for:
  - justification
  - action
- id: pay-all
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  data: '0x2cd2e930000000000000000000000000000000000000000000000014811e1a74531f06290000000000000000000000000000000000000000000000000000000000000060000000000000000000000000a4e8c3ec456107ea67d3075bf9e3df3a75823db000000000000000000000000000000000000000000000000000000000000000420013acaf9100195568ca6e8e938d50a7b6b0413aaed8ac87319a71ad4a62e7c7244fc50d78f2549df4bc21dcf5763c7966aa5b39e5f9aa6a20914104ff72b52c8a1b000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a withdrawal of the whole 378 LOOM to a fresh caller passes when a test key's validator slot is set
  for:
  - evidence-1
  - what
  - justification
  - action
  - notes
- id: pay-all-no
  call: '0x8f8e8b3c4de76a31971fe6a87297d8f703be8570'
  data: '0x2cd2e930000000000000000000000000000000000000000000000014811e1a74531f06290000000000000000000000000000000000000000000000000000000000000060000000000000000000000000a4e8c3ec456107ea67d3075bf9e3df3a75823db000000000000000000000000000000000000000000000000000000000000000420013acaf9100195568ca6e8e938d50a7b6b0413aaed8ac87319a71ad4a62e7c7244fc50d78f2549df4bc21dcf5763c7966aa5b39e5f9aa6a20914104ff72b52c8a1b000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Message not signed by a validator
  says: the same withdrawal reverts without a validator slot, as deployed
  for:
  - what
  - justification
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Checks hold: one validator, rotation and withdrawal paths; owner cannot replace it; 378 LOOM from user deposits; BNB cannot leave; no proxy.'
  claims: 176da62c6821236508ccf2238829fbd2eddb7c417b41f2d1fd3d26635163a3af
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator; a withdrawal of the whole 378 LOOM to a fresh caller passes with its slot set and reverts without it; rated MEDIUM."
  claims: "4a274feaaece5765a17466ddb97d747160943a21eda6f8aa19689cbd47398fa3"
- who: "skylenet:T-01a2aca1-578f-77c1-9bc8-b12b279626e9, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawERC20 needs the one validator's signature; owner functions move no tokens; a test withdrawal of the whole 378 LOOM passes and reverts without the slot"
  claims: "405f80b02ec808ec0513635bf0aa87698ffd6095092618fb600aafddad9d9ccc"
- who: "skylenet:T-01a2acd2-5a17-7158-8b52-a99a52c26cc1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,700,000: one fixed validator's ecrecover signature pays the 378 LOOM; validator changes need its signature, no upgrade; CRITICAL under R1/R2."
  claims: "405f80b02ec808ec0513635bf0aa87698ffd6095092618fb600aafddad9d9ccc"
related:
- contract-8f8e8b3c-rotate-signer-before-migrating
---

## What happens

This gateway holds tokens users deposited for another chain. It pays a withdrawal its one validator signed with ECDSA; one signed withdrawal takes the whole 378 LOOM to the caller. Its 0.1 BNB can't leave, since BNB's transfer returns no value.

## Evidence

- [The code](https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570#code) pays withdrawals only on its one validator's signature; a signed withdrawal takes all 378 LOOM to the caller.
- The gateway lists [one validator](https://etherscan.io/address/0x8efd82f00b86702186d7ce5849de1d565ad2ec75), and changing it needs that validator's signature.
- It holds [378 LOOM](https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570); its 0.1 BNB can't leave this way, since BNB's transfer returns no value.

## Reviewer notes

### Mechanism

Unverified code. withdrawERC20(amount, sig, token) hashes the caller, the caller's nonce, the gateway and keccak(amount, token), takes a 66-byte signature (a mode byte, then r, s, v), recovers it with the precompile, and requires the recovered address in the validator mapping (slot 3), else reverts 'Message not signed by a validator'. It transfers the token to the caller, increments the caller's nonce and reverts when the token returns fewer than 32 bytes. addValidator and removeValidator hash 'add' or 'remove' with the address, bind it to the gateway and the change nonce (slot 6), and require arrays of v, r, s at least numValidators * 3 / 4 long (slot 4 holds 3 and 4), non-empty, each recovering to a validator in strictly ascending order. The caller is not checked; removeValidator keeps at least one validator. The owner functions toggleToken, toggleAllowAnyToken, transferOwnership and renounceOwnership; checkValidator ORs the owner only for the token toggles, not withdrawals or validator changes; none moves tokens. At the block there is one validator, 0x8efd...ec75, no code, nonce 1; the change nonce is 0; the validator can sign addValidator and then removeValidator. The gateway holds 378.24 LOOM and 0.1 BNB; BNB's transfer returns no data and withdrawERC20 reverts when the token returns fewer than 32 bytes, so the BNB cannot leave. The LOOM came from users' deposits (block 6,985,309), so whose is users. A test at the block with a test key's validator slot set withdraws the whole 378,238,784,441,298,126,377 LOOM to a fresh caller and reverts without the slot. Rated CRITICAL (R1/R2, the owner, 2026-12-25): nobody who administers it can change the check. The one validator could sign the whole LOOM to a new gateway, but the forgeable signer paying out the pool isn't a fix.

### Checks

- EIP-1967 implementation and admin slots zero; no upgradeTo or upgradeToAndCall selector; not a proxy
- owner() at block 26,700,000: 0x620118ad98f2f2c02c823edf96555f8c6494c163, a plain account with nonce 58
- Sourcify and Etherscan for 0x8f8e8b3c4de76a31971fe6a87297d8f703be8570: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $46; 378.24 LOOM and 0.1 BNB held
- validator 0x8efd82f0 has no code and nonce 1; change nonce 0; one validator
- Whose: users; a user's deposit moved 3 LOOM in block 6,985,309
- Ruled out: an owner path that replaces the validator or moves tokens (its functions are the token toggles and ownership transfer); an ERC-1271 path (0x1626ba7e and 0x20c13b0b absent).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): the validator can sign the whole LOOM balance to any address; the code itself cannot change.
- 2026-12-25: re-rated MEDIUM to CRITICAL (R1/R2, the owner, 2026-12-25): the signers paying out the pool is not a fix.
