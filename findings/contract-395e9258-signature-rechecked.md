---
id: contract-395e9258-signature-rechecked
format: 2
title: TFT bridge recipients lose their mint if a signer's account takes real code
status: confirmed
severity: HIGH
justification: A signer's migration voids pending bridge mints; the recipient loses tokens, and the owner Safe can rotate or upgrade.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x395e925834996e558bdec77cd648435d620afb5b"
  name: "TFT"
  project:
  label:
  code: decompiled
  code_url: code/0x064cbca3b79c94fdc10b1e0b4753787067210990b191501fd2942de4725697fe.sol
  proxy_of: "0x3022415b85f4d1e6ce8e9a25904f018455607416"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 412
  last: 2026-12-18
impact: funds-loss
action: Replace the signers with keys that stay off real code, or upgrade the token to check them through ERC-1271, before a signer migrates.
evidence_level: bytecode
primitive: ecrecover
checks:
- id: impl-slot
  storage: "0x395e925834996e558bdec77cd648435d620afb5b"
  slot: "0x226f5b899032afab708ba8a851a6a2f27e0e32a9da93274deffad8290065d02d"
  is: "0x0000000000000000000000003022415b85f4d1e6ce8e9a25904f018455607416"
  says: the proxy's implementation slot holds 0x3022415b85f4d1e6ce8e9a25904f018455607416
  for: [proxy_of, what, notes]
- id: impl-code
  code: "0x3022415b85f4d1e6ce8e9a25904f018455607416"
  is: contract
  bytes: 8190
  says: the implementation has 8,190 bytes of code
  for: [what, notes]
- id: token-name
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: name()(string)
  is: TFT on Ethereum
  says: the token's name is TFT on Ethereum
  for: [name, what, evidence-1]
- id: token-symbol
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: symbol()(string)
  is: TFT
  says: the token's symbol is TFT
  for: [name, what]
- id: signers
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: getSigners()(address[])
  is:
  - "0x9a6c7df7d35973d4e19148553da7aea5daf4f99e"
  - "0x2ddcf34e7f1f73545bd20125a8348af83ecfff7c"
  - "0x629f331d469d473316359463da288533b204837f"
  says: the token stores three signers at the block
  for: [what, evidence-1, evidence-2, justification, action]
- id: required
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: GetSignaturesRequired()(uint256)
  is: 3
  says: the mint needs three signatures from the stored signers
  for: [what, evidence-1, justification, action]
- id: signer-one-code
  code: "0x9a6c7df7d35973d4e19148553da7aea5daf4f99e"
  is: empty
  says: the first signer's account has no code at the block
  for: [what, evidence-1, evidence-3, justification, action]
- id: signer-two-code
  code: "0x2ddcf34e7f1f73545bd20125a8348af83ecfff7c"
  is: empty
  says: the second signer's account has no code at the block
  for: [what, evidence-1, evidence-3, justification, action]
- id: signer-three-code
  code: "0x629f331d469d473316359463da288533b204837f"
  is: empty
  says: the third signer's account has no code at the block
  for: [what, evidence-1, evidence-3, justification, action]
- id: signer-one-nonce
  nonce: "0x9a6c7df7d35973d4e19148553da7aea5daf4f99e"
  is: 545
  says: the first signer's account has sent 545 transactions
  for: [notes, evidence-2]
- id: mint-selector
  bytecode: "0x3022415b85f4d1e6ce8e9a25904f018455607416"
  has: "63f5d124de"
  says: the code dispatches a function with selector 0xf5d124de
  for: [what, evidence-1]
- id: mint-txid-msg
  bytecode: "0x3022415b85f4d1e6ce8e9a25904f018455607416"
  has: "544654207472616e736163746f6e20494420616c7265616479206b6e6f776e"
  says: the code holds the revert text TFT transacton ID already known
  for: [what, evidence-1]
- id: invalid-sig
  bytecode: "0x3022415b85f4d1e6ce8e9a25904f018455607416"
  has: "8baa579f"
  says: the code holds the InvalidSignature selector 0x8baa579f
  for: [what, evidence-1, justification]
- id: ecrecover-call
  bytecode: "0x3022415b85f4d1e6ce8e9a25904f018455607416"
  has: "60019060a0016020604051602081039080840390855afa15"
  says: the code calls address 1 (ecrecover) with STATICCALL
  for: [what, evidence-1]
- id: mint-tx
  tx: "0x46b732f2303c3d5fea667e8d977643ace62b5677c43758adc35a9c898884c143"
  to: "0x395e925834996e558bdec77cd648435d620afb5b"
  ok: true
  says: this mint transaction to the token succeeded at block 26,630,419
  for: [what, evidence-2, notes]
