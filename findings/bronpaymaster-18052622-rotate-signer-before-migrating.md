---
id: bronpaymaster-18052622-rotate-signer-before-migrating
format: 2
title: 'BronPaymaster: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The paymaster's EntryPoint deposit is 0; once funded, a signer with real code breaks the sponsorship.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  name: BronPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x1805262288a1e931ea3fca239d206f2f3ce93c16#code
  copies: 2
  family: c6072a357d6a289d8af4b87c86a7afa3
  upgradeable: 'no'
  admin: '0xa5b7329fd4bb374672c4dda903ec4758c4be4ad7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Replace the signer with setVerifyingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  file: project/contracts/BronPaymaster.sol
  line: 158
  has: bool sigOk = signature.length == 65 && verifyingSigner == ECDSA.recover(hash, signature);
  says: _validatePaymasterUserOp recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  file: project/contracts/BronPaymaster.sol
  line: 69
  has: function setVerifyingSigner
  says: setVerifyingSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  fn: verifyingSigner()(address)
  is: '0xfa0b384d00e7d62df4c5d79cfccb51381fe72ffd'
  says: The signer it keeps in storage is 0xfa0b384d00e7d62df4c5d79cfccb51381fe72ffd at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xfa0b384d00e7d62df4c5d79cfccb51381fe72ffd'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xc91df2b9ca4998a53780f6d3d1be4c663d157f6a2dcc9ef649eb7bd8fdfe6617'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: not-paused
  call: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  fn: paused()(bool)
  is: false
  says: The paymaster is not paused at the block
  for:
  - evidence-3
  - notes
- id: deposit-zero
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  is: 0
  says: The paymaster's deposit on the EntryPoint is 0 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: aa31-gate
  source: '0x433709009b8330fda32311df1c2afa402ed8d009'
  file: contracts/core/EntryPoint.sol
  line: 662
  has: revert FailedOp(opIndex, "AA31 paymaster deposit too low");
  says: The EntryPoint reverts a sponsored op when the paymaster's deposit cannot cover the prefund
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: aa31-before-sig
  source: '0x433709009b8330fda32311df1c2afa402ed8d009'
  file: contracts/core/EntryPoint.sol
  line: 665
  has: (context, validationData) = _callValidatePaymasterUserOp(opIndex, op, opInfo);
  says: The deposit check runs before the EntryPoint calls into the paymaster's signature check
  for:
  - what
  - evidence-1
  - notes
- id: deposit-fn
  source: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  file: npm/accountabstraction@0.9.0/contracts/core/BasePaymaster.sol
  line: 109
  has: function deposit() public payable {
  says: deposit is a public payable function anyone can call to fund the paymaster's EntryPoint deposit
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0xa5b7329fd4bb374672c4dda903ec4758c4be4ad7'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0xa5b7329fd4bb374672c4dda903ec4758c4be4ad7'
  is: 20
  says: The owner has sent 20 transactions
  for:
  - evidence-2
  - notes
- id: validate-sel
  bytecode: '0x1805262288a1e931ea3fca239d206f2f3ce93c16'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x1805262288a1e931ea3fca239d206f2f3ce93c16"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0xa5b7329fd4bb374672c4dda903ec4758c4be4ad7"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x1805262288a1e931ea3fca239d206f2f3ce93c16"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EntryPoint deposit 0 and AA31 runs before the paymaster check (EntryPoint.sol:662,665); public deposit() (BasePaymaster.sol:109) reopens it; setVerifyingSigner by live owner"
  claims: "9eaad2669291019e2ab5bdd238d5818c933788e555497327f55e4c9c6cf69034"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored verifying signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "2a9f63f16263c93ab894fb8ca713cdb14dab6de173d0dbfa23d6d3d1b3299c9f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "3fbc65f7d6d0dcbcdb71ebbddb7055fd8749ede5804c875157895461204d16e0"
related: []
---

## What happens

BronPaymaster's signed sponsorship is shut: its EntryPoint deposit is 0, so AA31 reverts the op before the signature check runs. A deposit restores it; then a signer with real code breaks it, and no vouch can be set in the bundler's validation. setVerifyingSigner replaces the signer first.

## Evidence

- [The EntryPoint](https://etherscan.io/address/0x433709009b8330fda32311df1c2afa402ed8d009#code) reverts with AA31 when a paymaster's deposit cannot cover the prefund, before it calls the paymaster's validatePaymasterUserOp.
- [deposit](https://etherscan.io/address/0x1805262288a1e931ea3fca239d206f2f3ce93c16#code) is public and payable; anyone can fund the EntryPoint deposit. setVerifyingSigner replaces the signer, and only the owner can call it.
- [This paymaster](https://etherscan.io/address/0x1805262288a1e931ea3fca239d206f2f3ce93c16) is not paused and its EntryPoint deposit is 0 at the block.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (project/contracts/BronPaymaster.sol, line 142) recovers a signer on line 158 and tests it on line 158 against the signer it keeps in storage (verifyingSigner() returns 0xfa0b384d00e7d62df4c5d79cfccb51381fe72ffd). Neither isValidSignature selector is in the code, so that account is never asked. _setVerifyingSigner (project/contracts/BronPaymaster.sol, line 246) writes it, called by setVerifyingSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _validatePaymasterPrepayment (EntryPoint.sol, line 651) calls _tryDecrementDeposit before _callValidatePaymasterUserOp (line 665), reverting AA31 (line 662) when the deposit cannot cover the prefund; the paymaster's EntryPoint deposit is 0 at the block, so no op reaches _validatePaymasterUserOp's signature check. The path is not closed for good: deposit() (BasePaymaster.sol, line 109) is public and payable, so anyone can fund it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.
- Covered: the owner 0xa5b7…4ad7 replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the zero EntryPoint deposit, the AA31 gate it fails, and anyone's way to fund it; migration notice and rating stand.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
