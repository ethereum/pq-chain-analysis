---
id: contract-05b07f49-rotate-signer-before-migrating
format: 2
title: Paymaster's sponsorship signer is unset, so its signed path is dormant
status: confirmed
severity: INFORMATIONAL
justification: No signer is set yet; once one is, a signer that takes code fails unless its code answers ERC-1271.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set and rotate the signer through the delayed proposal before its account takes code, or give that code an ERC-1271 answer.
evidence_level: bytecode
checks:
- id: signer-shape
  selector: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  fn: proposeSigner(address)
  says: the paymaster re-keys its signer through proposeSigner, applySigner and cancelSigner with a pending eta, bounded by MAX_DELAY
  for: [what]
- id: signer
  call: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  fn: signer()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the signer is unset at the block, so no signature path has a key to check against
  for: [what, evidence-2, justification]
- id: no-pending
  call: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  fn: pendingSigner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no signer rotation is pending at the block either
  for: [what, evidence-2, justification]
- id: validate
  selector: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the paymaster answers the EntryPoint's sponsorship validation, the function that reads the signer and recovers
  for: [what, notes]
- id: entrypoint
  bytecode: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  has: 7f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da032
  says: the code fixes the ERC-4337 EntryPoint v0.7 address as a constant
  for: [what, evidence-1]
- id: order
  bytecode: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  has: a01b0316826001600160a01b0316145b80612ff05750612ff086868661318956
  says: the recovered address is compared with the signer first, and only on a mismatch is the signer asked through ERC-1271
  for: [notes, justification, action]
- id: max-delay
  call: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  fn: MAX_DELAY()(uint256)
  is: "2592000"
  says: a signer rotation waits at most 30 days
  for: [notes, action]
- id: deposit
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  fn: balanceOf(address)(uint256)
  args: ["0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"]
  is: "0"
  says: the paymaster has no deposit at the EntryPoint at the block, so it could not pay for an operation yet
  for: [notes]
- id: owner-code
  code: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
  is: delegation
  says: the owner is an EIP-7702-delegated account at the block, which still calls directly
  for: [justification, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L451
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: validate-sel
  bytecode: '0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f'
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
  call: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  data: "0x3f8a2b2c000000000000000000000000abababababababababababababababababababab"
  from: "0x899c9031d08f8c488468911f0a1c21e9a64b3cc9"
  is: "0x"
  says: the owner replaces the signer by a direct call (proposeSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f"
  data: "0x3f8a2b2c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call and applySigner the contract reads the new signer"
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp reads the stored signer; the order bytes show ECDSA against it first, ERC-1271 only on a mismatch; signer() and pendingSigner() zero make it dormant"
  claims: "d933ff075edc2c3b67a72f9b4d08ac0af88e057aacfd15c5f3616cbe9940a721"
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp reads the stored signer; the order bytes show ECDSA against it first, ERC-1271 only on a mismatch; signer() and pendingSigner() zero make it dormant"
  claims: "a9941d8fe27019f242a7b2e1dfd68960e3b1d58da89e20525fbe2dd390e526aa"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers against a stored signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; the signed path is dormant at the block."
  claims: "bfc70cc0ae4d2481cd3407901e6688480ae94efae960fde1e1de6225c86e2067"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "4ff23680a6778d4a748e979787328cd0cafec5a913e41aa00d15b3674b586ebc"
related: []
---

## What happens

An unverified ERC-4337 paymaster sponsors operations whose validation recovers a signature against the signer it stores. No signer is set and no rotation is pending, so the signed path is dormant; the owner can set one through a delayed proposal. No vouch can be set in the bundler's validation.

## Evidence

- The [code](https://etherscan.io/address/0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f#code) carries `validatePaymasterUserOp`, `signer()`, `proposeSigner(address)`, `applySigner()`, `cancelSigner()`, `MAX_DELAY()`, `addStake(uint32)` and the EntryPoint v0.7 address.
- `signer()` and `pendingSigner()` read the zero address at block 26,590,000 ([the account](https://etherscan.io/address/0x05b07f492dc2f2f98ebbd7e7817afe5256d3976f)).

## Reviewer notes

### Mechanism

validatePaymasterUserOp reads the stored signer (slot 4) and checks the paymaster signature with an OZ 5.0-style SignatureChecker: tryRecover first, accepted if it equals the signer, and only otherwise an ERC-1271 call to the signer (helper at code offset 0x3189). A signer whose account takes real code therefore fails unless that code answers ERC-1271. The owner rotates the signer through proposeSigner, then applySigner after the pending eta (MAX_DELAY 2,592,000 seconds), or cancelSigner. Beside it: stake and gas deposits (addStake, depositGas, withdrawGas, withdrawStake), user deposits (deposit, withdraw), fees and linked payers.

### Checks

- eth_getCode at block 26,590,000: 16,064 bytes; no EIP-7702 designator on the account itself; not a proxy; Sourcify and Blockscout hold no verified source. Read from bytecode: the external functions that reach the recovery (only validatePaymasterUserOp) and the slots they read.
- The signed path is dormant: signer zero, pendingSigner zero, and no deposit at the EntryPoint. The owner, an EIP-7702-delegated account whose direct calls keep working, can propose a signer and apply it after the delay; anyone can fund the deposit.
- Ruled out: a direct twin. The signer's signature authorizes sponsorship for others; no function lets the signer act directly instead.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Covered: the owner 0x899c…3cc9 replaces the signer by proposeSigner, a direct call, then applySigner (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: confirmed on #1553; the signed function and the ECDSA-then-ERC-1271 order decoded from bytecode, the path called dormant (not closed), and withdrawTo, absent from the code, dropped from the evidence; rating stands.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