- id: mint-reverts
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  data: "0xf5d124de0000000000000000000000003dd515f2a4d214ff07e6aef9548cc77fb13a2a570000000000000000000000000000000000000000000000000000010cd1238000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000040313737323733643162653661386136356538653931393566653164376332303862643335356564663464316665366261333035356561613165393362336532310000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001bea5798ac77e470a076aed5ee069d1c11765dfb93012e1a43d14acfbddad4aa4e7a5366e4cb05c74cb0aa9399d90dd36aeae0439f82ff8885d99d2aedd2e01be2000000000000000000000000000000000000000000000000000000000000001bea9cb245485751a38d30ac0063f8a6789cc4ad50427d1b0e143b5bc61b0b3de41686497a2d5198b72ae22c10f6169eccba6a0c43624809a0e9892ac117405f16000000000000000000000000000000000000000000000000000000000000001b2287a2b58bc849fa94882e23784c67ed19f1b9f81532b740ce1bf4fd74bdee0838252b1880d47b19d8c70d9aef4f976d6c7cfe6a991f8c8e0ccde467b238c0b5"
  reverts_with: TFT transacton ID already known
  says: the same mint calldata at the block reverts because its transaction ID is already used
  for: [what, notes]
- id: owners-list
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: owners_list()(address[])
  is:
  - "0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca"
  says: the token's owner list holds 0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca
  for: [admin, upgradeable, justification, action]
- id: owner-is-owner
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: is_owner(address)(bool)
  args: ["0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca"]
  is: true
  says: the token treats 0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca as its owner
  for: [admin, upgradeable, action]
- id: set-signers
  selector: "0x3022415b85f4d1e6ce8e9a25904f018455607416"
  fn: setSigners(address[],uint256)
  says: the implementation has setSigners, which replaces the signers and the required count
  for: [upgradeable, action, justification]
- id: set-signers-owner
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: setSigners(address[],uint256)()
  args: [["0x1111111111111111111111111111111111111111"], 1]
  from: "0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca"
  is: []
  says: the owner's call to setSigners succeeds
  for: [upgradeable, action, justification]
- id: upgrade-to
  selector: "0x3022415b85f4d1e6ce8e9a25904f018455607416"
  fn: upgradeTo(string,address)
  says: the implementation has upgradeTo(string,address)
  for: [upgradeable, action, justification]
- id: upgrade-owner
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: upgradeTo(string,address)()
  args: ["1", "0x2222222222222222222222222222222222222222"]
  from: "0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca"
  is: []
  says: the owner's call to upgradeTo succeeds
  for: [upgradeable, admin, action, justification]
- id: upgrade-denied
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: upgradeTo(string,address)()
  args: ["1", "0x2222222222222222222222222222222222222222"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an account other than the owner cannot call upgradeTo
  for: [upgradeable, admin, notes]
- id: set-signers-denied
  call: "0x395e925834996e558bdec77cd648435d620afb5b"
  fn: setSigners(address[],uint256)()
  args: [["0x1111111111111111111111111111111111111111"], 1]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an account other than the owner cannot call setSigners
  for: [upgradeable, admin, notes]
- id: safe-owners
  call: "0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca"
  fn: getOwners()(address[])
  is:
  - "0x58b124fe2b30e626e5698e4d565dde7e09d4112d"
  - "0xd0a641e493fcec749747d888df0e1a26a009eb77"
  - "0x65e491d7b985f77e60c85105834a0332ff3002ce"
  says: the owner is a Safe with three owner accounts
  for: [admin, upgradeable, justification, action]
- id: safe-threshold
  call: "0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca"
  fn: getThreshold()(uint256)
  is: 2
  says: two of the three Safe owners must confirm a call
  for: [admin, upgradeable, justification, action]
- id: safe-nonce
  call: "0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca"
  fn: nonce()(uint256)
  is: 4
  says: the Safe has executed four transactions
  for: [notes, admin]
- id: safe-owner-one-code
  code: "0x58b124fe2b30e626e5698e4d565dde7e09d4112d"
  is: empty
  says: the first Safe owner's account has no code at the block
  for: [admin, notes]
- id: safe-owner-one-nonce
  nonce: "0x58b124fe2b30e626e5698e4d565dde7e09d4112d"
  is: 0
  says: the first Safe owner has sent no transaction, so it is presumed live
  for: [admin, notes]
- id: safe-owner-two-code
  code: "0xd0a641e493fcec749747d888df0e1a26a009eb77"
  is: empty
  says: the second Safe owner's account has no code at the block
  for: [admin, notes]
- id: safe-owner-three-code
  code: "0x65e491d7b985f77e60c85105834a0332ff3002ce"
  is: empty
  says: the third Safe owner's account has no code at the block
  for: [admin, notes]
- id: safe-owner-two-nonce
  nonce: "0xd0a641e493fcec749747d888df0e1a26a009eb77"
  is: 4
  says: the second Safe owner has sent four transactions
  for: [admin, notes]
- id: safe-owner-three-nonce
  nonce: "0x65e491d7b985f77e60c85105834a0332ff3002ce"
  is: 21
  says: the third Safe owner has sent 21 transactions
  for: [admin, notes]
sources:
- who: "skylenet:T-01a28df1-c9b1-768e-8d3b-fe84d5e8081a, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints need three stored signers' signatures recovered by ecrecover (signers, required, ecrecover-call, invalid-sig); a migrated signer stops pending mints. The owner Safe can call setSigners and upgradeTo while an outsider cannot (set-signers-owner, upgrade-owner, safe-threshold): a simple update, LOW. Every check re-ran ok."
  claims: "7cd7037b8f570cfddd2c43836a5aaa3d3f17bcb9b474075a4fa250af21b8c0e7"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R4: a pending mint needs all three stored signers, so one migration voids it unless the live 2-of-3 Safe replaces signers or upgrades (set-signers-owner, upgrade-owner). Every check re-ran at the block."
  claims: "6de7bae981a9674b744d46b8652e07bf4bbbcaf0425b66f71d84fcd5e72b65d6"
related: []
---

## What happens

The TFT bridge token mints to a recipient when a transaction carries three signatures from its stored signers. The mint recovers them with ecrecover only. If a signer's account takes real code, its signature stops recovering, the mint reverts, and the recipient loses the tokens it bridged.

## Evidence

- The [decompiled bridge mint](code/0x064cbca3b79c94fdc10b1e0b4753787067210990b191501fd2942de4725697fe.sol) recovers three stored signers with ecrecover and mints to the recipient the signatures name.
- A [mint transaction](https://etherscan.io/tx/0x46b732f2303c3d5fea667e8d977643ace62b5677c43758adc35a9c898884c143) succeeded: its three signatures recover the signers and mint to the recipient.
- The token's signers are accounts without code; the [owner](https://etherscan.io/address/0x1533a6f9cd86913afa9e54ddcadc4f34c05b88ca) is a 2-of-3 Safe that can replace the signers or upgrade the token.

## Reviewer notes

### Mechanism

The proxy 0x395e9258 delegates to 0x3022415b... (8,190 bytes, unverified; decompilation linked above) and handles owner calls itself. Its mint f5d124de(to, amount, txnId, signatures) rejects a used txnId, reads the three signers and required count, digests (to, amount, txnId), recovers each signature with ecrecover (its only STATICCALL, to address 1), reverts InvalidSignature on a failure, then marks the txnId used and mints. The signers sign off chain; withdraw burns tokens to another chain, so the recipient's tokens already left when a mint is sent. With real code at a signer, ecrecover returns no address and the mint reverts for good: the recipient loses the bridged tokens. The owner Safe can setSigners or upgradeTo to replace the signers or the implementation (both revert for others): a simple update, but the recipient loses the mint without it, so HIGH under R4. Only the signer's own code could vouch, which it will not when it gains.

Rated HIGH (R4, the owner, 2026-12-25): the recipient loses its mint without the update.

### Checks

- Header: proxy 2,144 bytes with empty EIP-1967 slots; implementation slot 0x226f5b... holds 0x3022415b...; value $0; 412 calls in 90 days to 2026-12-18.
- getSigners() returns 0x9a6c7df7..., 0x2ddcf34e..., 0x629f331d..., all code-free (nonces 545, 0, 0); GetSignaturesRequired() is 3.
- The only STATICCALL is at pc 0x15cf, to address 1; no ERC-1271 selector (1626ba7e, 20c13b0b); other functions do not reach it.
- Owner: owners_list() is [0x1533a6f9...]; the owner is a Safe (masterCopy 0xd9db270c...) with three code-free owners, threshold 2, nonce 4. setSigners and upgradeTo revert for a non-owner; from the owner, upgradeTo writes the implementation slot and setSigners replaces the signers.
- Ruled out PQ-17: the signers cannot cancel a mint (updates are owner-only); the recipient's tokens already left on the source chain, so PQ-15 applies; the owner's update prevents the loss, so HIGH under R4.
- Ruled out fixed gas: the mint forwards Solidity's computed gas to ecrecover. Ruled out same-call use: the signatures are checked in a later mint (0x46b732f2..., sent by signer 0x9a6c7df7...).
- The decompiled file's name is the keccak256 of the implementation's runtime at the block (064cbca3...), so it describes this code.
- The owner controls the signer set: its setSigners and upgradeTo both succeed (setSigners rejects required above the signer count or zero) and an outsider's reverts, so it can rotate or upgrade; without it the recipient loses the mint.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000; filed from #4008.
- 2026-12-20: confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM), a reader of another model family: every check re-read at block 26660000; the owner-controls-the-signers question settled from the owner's update calls (LOW).
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the recipient loses its mint without the update.

